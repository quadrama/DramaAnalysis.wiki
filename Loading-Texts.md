## Default Loading

The package offers multiple ways of loading parts of an annotated text into R. Most functions, however, expect text that has been loaded using the function `load.text()`.

```R
require(DramaAnalysis)
setup()
rksp.0.text <- load.text("tg:rksp.0")
```