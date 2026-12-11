#!/bin/bash
# Laura Dean
# 1/12/26

# script to perform finer scale alignment between chr1 from the different asms to look for structural differences

#SBATCH --job-name=nucmer_alignment
#SBATCH --partition=hmemq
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

##  # create an up to date install of syri
##  conda create -n syri_1.8.2 -c bioconda syri

# setup env
source $HOME/.bash_profile
OUTDIR=~/data/Hoverflies/Nov26/nucmer
mkdir -p $OUTDIR
cd $OUTDIR

# hashing out because I ran this part already
##  # copy all the input files to the same dir as syri requires this
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/idVolBomb4_bombylans_chr1.fasta ./
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/idVolBomb13_plumata_chr1.fasta ./
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/alternate_haplotype_bombylans_chr1.fasta ./
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/main_bomb_asm_chr1.fasta ./
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/idVolBomb4_bomb_key_contigs.fasta ./
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/idVolBomb13_plumata_key_contigs.fasta ./
##  cp ~/data/Hoverflies/Nov26/chr1_mapping/main_bomb_asm_chr1_1-30Mb.fasta ./
##  
##  # make some new filtered versions of the scaffolded asms that syri might have a hope of working with
##  filter_genome() {
##      INPUT=$1
##      OUTPUT=$2
##      samtools faidx $INPUT 1_RagTag:1-30000000 > $OUTPUT
##  sed -i 's/_RagTag//' $OUTPUT
##  }
##  
##  conda activate samtools1.24
##  
##  filter_genome \
##  ~/data/Hoverflies/reference_genomes/scaffolded/idVolBomb4_ragtag/idVolBomb4_ragtag.fasta \
##  idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta
##  
##  filter_genome \
##  ~/data/Hoverflies/reference_genomes/scaffolded/idVolBomb13_ragtag/idVolBomb13_ragtag.fasta \
##  idVolBomb13_plum_scaf_chr1_1-30Mb.fasta
##  
##  filter_genome \
##  ~/data/Hoverflies/reference_genomes/scaffolded/GCA_949129105.1_idVolBomb1.1_alternate_haplotype_genomic_ragtag/alternate_haplotype_scaffolded.fasta \
##  AltHap_scaf_chr1_1-30Mb.fasta
##  
##  conda deactivate


# setup the function to run for lots of comparisons
#$SLURM_CPUS_PER_TASK=1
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
        --nosnp \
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
##  
##  identify_rearrangements \
##      AltHap_vs_MainBomb_chr1_1-30Mb_alignment \
##      AltHap_scaf_chr1_1-30Mb.fasta \
##      main_bomb_asm_chr1_1-30Mb.fasta

identify_rearrangements \
    Plum13_vs_Bomb4_chr1_1-30Mb_alignment \
    idVolBomb13_plum_scaf_chr1_1-30Mb.fasta \
    idVolBomb4_bomb_scaf_chr1_1-30Mb.fasta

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


