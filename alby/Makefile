all: cli.sh cross.sh blast2bed.awk getAnn.awk
cli.sh: alby.org
	bash ../scripts/org2nw alby.org | notangle -Rcli > cli.sh
cross.sh: ../scripts/cross.sh
	cp ../scripts/cross.sh .
blast2bed.awk: ../scripts/blast2bed.awk
	cp ../scripts/blast2bed.awk .
getAnn.awk: ../scripts/getAnn.awk
	cp ../scripts/getAnn.awk .
clean:
	rm -f cli.sh cross.sh blast2bed.awk getAnn.awk s.* *.fasta q.bl
