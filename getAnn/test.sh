awk -f getAnn.awk in.bed > tmp.txt
d=$(diff tmp.txt r.txt)
if [[ "$d" != "" ]]; then
    echo Fail $d
else
    echo Pass
fi
