# Tiberius parameters (T = Tiberius repo, B = bricks2marble)
| option | default | where | effect |
|---|---|---|---|
| --genome / --model_cfg / --out | - / - / tiberius.gtf | tiberius_args.py:25-48 | out ext .gtf/.gff/.gff3, several allowed |
| --seq_len | model default_seq_len (vertebrates 400_050) | tiberius_args.py:71, main.py:434-440, vertebrates.yaml:8 | chunk length; divisible by 18; >500,400 warns |
| --batch_size | auto from GPU memory, 16 if nvidia-smi fails | tiberius_args.py:73, main.py:443-448 | chunks per batch |
| --min_genome_seqlen | 1000 | tiberius_args.py:77 | shorter sequences dropped silently |
| --group_size_limit | 100,000,000 | tiberius_args.py:60 | padded nt per in-memory group |
| --no_softmasking | off | tiberius_args.py:63 | only used when no model cfg; cfg value wins (main.py:456) |
| --no_spliced_stop_reprediction | off | tiberius_args.py:79 | skip restrictive-HMM repair |
| --hmm_eps / hmm_initial_*_len | 0.01 / 200 / 4500 / 10000 | tiberius_args.py:52-59 | HMM emitter/transition init |
| --parallel_factor | 0 = sqrt-closest divisor | tiberius_args.py:49, main.py:177 | Viterbi parallelism |
| --codingseq / --protseq | off | tiberius_args.py:67-70 | FASTA of CDS / proteins (appended per group) |
| --id_prefix | '' | tiberius_args.py:75 | prefix for gene/transcript ids |
| --singularity | off | tiberius_args.py:81 | pull+run image |
Hard-wired in main.py:565-582: T_delta 0.1, T_factors [2,9,parallel_factor], reprediction_factor 0.5, postprocess = min CDS 200 + in-frame stop.
