#!/bin/zsh
# Laura Dean
# 8/12/26

# script to run syri to calculate structural differences and plot them with plotsr
# on my laptop

# setup env
source $HOME/.zshrc
#conda create --name syri -c bioconda syri=1.7.1 numpy=1.26.4
#conda create -n syri-test -c conda-forge -c bioconda syri=1.7.1 numpy=1.26.4 "pandas<3"
#conda create --name plotsr plotsr

SLURM_CPUS_PER_TASK=1

#OUTDIR=/Users/lauradean/Library/CloudStorage/OneDrive-TheUniversityofNottingham/BioinfTech/07_my_research/01_hoverflies/04_Nov26_analysis/syri/MainBomb_vs_Plum13
OUTDIR=/Users/lauradean/Library/CloudStorage/OneDrive-TheUniversityofNottingham/BioinfTech/07_my_research/01_hoverflies/04_Nov26_analysis/syri/MainBomb_vs_Bomb4
mkdir -p $OUTDIR
cd $OUTDIR

#PREFIX=AltHap_vs_main_chr1_1-30Mb_alignment
#ASSEMBLY1=AltHap_scaf_chr1_1-30Mb.fasta
#ASSEMBLY2=main_bomb_asm_chr1_1-30Mb.fasta

#PREFIX=MainBomb_vs_Plum13_chr1_1-30Mb_alignment
#ASSEMBLY1=main_bomb_asm_chr1_1-30Mb.fasta
#ASSEMBLY2=idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

PREFIX=MainBomb_vs_Bomb4_chr1_1-30Mb_alignment
ASSEMBLY1=main_bomb_asm_chr1_1-30Mb.fasta
ASSEMBLY2=idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta

##  # copied only the files needed to the new dir as suggested by syri team in a similar githib issue
##  # https://github.com/schneebergerlab/syri/issues/204
##  cp ../$ASSEMBLY1 ./
##  cp ../$ASSEMBLY2 ./
##  cp ../${PREFIX}_syri.out ./
##  cp ../base.cfg ./
##  cp ../zoomed_plotsr_plot/markers.bed ./
##  #cp ../${PREFIX}.coords ./
##  #cp ../${PREFIX}.filter.delta ./

# fix the path in the .filter.delta file that was made on the HPC
#cp MainBomb_vs_Plum13_chr1_1-30Mb_alignment.filter.delta MainBomb_vs_Plum13_chr1_1-30Mb_alignment.filter.delta.backup
#sed -i MainBomb_vs_Plum13_chr1_1-30Mb_alignment.filter.delta.back 's|/gpfs01/home/mbzlld/data/Hoverflies/Nov26/nucmer/|/Users/lauradean/Library/CloudStorage/OneDrive-TheUniversityofNottingham/BioinfTech/07_my_research/01_hoverflies/04_Nov26_analysis/syri/|g' MainBomb_vs_Plum13_chr1_1-30Mb_alignment.filter.delta

##  # Run syri to find structural rearrangements between your assemblies
##  # -f retains low quality and small alignments that would otherwise bw filtered out by syri
##  # --hdrseq outputs highly diverged regions
##  #conda activate syri
##  conda activate syri-test
##  syri \
##      -c $PREFIX.coords \
##      -d $PREFIX.filter.delta \
##      -r $ASSEMBLY1 \
##      -q $ASSEMBLY2 \
##      -f \
##      --nosnp \
##      --hdrseq \
##      --prefix ${PREFIX}_ \
##      --dir ./ \
##      --nc $SLURM_CPUS_PER_TASK
##  conda deactivate

echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt

# plot with plotsr
conda activate plotsr
plotsr \
    --sr ${PREFIX}_syri.out \
    --markers markers.bed \
    --cfg base.cfg \
    -H 13 \
    -W 20 \
    -f 16 \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt \
    -o ${PREFIX}_plotsr_plot.png
conda deactivate


#    --reg main:chr1_1to30Mb:7500000-11000000 \

