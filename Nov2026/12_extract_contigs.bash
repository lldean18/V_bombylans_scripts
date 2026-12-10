#!/bin/bash
# Laura Dean
# 8/12/16

# code to extract the contings spanning the region of interest in the Sanger assemblies

# setup env
source $HOME/.bash_profile
OUTDIR=~/data/Hoverflies/Nov26/nucmer
mkdir -p $OUTDIR
cd $OUTDIR

# extract each of the plumata contigs from the region of interest
awk '/ptg000176l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb13_plumata_key_contigs.fasta > idVolBomb13_plumata_ptg000176l_1.fa
awk '/ptg000205l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb13_plumata_key_contigs.fasta > idVolBomb13_plumata_ptg000205l_2.fa
awk '/ptg000018l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb13_plumata_key_contigs.fasta > idVolBomb13_plumata_ptg000018l_3.fa

# extract each of the bomb4 bombylans contigs from the region of interest
awk '/ptg000089l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb4_bomb_key_contigs.fasta > idVolBomb4_bomb_ptg000089l_1.fa
awk '/ptg000607l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb4_bomb_key_contigs.fasta > idVolBomb4_bomb_ptg000607l_2.fa
awk '/ptg000375l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb4_bomb_key_contigs.fasta > idVolBomb4_bomb_ptg000375l_3.fa
awk '/ptg000198l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb4_bomb_key_contigs.fasta > idVolBomb4_bomb_ptg000198l_4.fa
awk '/ptg000136l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb4_bomb_key_contigs.fasta > idVolBomb4_bomb_ptg000136l_5.fa
awk '/ptg000219l/ {print; flag=1; next} flag && />/ {exit} flag' idVolBomb4_bomb_key_contigs.fasta > idVolBomb4_bomb_ptg000219l_6.fa




