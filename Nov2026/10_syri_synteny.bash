#!/bin/bash
# Laura Dean
# 27/11/26

# script to plot synteny and duplications 

#SBATCH --job-name=syri_plotsr
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=30g
#SBATCH --time=10:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

# setup env
source $HOME/.bash_profile

OUTDIR=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/syri
mkdir -p $OUTDIR
cd $OUTDIR

ASSEMBLY1=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/main_bomb_asm_chr1_1-30Mb.fasta
#ASSEMBLY2=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
ASSEMBLY2=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

# map the contigs to each other
conda activate minimap2
minimap2 \
-ax asm5 \
--secondary=no \
-t $SLURM_CPUS_PER_TASK \
--eqx \
$ASSEMBLY1 $ASSEMBLY2 |
samtools sort -O BAM - > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*}).bam
samtools index $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*}).bam
conda deactivate


# Run syri to find structural rearrangements between your assemblies
conda activate syri_new
syri \
-c $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*}).bam \
-r $ASSEMBLY1 \
-q $ASSEMBLY2 \
-F B \
--nc 16 \
--dir ./ \
--prefix $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_
conda deactivate


echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt


# plot with plotsr
conda activate plotsr1.1.0
plotsr \
--sr $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_syri.out \
--genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt \
-o $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_plot.png


# cleanup env
conda deactivate

