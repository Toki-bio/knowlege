# Cluster config for Paludamentum (Slurm + Apptainer), from the shipped configs

Shipped: conf/base.config (always loaded first, launcher.py:1306-1309), conf/local.config, conf/slurm_generic.config, conf/user_hpc_template.config,
conf/cleanup.config. `--nf_config` takes a path or a shipped name (docs/hpc.md:15-17). A copied config must not contain `includeConfig 'base.config'`
(docs/hpc.md:28-31).

## What base.config already does
- All images are pinned and pulled with Singularity/Apptainer into `~/.cache/paludamentum/singularity` or `$NXF_SINGULARITY_CACHEDIR`
  (conf/base.config:670-681); `runOptions = '--contain'`, `envWhitelist = 'CUDA_VISIBLE_DEVICES'`, `pullTimeout = 60m`. Gene finder images about 9.4 GB each
  (README:121-123). Put the cache on a file system the compute nodes read.
- Labels: `gpu` -> `containerOptions = '--nv'` (base.config:643-645); `bigmem` -> 100 GB x attempt (:581-583); `local_only` and `download` -> local executor on the
  submitting host, 1 or <= 4 CPUs (:585-604).
- Process defaults: cpus `params.threads` (48), memory 30 GB x attempt, time 72 h (:459-463); retry only on exit 137/140/143/247, max 2 (:661-664);
  `executor.queueSize = 20` (:666-668).
- Selector priority: `withName` beats `withLabel` and `process.cpus` (docs/hpc.md:127-129).

## What a site config must set (template conf/user_hpc_template.config)
1. `process.executor = 'slurm'`, default `queue`, `cpus`, `memory`, `time` (template:11-15). Note the slurm_generic defaults 4 CPUs / 16 GB / 8 h
   (slurm_generic.config:9-11) are too small for MINIPROT_ALIGN, PREPROCESS_PROTEINDB, SANITY_FILTER on big genomes: override per withName.
2. `withLabel: gpu { queue = '<gpu partition>'; clusterOptions = '--gpus=1' (or '--gres=gpu:1', '--gpus=1 --constraint=A100'); cpus; memory; time;
   containerOptions = '--nv' }` (template:28-39, slurm_generic.config:25-32 with the `queue` line commented out at :26).
3. `scratch = true` (node-local $TMPDIR or mktemp; slurm_generic.config:21, template:25) only if nodes have enough local disk, else `scratch = false`
   (docs/hpc.md:83-93).
4. `singularity { enabled = true; autoMounts = true; cacheDir = '/shared/path' }` (template:80-87). If Apptainer is the only binary, whether Nextflow finds
   `singularity`: UNVERIFIED (launcher accepts either: launcher.py:70-71).
5. `workDir` on a big scratch file system (template:71); `--work_dir` on the CLI overrides (cli.py:77). `--cleanup` adds cleanup.config (work dir removed
   after a successful run, no resume) (docs/hpc.md:95-105).
6. Internet: all `download`/`local_only` tasks run where `nextflow` runs (model download, BUSCO, SRA, OrthoDB, Rfam); give the label a queue with
   internet, or run the Nextflow head job on a node with internet (template:61-63).

## Suggested overrides for our test (recommendations, not verified by a run)
```
process {
  executor = 'slurm'
  withLabel: gpu { queue = '<gpu>'; clusterOptions = '--gpus=1'; containerOptions = '--nv' }
  withName: 'RUN_VIPSANIA'    { cpus = 16; memory = '256 GB'; time = '48h' }   // finetune on the whole genome
  withName: 'MINIPROT_ALIGN'  { cpus = 32; memory = '100 GB'; time = '48h' }   // whole genome, one task
  withName: 'PREPROCESS_PROTEINDB|DIAMOND_.*' { cpus = 16; time = '12h' }
}
```
Reason for each: modules/vipsania.nf:46 (one finetune task), modules/proteins.nf:24 (`-t task.cpus`, no chunking), base.config:576-578 (post-processing 1 CPU
by name), slurm_generic.config:11 (8 h too short). The sizes are guesses; time stays constant across retries.
