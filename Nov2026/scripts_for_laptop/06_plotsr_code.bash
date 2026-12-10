


PREFIX1=AltHap_vs_MainBomb_chr1_1-30Mb_alignment
PREFIX2=MainBomb_vs_Plum13_chr1_1-30Mb_alignment
ASSEMBLY1=AltHap_scaf_chr1_1-30Mb.fasta
ASSEMBLY2=main_bomb_asm_chr1_1-30Mb.fasta
ASSEMBLY3=idVolBomb13_plum_scaf_chr1_1-30Mb.fasta

echo -e "$ASSEMBLY1\t$(basename ${ASSEMBLY1%%_*})
$ASSEMBLY2\t$(basename ${ASSEMBLY2%%_*})
$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})" > $(basename ${ASSEMBLY1%%_*})_$(basename ${ASSEMBLY2%%_*})_$ASSEMBLY3\t$(basename ${ASSEMBLY3%%_*})_plotsr_list.txt

# plot with plotsr
conda activate plotsr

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

conda deactivate

