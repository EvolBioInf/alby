awk -f getAnn.awk in.bed > tmp.bed
d=$(diff tmp.bed r.bed)
if [[ "$d" != "" ]]; then
    echo Fail $d
else
    echo Pass
fi
