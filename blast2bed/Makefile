all: blast2bed.awk
blast2bed.awk: blast2bed.org
	bash ../scripts/org2nw blast2bed.org | notangle -Rblast2bed.awk > blast2bed.awk
test: test.sh blast2bed.awk q.bl
	bash test.sh
clean:
	rm -f blast2bed.awk tmp.bed
