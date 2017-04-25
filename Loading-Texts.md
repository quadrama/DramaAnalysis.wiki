## Default Loading

The package offers multiple ways of loading parts of an annotated text into R. Most functions, however, expect text that has been loaded using the function `load.text()`. Texts can be loaded directly from XMI files, if the directory in which the files are stored is known. This has to be configured. In this guide, we assume the texts to be in a directory called `XMIDIR`.

```R
require(DramaAnalysis)
setup(datadir=XMIDIR)
rksp.0.text <- load.text("tg:rksp.0")
```