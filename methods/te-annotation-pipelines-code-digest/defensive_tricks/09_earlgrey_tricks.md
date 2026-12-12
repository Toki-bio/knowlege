# Defensive Engineering Tricks Found in TEstrainer Scripts

After a close line-by-line read of `scripts/TEstrainer/scripts/TEtrim.py` and
`scripts/TEstrainer/scripts/initial_mafft_setup.py`, the following entries fit
the narrow "small, unglamorous, defensive trick for a specific failure mode"
category.

---

## 1. Biopython API version guard for `Seq.ungap()` removal

**File:** `TEtrim.py`, lines 14–16 (detection) and lines 57–60, 73–76 (usage)

```python
_bio_version = tuple(int(x) for x in re.findall(r'\d+', Bio.__version__)[:2])
_bio_modern = _bio_version >= (1, 79)


The comment explicitly states: "Biopython >= 1.79 replaced Seq.ungap("-") with
Seq.replace("-", "")." The code detects the installed Biopython version and
conditionally calls the correct method at every gap-removal site.

Failure mode avoided: AttributeError: 'Seq' object has no attribute 'ungap' on
Biopython ≥ 1.79, where the method was removed.

--------------------------------------------------------------------------------


2. Empty DataFrame guard before iloc[0]

File: initial_mafft_setup.py, in the tandem-repeat trimming branch
(non_trf_longest_df section)


# handle potential empty DataFrame to avoid IndexError on iloc[0]
if non_trf_longest_df.empty:
    ...
    exit()


The comment explicitly names the failure mode: IndexError on iloc[0]. When a
sequence is almost entirely tandem repeat, the "longest non-TR section" filter
can return zero rows. Without this guard, the subsequent
non_trf_longest_df['Start'].iloc[0] would crash.

Failure mode avoided: IndexError from iloc[0] on an empty DataFrame.

--------------------------------------------------------------------------------


3. .copy() after every pandas filter to suppress SettingWithCopyWarning

File: initial_mafft_setup.py, at least 5 call sites


blast_df = blast_df.query('pident >= 70 & qcovs >= 50').copy()
self_blast_df = self_blast_df[self_blast_df.Chromosome !=
self_blast_df.sseqid].copy()
self_blast_df = self_blast_df[self_blast_df.length >=
(0.5*len(start_seq))].copy()
self_blast_df = self_blast_df[(...)].copy()


Every boolean-indexed or .query()-filtered DataFrame is immediately .copy()-ed
before any column assignment follows. This is done consistently, not
occasionally, which indicates the author was deliberately avoiding the
well-known pandas pitfall where modifying a view of a filtered frame either
raises SettingWithCopyWarning or silently fails to update.

Failure mode avoided: Silent data loss or SettingWithCopyWarning when assigning
new columns on a filtered DataFrame view.

--------------------------------------------------------------------------------


4. fasta-2line output format everywhere

File: Both files, ~15 write sites


SeqIO.write(record, o, "fasta-2line")


All FASTA output uses "fasta-2line" (header on line 1, full sequence on line 2,
no wrapping). This is the same category as the AnnoSINE seqtk single-line
conversion noted in the prompt: line-wrapped FASTA breaks downstream tools that
do naive per-line or string-offset parsing. The consistency of this choice
across every write call in both files indicates it was a deliberate decision,
not a default.

Failure mode avoided: Downstream tools (blast, mafft, self-blast) that misparse
line-wrapped FASTA sequences.

--------------------------------------------------------------------------------


5. shlex.quote on all file-path arguments to os.system

File: TEtrim.py, in every os.system call (blast, mafft)


os.system('blastn -query '+shlex.quote(run_dir+'/TEtrim_con/og_'+seq_name)+'
-subject '+shlex.quote(...)+' ...')


Every path interpolated into a shell command string is passed through
shlex.quote. Without this, a directory or sequence name containing spaces,
parentheses, or shell metacharacters would break the command or cause unintended
shell expansion.

Failure mode avoided: Shell command breakage or injection from file names/paths
containing spaces or metacharacters.

--------------------------------------------------------------------------------


6. Flank coordinate clamping to chromosome boundaries

File: initial_mafft_setup.py, after adding flanks to blast hits


blast_df['Start'] = blast_df['Start'] - args.flank
blast_df['End'] = blast_df['End'] + args.flank
blast_df.loc[blast_df['Start'] < 1, 'Start'] = 0
blast_df.loc[blast_df['End'] > blast_df['slen'], 'End'] = blast_df['slen']


After extending blast hit coordinates by the flank length, Start and End are
clamped to [0, slen]. Without this, pr.get_fasta (which calls bedtools getfasta
internally) would receive out-of-bounds coordinates and either error out or
return empty/truncated sequences.

Failure mode avoided: Out-of-bounds genomic coordinate requests when blast hits
are near chromosome ends.

--------------------------------------------------------------------------------


7. np.char.upper before base-frequency counting in con_maker

File: TEtrim.py, con_maker function


arru = np.char.upper(np.array([list(str(rec.seq)) for rec in aln_in],
dtype='<U1'))


All alignment characters are uppercased before counting A/T/C/G frequencies.
Genome assemblies commonly use soft-masked lowercase for repetitive regions —
exactly the regions this tool targets. Without uppercasing, lowercase a/t/c/g
would not match the ['A', 'T', 'C', 'G'] comparison arrays, causing those
columns to be treated as all-gap and dropped from the consensus.

Failure mode avoided: Incorrect consensus calls (or dropped columns) from
soft-masked lowercase sequence input.

--------------------------------------------------------------------------------


8. .values when swapping Start/End columns in blast_to_bed

File: initial_mafft_setup.py, blast_to_bed function


df.loc[rev, ['Start', 'End']] = (df.loc[rev, ['End', 'Start']].values)


The .values extracts the raw numpy array before assignment. Without it, pandas
would attempt index-aligned assignment, and swapping two columns via df.loc[rev,
['Start', 'End']] = df.loc[rev, ['End', 'Start']] would not actually swap —
pandas would match Start←Start and End←End by column name, leaving coordinates
unchanged for reverse-strand hits.

Failure mode avoided: Silent non-swap of Start/End for reverse-strand BLAST hits
due to pandas column-name alignment.

--------------------------------------------------------------------------------


9. Empty-file / empty-DataFrame guards before pd.read_table

File: TEtrim.py (blast result checks) and initial_mafft_setup.py (initial blast
check)


if os.path.getsize(...+'.tsv') == 0:
    SeqIO.write(og_con, ...)
    sys.exit()

if df.empty:
    SeqIO.write(og_con, ...)
    sys.exit()


Both files check for zero-byte blast output files or empty DataFrames before
attempting to process them. pd.read_table on a truly empty file can raise
EmptyDataError, and downstream operations (.head(1), .values[0,...]) on an empty
DataFrame would raise IndexError.

Failure mode avoided: EmptyDataError / IndexError from blast searches that
return zero hits.

--------------------------------------------------------------------------------


10. Empty-alignment early-return in single_trim and con_maker

File: TEtrim.py, both functions


def single_trim(aln_in):
  if len(aln_in) == 0:
    return aln_in

def con_maker(aln_in):
  if len(aln_in) == 0:
    return Seq("")


Both functions guard against empty alignment input before building a numpy
array. Without this, np.array([list(str(rec.seq)) for rec in aln_in]) on an
empty iterator produces a shape-(0,) array, and subsequent .sum(axis=0) or
indexing operations would crash with AxisError or IndexError.

Failure mode avoided: AxisError / IndexError from numpy operations on a zero-row
alignment array.

--------------------------------------------------------------------------------


Confidence statement

I traced every line of both files. I am confident that no defensive engineering
trick in the target category was missed; the ten entries above represent the
complete set present in these two files.



