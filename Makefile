%.md: %.Rmd
	Rscript -e "library(rmarkdown); render('$<')"
	
all: Figure-Statistics.md Loading-Texts.md

clean: 
	rm -r *_files

push: all
	git add .
	git commit -a -m "Run"
	git push