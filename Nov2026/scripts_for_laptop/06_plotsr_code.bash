# code just typed into my terminal rather than run as a script

conda activate plotsr

########################################################################
# for plotting the 3-way plotsr plot between AltHap, MainBomb and Plum13
########################################################################

PREFIX1=AltHap_vs_MainBomb_chr1_1-30Mb_alignment
PREFIX2=MainBomb_vs_Plum13_chr1_1-30Mb_alignment
ASSEMBLY1=AltHap_scaf_chr1_1-30Mb.fasta
ASSEMBLY2=main_bomb_asm_chr1_1-30Mb.fasta
ASSEMBLY3=idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})
$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})_plotsr_list.txt

# plot with plotsr
plotsr \
    --sr ${PREFIX1}_syri.out \
    --sr ${PREFIX2}_syri.out \
    --markers markers.bed \
    --cfg base.cfg \
    -H 13 \
    -W 20 \
    -f 16 \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})_plotsr_list.txt \
    -o $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})_plotsr_plot.png

#################################################
# plotsr plots for the contig specific alignments
#################################################

echo -e "\$markers.bed
#chr\tstart\tend\tgenome_id\ttags
1:1-30000000\t8380415\t8383266\tmain\tmt:v;mc:black;ms:5;tt:CA12;tp:0.02;ts:16;tf:Arial;tc:black" > markers.bed

#plumata
IND=idVolBomb13_plumata CONTIG=ptg000176l PART=1
IND=idVolBomb13_plumata CONTIG=ptg000205l PART=2
IND=idVolBomb13_plumata CONTIG=ptg000018l PART=3

# bombylans
IND=idVolBomb4_bomb CONTIG=ptg000089l PART=1
IND=idVolBomb4_bomb CONTIG=ptg000607l PART=2
IND=idVolBomb4_bomb CONTIG=ptg000375l PART=3

ASSEMBLY1=main_bomb_named_$CONTIG.fasta
ASSEMBLY2=${IND}_${CONTIG}_$PART.fa

echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%.*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%.*})_plotsr_list.txt

# plot with plotsr
plotsr \
    --sr $(basename ${ASSEMBLY1%%_*})_vs_${IND%_*}_${CONTIG}_${PART}_alignment_syri.out \
    --markers markers.bed \
    --cfg base.cfg \
    -H 4 \
    -W 20 \
    -f 16 \
    --genomes $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%.*})_plotsr_list.txt \
    -o $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%.*})_plotsr_plot.png



conda deactivate

