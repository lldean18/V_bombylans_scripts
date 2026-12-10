#!/bin/zsh
# Laura Dean
# 9/12/26

# script to perform fine-scale alignments with mummer

# setup env on Mac
source $HOME/.zshrc
#brew install mummer
CORES=4

OUTDIR=/Users/lauradean/Library/CloudStorage/OneDrive-TheUniversityofNottingham/BioinfTech/07_my_research/01_hoverflies/04_Nov26_analysis/syri
mkdir -p $OUTDIR
cd $OUTDIR

# list files to loop over
#idVolBomb13_plumata_ptg000176l_1.fa 
#idVolBomb13_plumata_ptg000205l_2.fa 
FILES=(
idVolBomb13_plumata_ptg000018l_3.fa 
idVolBomb4_bomb_ptg000089l_1.fa 
idVolBomb4_bomb_ptg000607l_2.fa 
idVolBomb4_bomb_ptg000375l_3.fa 
idVolBomb4_bomb_ptg000198l_4.fa 
idVolBomb4_bomb_ptg000136l_5.fa 
idVolBomb4_bomb_ptg000219l_6.fa 
)

# setup the function to run for lots of comparisons
identify_rearrangements() {
    TARGET=$1
    QUERY=$2
    PART=${QUERY##*ptg}
    PART=ptg${PART%.*}
    PREFIX=${TARGET%%_*}_vs_${QUERY%%_*}_${PART}_alignment
    echo "running for $PREFIX"
    nucmer \
        --threads=$CORES \
        --prefix=$PREFIX \
        --maxmatch \
        --breaklen=500 \
        $TARGET \
        $QUERY
    delta-filter -m \
        $PREFIX.delta \
        > $PREFIX.filter.delta
    show-coords -THrd \
        $PREFIX.filter.delta \
        > $PREFIX.coords
# -f retains low quality and small alignments that would otherwise be filtered out by syri
# --hdrseq outputs highly diverged regions
    syri \
        -c $PREFIX.coords \
        -d $PREFIX.filter.delta \
        -r $TARGET \
        -q $QUERY \
        -f \
        --nosnp \
        --hdrseq \
        --prefix ${PREFIX}_ \
        --nc $CORES
}

conda activate syri-test

# loop over files and perform mapping for each one
for FILE in "${FILES[@]}"
do

CONTIG=${FILE##*ptg}
CONTIG="ptg${CONTIG%%_*}"

# make a new copy of the main asm with the contig name matching the one to be mapped
sed -e "s/1:1-30000000/$CONTIG/" main_bomb_asm_chr1_1-30Mb.fasta > main_bomb_named_$CONTIG.fasta

identify_rearrangements main_bomb_named_$CONTIG.fasta $FILE

done





