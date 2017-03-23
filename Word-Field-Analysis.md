*This page describes how to do a word field analysis by figure or text. It assumes that the text has been loaded somehow and that the package `DramaAnalysis` has been loaded.*

## Word Field Definition
A word field is basically of a list of words that belong to a common theme / topic / semantic group. We define word fields in plain text files, with one word per line and a file name that will become the field name. The QuaDramA word field definitions are stored on GitHub in [this repository](https://github.com/quadrama/metadata/tree/master/fields). In R, we will load them directly from there (which means we need an internet connection).

### Raw counts
```R
ds <- dictionary.statistics(text, 
      fieldnames=c("Krieg", "Liebe"),
      names=TRUE)
```

The variable `ds` will contain a table that looks similar to this:

| drama | figure | Krieg | Liebe |
| 