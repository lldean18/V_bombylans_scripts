#!/bin/bash
# Laura Dean
# 8/12/26

# script to perform finer scale alignment between the first part of chr1 and the contigs of interest from the Sanger asms

#SBATCH --job-name=nucmer_contig_alignment
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=40g
#SBATCH --time=48:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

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
OUTDIR=~/data/Hoverflies/Nov26/nucmer
mkdir -p $OUTDIR
cd $OUTDIR

CONTIG=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/HF_key_contigs_fastas.txt)
CONTIG=${CONTIG##*ptg}
CONTIG="ptg${CONTIG%%_*}"

[[ "$CONTIG" == "ptg000176l" ]] && ASM="main_bomb_named_$CONTIG.fasta"


# hashing out because I ran it already
##  # list each fasta file containing a single contig of interest
##  files=(
##  idVolBomb13_plumata_ptg000176l_1.fa
##  idVolBomb13_plumata_ptg000205l_2.fa
##  idVolBomb13_plumata_ptg000018l_3.fa
##  idVolBomb4_bomb_ptg000089l_1.fa
##  idVolBomb4_bomb_ptg000607l_2.fa
##  idVolBomb4_bomb_ptg000375l_3.fa
##  idVolBomb4_bomb_ptg000198l_4.fa
##  idVolBomb4_bomb_ptg000136l_5.fa
##  idVolBomb4_bomb_ptg000219l_6.fa ) 
##  
##  # create a new main bomb fasta file with the 1-30Mb contig renamed with the name of the contig of interest for syri to match them
##  for file in ${files[@]}
##  do
##  contig=${file##*ptg}
##  contig="ptg${part%%_*}"
##  sed -e "s/ptg*/$contig/" main_bomb_asm_chr1_1-30Mb.fasta > main_bomb_named_$contig.fasta
##  done


# setup the function to run for lots of comparisons
identify_rearrangements() {

    PREFIX=$1
    TARGET=$2
    QUERY=$3
    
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

# -f retains low quality and small alignments that would otherwise bw filtered out by syri
# --hdrseq outputs highly diverged regions
    syri \
        -c $PREFIX.coords \
        -d $PREFIX.filter.delta \
        -r $TARGET \
        -q $QUERY \
        -f \
        --hdrseq \
        --prefix ${PREFIX}_ \
        --nc $SLURM_CPUS_PER_TASK
}

conda activate syri_new





#####################################################################
### mapping just the first bit of the scaffolded chr1's to each other
#####################################################################

# hashing out the ones that have completed successfully
##  identify_rearrangements \
##      Bomb4_vs_Plum13_chr1_1-30Mb_alignment \
##      idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta \
##      idVolBomb13_plum_scaf_chr1_1-30Mb.fasta
##  
##  identify_rearrangements \
##      MainBomb_vs_Bomb4_chr1_1-30Mb_alignment \
##      main_bomb_asm_chr1_1-30Mb.fasta \
##      idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
##  
##  identify_rearrangements \
##      MainBomb_vs_Plum13_chr1_1-30Mb_alignment \
##      main_bomb_asm_chr1_1-30Mb.fasta \
##      idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

identify_rearrangements \
    AltHap_vs_MainBomb_chr1_1-30Mb_alignment \
    AltHap_scaf_chr1_1-30Mb.fasta \
    main_bomb_asm_chr1_1-30Mb.fasta

##############################################
### mapping just the key contigs to each other
##############################################

# hashing this one out because it ran already
##  identify_rearrangements \
##      Bomb4_vs_Plum13_key_contig_alignment \
##      idVolBomb4_bomb_key_contigs.fasta \
##      idVolBomb13_plumata_key_contigs.fasta

# hashing these two out because syri wont run for the key contigs
##  identify_rearrangements \
##      MainBomb_vs_Bomb4_key_contig_alignment \
##      main_bomb_asm_chr1_1-30Mb.fasta \
##      idVolBomb4_bomb_key_contigs.fasta
##  
##  identify_rearrangements \
##      MainBomb_vs_Plum13_key_contig_alignment \
##      main_bomb_asm_chr1_1-30Mb.fasta \
##      idVolBomb13_plumata_key_contigs.fasta

# hashing this block out because I think it would take too long
##  ##################################################
##  ### mapping all of chr1 (scaffolded) to each other
##  ##################################################
##  
##  identify_rearrangements \
##      Bomb4_vs_Plum13_chr1_alignment \
##      idVolBomb4_bombylans_chr1.fasta \
##      idVolBomb13_plumata_chr1.fasta
##  
##  identify_rearrangements \
##      AltHap_vs_Plum13_chr1_alignment \
##      alternate_haplotype_bombylans_chr1.fasta \
##      idVolBomb13_plumata_chr1.fasta
##  
##  identify_rearrangements \
##      MainBomb_vs_Plum13_chr1_alignment \
##      main_bomb_asm_chr1.fasta \
##      idVolBomb13_plumata_chr1.fasta
##  
##  identify_rearrangements \
##      MainBomb_vs_AltHap_chr1_alignment \
##      main_bomb_asm_chr1.fasta \
##      alternate_haplotype_bombylans_chr1.fasta
##  
##  identify_rearrangements \
##      MainBomb_vs_Bomb4_chr1_alignment \
##      main_bomb_asm_chr1.fasta \
##      idVolBomb4_bombylans_chr1.fasta


