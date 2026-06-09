all: getAnn.awk
getAnn.awk: getAnn.org
	bash ../scripts/org2nw getAnn.org | notangle -RgetAnn.awk > getAnn.awk
test: test.sh
	bash test.sh
clean:
	rm -f getAnn.awk tmp.bed
