if [[ ! -d tutorial ]]; then
    mkdir tutorial
fi
for a in cross.sh blast2bed.awk getAnn.awk; do
    cp scripts/$a tutorial
done
