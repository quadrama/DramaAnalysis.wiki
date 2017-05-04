![0.4.2](https://img.shields.io/badge/v-0.4.2-blue.svg)

This guide is also available as a vignette in the R console: `vignette(Figure-Statistics)`.

---

-   [Who's talking how much? (Tokens)](#whos-talking-how-much-tokens)
-   [Who's talking how often? (Utterances)](#whos-talking-how-often-utterances)
-   [When are figures talking?](#when-are-figures-talking)

We're assuming here that we have loaded some texts using `load.text()`, and that this text is stored as a data.frame in the variable `text`. For this example, we have loaded Emilia Galotti and Romeo und Julia, both coming from the TextGrid repository. For demo purposes, one can use the data sets included in the package.

``` r
# Load Emilia Galotti
data(rksp.0.text)
# Load Romeo und Julia
data(vndf.0.text)

# make a joint table containing both
text <- rbind(rksp.0.text, vndf.0.text)
```

Who's talking how much? (Tokens)
--------------------------------

First, we calculate figure statistics.

``` r
fstat <- figure.statistics(text, names=TRUE, normalize=FALSE)
summary(fstat)
```

    ##     drama                figure       tokens            types        
    ##  rksp.0:13   Angelo         : 1   Min.   :   2.00   Min.   :   2.00  
    ##  vndf.0:35   APPIANI        : 1   1st Qu.:  62.75   1st Qu.:  48.75  
    ##              BATTISTA       : 1   Median : 273.00   Median : 145.50  
    ##              CAMILLO ROTA   : 1   Mean   :1123.06   Mean   : 379.81  
    ##              CLAUDIA GALOTTI: 1   3rd Qu.:1579.00   3rd Qu.: 649.00  
    ##              Conti          : 1   Max.   :5660.00   Max.   :1767.00  
    ##              (Other)        :42                                      
    ##    utterances     utterance_length_mean utterance_length_sd
    ##  Min.   :  1.00   Min.   : 2.00         Min.   : 1.528     
    ##  1st Qu.:  3.75   1st Qu.:15.94         1st Qu.:10.719     
    ##  Median : 12.00   Median :23.91         Median :28.367     
    ##  Mean   : 34.12   Mean   :25.46         Mean   :29.014     
    ##  3rd Qu.: 50.25   3rd Qu.:32.07         3rd Qu.:41.900     
    ##  Max.   :221.00   Max.   :59.32         Max.   :94.678     
    ##                                         NA's   :7          
    ##   first_begin        last_end          length     
    ##  Min.   :   437   Min.   :  3768   Min.   :25365  
    ##  1st Qu.:  4830   1st Qu.: 76521   1st Qu.:25365  
    ##  Median : 27273   Median :129572   Median :28542  
    ##  Mean   : 52028   Mean   :106552   Mean   :27682  
    ##  3rd Qu.:123901   3rd Qu.:145428   3rd Qu.:28542  
    ##  Max.   :147300   Max.   :152542   Max.   :28542  
    ## 

This figure statistics table already contains all the information we need and can be inspected and analysed directly. The remaining steps are only needed if you want to plot this information as a stacked bar chart.

``` r
# Create a matrix
mat <- figurematrix(fstat)
summary(mat)
```

    ##        Length Class  Mode     
    ## values 72     -none- numeric  
    ## labels 70     -none- character
    ## cs     72     -none- numeric

``` r
head(mat$values,5)
```

    ##      rksp.0 vndf.0
    ## [1,]   5660   5585
    ## [2,]   5553   5112
    ## [3,]   3398   3322
    ## [4,]   2962   2917
    ## [5,]   2363   2749

`mat` is a list containing three things: `values` is a matrix storing the number of tokens a figure speaks, `labels` contains the names of figures corresponding to the respective cell in `values` and `cs` contains summed token numbers, such that the entries can be stacked.

``` r
# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

# Add figure names (if needed/wanted)
text(x=b,y=t(mat$cs+(mat$values/2)),
     labels=t(substr(mat$labels,0,20)))
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-4-1.png)

Since many of these labels are barely readable, we can restrict the number of displayed labels to, say, the top 5 figures (i.e., the five figures that speak the most). We do this by selecting only the top 5 rows in the matrices, using the function `head()`.

``` r
# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

top <- 5

# Add figure names (if needed/wanted)
text(x=b, y=t(head(mat$cs,top)+(head(mat$values,top)/2)),
     labels=t(substr(head(mat$labels,top),0,20)))
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-5-1.png)

Who's talking how often? (Utterances)
-------------------------------------

So far, we have counted words. Now we will turn to utterances, and their properties.

First, we will use the function `utterance_statistics()` to extract numbers about utterances

``` r
ustat <- utterance_statistics(rksp.0.text, 
                              num.figures = 10, # include 10 figures per drama
                              normalize.by.drama.length = FALSE # use absolute values
                            )
colnames(ustat)
```

    ## [1] "drama"            "figure"           "begin"           
    ## [4] "drama_length"     "utterance_length"

This creates a table with a single row for each utterance. We can now inspect the variance in utterance length

``` r
par(mar=c(10,2,2,2))
boxplot(utterance_length ~ figure, # what do we want to correlate 
        data=ustat, 
        las = 3 # rotate axis labels
      )
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-7-1.png)

When are figures talking?
-------------------------

While the above displays the *length* of utterances, we can also display the position of utterances, i.e., where in the text are they taking place?

``` r
par(mar=c(2,10,2,2))
stripchart(begin ~ figure, data=ustat, 
           las=1, # horizontal labels
           pch=20, # use a small bullet as symbol
           col=qd.colors # get nice colors
           )
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-8-1.png)

Each dot in this plot represents one utterance, the x-axis is measured in character positions. This is not really intuitive, but the flow from left to right represents the flow of the text.

Now it would be useful to include information on act/scene boundaries in this plot. This can be done by accessing the segmented text table. The first commands work just as before, with the exception of being applied to the variable `rksp.0.mtext`.

``` r
data(rksp.0.mtext)

ustat <- utterance_statistics(rksp.0.mtext, 
                              num.figures = 10, # include 10 figures per drama
                              normalize.by.drama.length = FALSE # use absolute values
                            )
par(mar=c(2,10,2,2))
stripchart(begin ~ figure, data=ustat, 
           las=1, # horizontal labels
           pch=20, # use a small bullet as symbol
           col=qd.colors, # get nice colors
           xaxt="n" # suppress the x axis
           )

# add vertical lines for act beginning
abline(v=unique(rksp.0.mtext$begin.Act)[-1])
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-9-1.png)

Please note that the information contained in this plot is very similar to the information in the [visual and relative configuration matrices](Configuration-Matrices).
