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
| ----- | ------ | ----- | ----- |
| tg:rksp.0 | Emilia Galotti | 8 | 15 |
| ...

The first two columns are fixed and contain the drama id and the figure name. If we would have specified `names=FALSE` (which is also the default), the second column would contain numeric figure ids. The following columns contain the number of words from this word field uttered by this particular figure.

### Normalization
The function `dictionary.statistics()` offers two options for normalization and it depends on the research question and the conclusions to be drawn what is a reasonable choice.

#### Dictionary size
By adding `normalize.by.field=TRUE` as a parameter, the resulting numbers are normalized by the size of the word field file. A word field with 100s of words is easier to hit than a field with only a few. Expect for debugging and manual inspection, this should be used in most use cases (and will likely become a default at some point).

#### Figure speech
By adding `normalize.by.figure=TRUE` as a parameter, the resulting numbers are normalized by the number of words a figure speech over the entire text. If a figure talks a lot, it has to talk a lot more about a certain field in order to be "representative" of this topic.

#### Boosting
If both kinds of normalization are turned on, resulting numbers become very small, which makes them difficult to read. We there added the `boost`-option, allowing you to specify an integer number. All resulting value are multiplied by this number.

For instance, specifying `boost=100` would make the resulting numbers interpretable as percentage values of the figure speech.
