#!/bin/bash
# Laura Dean
# 8/12/26

# script to perform finer scale alignment between the first part of chr1 and the contigs of interest from the Sanger asms

#SBATCH --job-name=nucmer_contig_alignment
#SBATCH --partition=hmemq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=40g
#SBATCH --time=48:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-9

##  # install the latest version of mummer (4.0.1)
##  cd ~/software_bin
##  wget https://github.com/mummer4/mummer/releases/download/v4.0.1/mummer-4.0.1.tar.gz
##  tar -xvzf mummer-4.0.1.tar.gz
##  cd mummer-4.0.1
##  ./configure --prefix=/gpfs01/home/mbzlld/software_bin/mummer-4.0.1/
##  make
##  make check # Optional
##  make install

# setup env
source $HOME/.bash_profile
OUTDIR=~/data/Hoverflies/Nov26/nucmer/individual_contigs
mkdir -p $OUTDIR
cd $OUTDIR

FILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/HF_key_contig_fastas.txt)

# hashing out because I ran it already
##  # list files to loop over
##  FILES=(
##  idVolBomb13_plumata_ptg000176l_1.fa
##  idVolBomb13_plumata_ptg000205l_2.fa
##  idVolBomb13_plumata_ptg000018l_3.fa
##  idVolBomb4_bomb_ptg000089l_1.fa
##  idVolBomb4_bomb_ptg000607l_2.fa
##  idVolBomb4_bomb_ptg000375l_3.fa
##  idVolBomb4_bomb_ptg000198l_4.fa
##  idVolBomb4_bomb_ptg000136l_5.fa
##  idVolBomb4_bomb_ptg000219l_6.fa
##  )
##  
##  # create a new main bomb fasta file with the 1-30Mb contig renamed with the name of the contig of interest for syri to match them
##  for file in ${FILES[@]}
##  do
##  contig=${file##*ptg}
##  contig="ptg${contig%%_*}"
##  sed -e "s/ptg*/$contig/" main_bomb_asm_chr1_1-30Mb.fasta > main_bomb_named_$contig.fasta
##  done

# setup the function to run for lots of comparisons
identify_rearrangements() {
    TARGET=$1
    QUERY=$2
    PART=${QUERY##*ptg}
    PART=ptg${PART%.*}
    PREFIX=${TARGET%%_*}_vs_${QUERY%%_*}_${PART}_alignment
    echo "running for $PREFIX"
    nucmer \
        --threads=$SLURM_CPUS_PER_TASK \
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
        --nc $SLURM_CPUS_PER_TASK
}

##############################################
### mapping just the key contigs one at a time
##############################################

contig=${FILE##*ptg}
contig="ptg${contig%%_*}"

# copy files from the directory above to try and keep things tidier
cp ../main_bomb_named_$contig.fasta ./
cp ../$FILE ./

conda activate syri_new

echo "running identify_rearrangements on main_bomb_named_$contig.fasta vs $FILE"

identify_rearrangements \
main_bomb_named_$contig.fasta \
$FILE

echo "finished running identify_rearrangements on main_bomb_named_$contig.fasta vs $FILE"

