#!/bin/bash
# Laura Dean
# 7/12/26

# script to plot synteny and duplications

#SBATCH --job-name=syri_nucmer
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=20g
#SBATCH --time=6:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

# setup env
source $HOME/.bash_profile
#conda activate syri_1.8.2
conda activate syri_new

OUTDIR=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer
mkdir -p $OUTDIR
cd $OUTDIR

#PREFIX=MainBomb_vs_Bomb4_chr1_1-30Mb_alignment
#ASSEMBLY1=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/main_bomb_asm_chr1_1-30Mb.fasta
#ASSEMBLY2=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta

#PREFIX=Bomb4_vs_Plum13_chr1_1-30Mb_alignment
#ASSEMBLY1=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
#ASSEMBLY2=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

PREFIX=MainBomb_vs_Plum13_chr1_1-30Mb_alignment
ASSEMBLY1=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/main_bomb_asm_chr1_1-30Mb.fasta
ASSEMBLY2=/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

# Run syri to find structural rearrangements between your assemblies
# -f retains low quality and small alignments that would otherwise bw filtered out by syri
# --hdrseq outputs highly diverged regions
syri \
    -c $PREFIX.coords \
    -d $PREFIX.filter.delta \
    -r $ASSEMBLY1 \
    -q $ASSEMBLY2 \
    -f \
    --hdrseq \
    --prefix ${PREFIX}_ \
    --dir ./ \
    --nc $SLURM_CPUS_PER_TASK

conda deactivate


echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt


# plot with plotsr
conda activate plotsr1.1.0
plotsr \
    --sr ${PREFIX}_syri.out \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt \
    -o ${PREFIX}_plotsr_plot.png
conda deactivate


