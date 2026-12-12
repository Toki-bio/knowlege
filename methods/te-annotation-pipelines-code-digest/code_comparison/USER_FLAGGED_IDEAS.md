ral parsing (TSD windows, tail scanning) is fragile against arbitrary line-wrap
widths — an unwrapped record lets the scanner index by pure sequence offset without
having to account for embedded newlines.

Comparison to SINEderella: SINEderella's own sanitization step does the OPPOSITE —
it explicitly wraps output at 60bp/line during genome/consensus cleaning (per
MANUAL.md section on Full Mode input sanitization). Need to check: does anything
downstream in SINEderella (sear, ssearch36, bedtools getfasta, or the manual step-1
§6.1 SubFam consensus workflow) do direct string-offset arithmetic on FASTA records
that would be vulnerable to the same fragility AnnoSINE_v2 is guarding against? If SINEderella
never does raw offset math on wrapped multi-line records (relying only on tools like
samtools/bedtools that handle wrapping correctly), this may be a non-issue for it —
but if any custom script parses FASTA by hand, this is a concrete, cheap fix to adopt
(seqtk seq -l 0, single call, negligible cost).

