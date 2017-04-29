-   [Word Field Definition](#word-field-definition)
-   [Single word field](#single-word-field)
-   [Multiple Word Fields](#multiple-word-fields)
    -   [Bar plot by figure](#bar-plot-by-figure)
    -   [Bar plot by field](#bar-plot-by-field)

![0.4.1](https://img.shields.io/badge/version-0.4.1-blue.svg) ![0.4.2](https://img.shields.io/badge/version-0.4.2-blue.svg)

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

Multiple Word Fields
--------------------

The function `dictionary.statistics()` can be used to analyse multiple dictionaries at once. To this end, it is assumed that dictionaries are stored in text files that either are stored locally or reachable via a URL. In any case, the parameter `baseurl` can be used to specify a prefix, to which the field names are appended. By default, the baseurl `https://github.com/quadrama/metadata/tree/master/fields/` is used. Appending the field name "Liebe", for instance, thus results in the URL `https://github.com/quadrama/metadata/tree/master/fields/Liebe`, which is a plain text file.

The following examples use the baseurl `https://raw.githubusercontent.com/quadrama/metadata/ec8ae3ddd32fa71be4ea0e7f6c634002a002823d/fields/`, i.e., a specific version of the fields we have been using in QuaDramA.

``` r
baseUrl <- "https://raw.githubusercontent.com/quadrama/metadata/ec8ae3ddd32fa71be4ea0e7f6c634002a002823d/fields/"
dstat <- dictionary.statistics(vndf.0.text, 
                               fieldnames=c("Liebe", "Krieg", "Familie", "Ratio", "Religion"),
                               baseurl = baseUrl, 
                               names = TRUE,
                               normalize.by.figure = TRUE,
                               normalize.by.field = TRUE
                            )
colnames(dstat)       
```

    ## [1] "drama"    "figure"   "Liebe"    "Krieg"    "Familie"  "Ratio"   
    ## [7] "Religion"

The variable `dstat` now contains multiple columns, one for each word field.

### Bar plot by figure

We can now display the distribution of the words of a single figure over these word fields:

``` r
barplot(as.matrix(dstat[28,3:7]), # we select Romeo's line
        main="Romeo's speech", # plot title
        col=qd.colors # more colors
        )
```

![](Word-Field-Analysis_files/figure-markdown_github/unnamed-chunk-8-1.png)

### Bar plot by field

... but we can also analyse who uses words of a certain field how often

``` r
barplot(as.matrix(dstat$Liebe),
        main="Use of love words", # title for plot
        beside = TRUE, # not stacked
        names.arg = dstat$figure, # x axis labels
        las=3, # rotation for labels
        col=qd.colors, # more colors
        cex.names = 0.7 # font size
        )
```

![](Word-Field-Analysis_files/figure-markdown_github/unnamed-chunk-9-1.png)
