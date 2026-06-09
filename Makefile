all: tutorial
	make -C doc
	make -C alby
	make -C blast2bed
	cp blast2bed/blast2bed.awk scripts/
	make -C getAnn
	cp getAnn/getAnn.awk scripts/
tutorial: scripts/cross.sh scripts/blast2bed.awk scripts/getAnn.awk
	bash scripts/tutorial.sh
clean:
	make clean -C doc
	make clean -C alby
	make clean -C blast2bed
	make clean -C getAnn
	rm scripts/blast2bed.awk scripts/getAnn.awk
