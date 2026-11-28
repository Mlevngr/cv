# make        build build/cv.pdf
# make watch  rebuild on every save (latexmk -pvc)
# make trace  regenerate the LIF membrane trace in the header (lif_trace.tex)
# make clean  remove build/
.PHONY: all watch trace clean
all:
	latexmk cv.tex
watch:
	latexmk -pvc cv.tex
trace:
	python3 tools/lif_trace.py
clean:
	rm -rf build
