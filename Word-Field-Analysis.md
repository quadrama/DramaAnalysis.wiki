-   [Word Field Definition](#word-field-definition)
-   [Single word field](#single-word-field)
-   [Word Field Definition](#word-field-definition-1)
    -   [Raw counts](#raw-counts)
    -   [Normalization](#normalization)

*This page describes how to do a word field analysis by figure or text. It assumes that the text has been loaded somehow and that the package `DramaAnalysis` has been loaded.*

A word field is basically of a list of words that belong to a common theme / topic / semantic group.

Word Field Definition
---------------------

For **demo purposes** (this is really a toy example), we will define the word field of `Love` as containing the words `Liebe` and `Herz`. In R, we can put them in a character vector:

``` r
wf_love <- c("liebe", "herz")
```

We will test this word field on Romeo und Julia, which should be about love.

``` r
data(vndf.0.text)
```

Single word field
-----------------

The core of the word field analysis collecting statistics about a dictionary. Therefore, we use the function called `dictionary.statistics.single()` (single, because we only want to analyse a single word field):

``` r
dstat <- dictionary.statistics.single(vndf.0.text,  # the text we want to process
                                      wordfield=wf_love, # the word field
                                      names=TRUE # we want figure names instead of ids
                                      )
summary(dstat)
```

    ##     drama   
    ##  vndf.0:37  
    ##             
    ##             
    ##             
    ##             
    ##             
    ##             
    ##                                                                figure  
    ##                                                                   : 1  
    ##  Abraham, Bedienter Montagues                                     : 1  
    ##  Balthasar, Romeos Diener                                         : 1  
    ##  Benvolio, Montagues Neffe und Romeos Freund                      : 1  
    ##  Capulet, Häupter zweier Häuser, welche in Zwist mit einander sind: 1  
    ##  DER BEDIENTE                                                     : 1  
    ##  (Other)                                                          :31  
    ##        x         
    ##  Min.   : 0.000  
    ##  1st Qu.: 0.000  
    ##  Median : 0.000  
    ##  Mean   : 2.541  
    ##  3rd Qu.: 1.000  
    ##  Max.   :34.000  
    ## 

We can visualise these counts in a simple bar chart:

``` r
dstat <- dstat[dstat$x>0,] # remove figures not using these words at all
barplot(dstat$x, 
        names.arg = dstat$figure,
        las=3, # turn axis labels
        cex.names=0.8, # smaller font on x axis
        col=qd.colors
      )
```

![](Word-Field-Analysis_files/figure-markdown_github/unnamed-chunk-5-1.png)

Apparently, Romeo and Juliet are mentioning these words a lot.

Obviously we would want to **normalize** according to the total number of spoken words by a figure:

``` r
dstat <- dictionary.statistics.single(vndf.0.text,  # the text we want to process
                                      wordfield=wf_love, # the word field
                                      names=TRUE, # we want figure names instead of ids
                                      normalize.by.figure = TRUE
                                      )
dstat <- dstat[dstat$x>0,] # remove figures not using these words at all
barplot(dstat$x, 
        names.arg = dstat$figure,
        las=3, # turn axis labels
        cex.names=0.8, # smaller font on x axis
        col=qd.colors
      )
```

![](Word-Field-Analysis_files/figure-markdown_github/unnamed-chunk-6-1.png)

Word Field Definition
---------------------

We define word fields in plain text files, with one word per line and a file name that will become the field name. The QuaDramA word field definitions are stored on GitHub in [this repository](https://github.com/quadrama/metadata/tree/master/fields). In R, we will load them directly from there (which means we need an internet connection).

### Raw counts

``` r
ds <- dictionary.statistics(text,
      fieldnames=c("Krieg", "Liebe"),
      names=TRUE)
```

The variable `ds` will contain a table that looks similar to this:

| drama     | figure         | Krieg | Liebe |
|-----------|----------------|-------|-------|
| tg:rksp.0 | Emilia Galotti | 8     | 15    |
| ...       |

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
