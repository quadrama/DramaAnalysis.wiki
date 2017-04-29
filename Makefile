

%.md: %.Rmd
	Rscript -e "library(rmarkdown); render('$<')"
	
all: Figure-Statistics.md Loading-Texts.md Installation.md Configuration-Matrices.md Word-Field-Analysis.md Genre-Correlation-Analysis.md Home.md

clean: 
	rm -r *_files

push: all
	git add .
	git commit -a -m "Run"
	git push