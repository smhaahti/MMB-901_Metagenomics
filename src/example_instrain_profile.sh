#!/bin/bash
#SBATCH --job-name=instrain
#SBATCH --output=00_LOGS/%x-%j.out
#SBATCH --error=00_LOGS/%x-%j.err
#SBATCH --time=02:00:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=6
#SBATCH --mem=40GB
#SBATCH --account=project_2022405
#SBATCH --array=1-24

SAMPLE_ACC=$(sed -n ${SLURM_ARRAY_TASK_ID}p 08_RECIPIENTS/accession_list.txt)
export PATH="/projappl/project_2022405/instrain-v1.12.0/bin:$PATH"

inStrain profile 08_RECIPIENTS/${SAMPLE_ACC}.sorted.bam \
/scratch/project_2022405/$USER/MMB-901_Metagenomics/02_ASSEMBLY/filtered_contigs.fasta \
-s /scratch/project_2022405/$USER/MMB-901_Metagenomics/06_DASTOOL/DF16/DF16_DASTool_DASTool_contig2bin_HQBINS_only.tsv \
-o 08_RECIPIENTS/${SAMPLE_ACC}_instrain \
--database_mode \
--min_scaffold_reads 1 \
--min_genome_coverage 0 \
-c 3 \
-f 0.05 \
-p $SLURM_CPUS_PER_TASK
