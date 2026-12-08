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

PREFIX=Bomb4_vs_Plum13_key_contig_alignment
ASSEMBLY1=idVolBomb4_bomb_key_contigs.fasta
ASSEMBLY2=idVolBomb13_plumata_key_contigs.fasta

# Run syri to find structural rearrangements between your assemblies
# -f retains low quality and small alignments that would otherwise bw filtered out by syri
# --hdrseq outputs highly diverged regions
conda activate syri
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
conda activate plotsr
plotsr \
    --sr ${PREFIX}_syri.out \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_plotsr_list.txt \
    -o ${PREFIX}_plotsr_plot.png
conda deactivate



