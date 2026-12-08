#!/bin/zsh
# Laura Dean
# 8/12/26

# script to run syri to calculate structural differences and plot them with plotsr
# on my laptop

# setup env
source $HOME/.zshrc
#conda create --name syri -c bioconda syri=1.7.1 numpy=1.26.4
#conda create --name plotsr plotsr

SLURM_CPUS_PER_TASK=4

OUTDIR=/Users/lauradean/Library/CloudStorage/OneDrive-TheUniversityofNottingham/BioinfTech/07_my_research/01_hoverflies/04_Nov26_analysis/syri
mkdir -p $OUTDIR
cd $OUTDIR

PREFIX1=MainBomb_vs_Bomb4_chr1_1-30Mb_alignment
PREFIX2=Bomb4_vs_Plum13_chr1_1-30Mb_alignment
OUT_NAME=MainBomb_vs_Bomb4_Plum13_chr1_1-30Mb_alignment
ASSEMBLY1=main_bomb_asm_chr1_1-30Mb.fasta
ASSEMBLY2=idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
ASSEMBLY3=idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})
$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$(basename ${ASSEMBLY3%%_*})_plotsr_list.txt

# plot with plotsr
conda activate plotsr
plotsr \
    --sr ${PREFIX1}_syri.out \
    --sr ${PREFIX2}_syri.out \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$(basename ${ASSEMBLY3%%_*})_plotsr_list.txt \
    -o ${OUT_NAME}_plotsr_plot.png
conda deactivate



