awk -f blast2bed.awk q.bl > tmp.bed
d=$(diff tmp.bed r.bed)
if [[ "$d" != "" ]]; then
    echo Fail $d
else
    echo Pass
fi
