date = $(shell git log | grep -m 1 Date | sed -r 's/Date: +[A-Z][a-z]+ ([A-Z][a-z]+) ([0-9]+) [^ ]+ ([0-9]+) .+/\2_\1_\3/')
version = $(shell git describe)
src = alby.tex blast2bed.tex getAnn.tex

all: albyDoc.pdf 
albyDoc.pdf: albyDoc.tex ref.bib $(src)
	echo $(date) | tr '_' ' ' > date.txt
	echo $(version) | tr '-' ' ' | awk '{printf "%s", $$1; if ($$2) printf "-%s", $$2; printf "\n"}' > version.txt
	latex albyDoc
	bibtex albyDoc
	latex albyDoc
	latex albyDoc
	dvipdf albyDoc
%.tex:	../*/%.org
	bash ../scripts/org2nw $< | noweave -n -x > $@
publish: albyDoc.pdf
	cp albyDoc.pdf /home/haubold/WinHome/Nextcloud/docs/
clean:
	rm -f *.aux *.bbl *.blg *.dvi *.log *.out *.pdf *.toc *.txt $(src)
