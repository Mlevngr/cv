# make        build build/cv.pdf
# make watch  rebuild on every save (latexmk -pvc)
# make clean  remove build/
.PHONY: all watch clean
all:
	latexmk cv.tex
watch:
	latexmk -pvc cv.tex
clean:
	rm -rf build
