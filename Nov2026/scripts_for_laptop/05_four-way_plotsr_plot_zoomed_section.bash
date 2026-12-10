#!/bin/zsh
# Laura Dean
# 10/12/26

# script to plot structural differences output by syri with plotsr
# on my laptop

# setup env
source $HOME/.zshrc
#conda create --name plotsr plotsr

SLURM_CPUS_PER_TASK=2

OUTDIR=/Users/lauradean/Library/CloudStorage/OneDrive-TheUniversityofNottingham/BioinfTech/07_my_research/01_hoverflies/04_Nov26_analysis/syri/zoomed_plotsr_plot
mkdir -p $OUTDIR
cd $OUTDIR

 ##  # fix the naming of the contigs because I now learn plotsr doesnt allow them to have colons in :(
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/' AltHap_scaf_chr1_1-30Mb.fasta
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/' main_bomb_asm_chr1_1-30Mb.fasta
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/' idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/' idVolBomb13_plum_scaf_chr1_1-30Mb.fasta
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/g' AltHap_vs_MainBomb_chr1_1-30Mb_alignment_syri.out
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/g' MainBomb_vs_Bomb4_chr1_1-30Mb_alignment_syri.out
 ##  sed -i "" 's/1:1-30000000/chr1_1to30Mb/g' Bomb4_vs_Plum13_chr1_1-30Mb_alignment_syri.out

PREFIX1=AltHap_vs_MainBomb_chr1_1-30Mb_alignment
PREFIX2=MainBomb_vs_Bomb4_chr1_1-30Mb_alignment
PREFIX3=Bomb4_vs_Plum13_chr1_1-30Mb_alignment
OUT_NAME=AltHap_vs_MainBomb_vs_Bomb4_Plum13_chr1_5-15Mb_zoomed
ASSEMBLY1=AltHap_scaf_chr1_1-30Mb.fasta
ASSEMBLY2=main_bomb_asm_chr1_1-30Mb.fasta
ASSEMBLY3=idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
ASSEMBLY4=idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})
$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})
$ASSEMBLY4\t$(basename ${ASSEMBLY4%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$(basename ${ASSEMBLY3%%_*})_$(basename ${ASSEMBLY4%%_*})_plotsr_list.txt

# plot with plotsr
conda activate plotsr
plotsr \
    --sr ${PREFIX1}_syri.out \
    --sr ${PREFIX2}_syri.out \
    --sr ${PREFIX3}_syri.out \
    --markers markers.bed \
    --cfg base.cfg \
    --reg main:chr1_1to30Mb:7500000-11000000 \
    -H 13 \
    -W 20 \
    -f 16 \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$(basename ${ASSEMBLY3%%_*})_$(basename ${ASSEMBLY4%%_*})_plotsr_list.txt \
    -o ${OUT_NAME}_plotsr_plot.png
conda deactivate



