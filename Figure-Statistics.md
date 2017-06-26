![1.0.0](https://img.shields.io/badge/v-1.0.0-blue.svg)

This guide is also available as a vignette in the R console: `vignette(Figure-Statistics)`.

---

-   [Who's talking how much? (Tokens)](#whos-talking-how-much-tokens)
-   [Who's talking how often? (Utterances)](#whos-talking-how-often-utterances)
-   [When are figures talking?](#when-are-figures-talking)

We're assuming here that we have loaded some texts using `loadText()`, and that this text is stored as a data.frame in the variable `text`. For this example, we have loaded Emilia Galotti and Romeo und Julia, both coming from the TextGrid repository. For demo purposes, one can use the data sets included in the package.

``` r
# Load Emilia Galotti
data(rksp.0)
# Load Romeo und Julia
data(vndf.0)

# make a joint table containing both
text <- rbind(rksp.0$mtext, vndf.0$mtext)
```

Who's talking how much? (Tokens)
--------------------------------

First, we calculate figure statistics.

``` r
fstat <- figureStatistics(text, names=TRUE, normalize=FALSE)
summary(fstat)
```

    ##     corpus             figure            begin.Act         end.Act      
    ##  Length:53907       Length:53907       Min.   :   387   Min.   : 26936  
    ##  Class :character   Class :character   1st Qu.: 26952   1st Qu.: 56777  
    ##  Mode  :character   Mode  :character   Median : 56794   Median : 79804  
    ##                                        Mean   : 57909   Mean   : 88047  
    ##                                        3rd Qu.: 79821   3rd Qu.:112805  
    ##                                        Max.   :130591   Max.   :152542  
    ##                                                                         
    ##    Number.Act     begin.Scene       end.Scene       Number.Scene   
    ##  Min.   :1.000   Min.   :   401   Min.   :  2521   Min.   : 1.000  
    ##  1st Qu.:2.000   1st Qu.: 36732   1st Qu.: 39838   1st Qu.: 2.000  
    ##  Median :3.000   Median : 69409   Median : 79677   Median : 4.000  
    ##  Mean   :2.855   Mean   : 69530   Mean   : 76537   Mean   : 3.879  
    ##  3rd Qu.:4.000   3rd Qu.:104134   3rd Qu.:110026   3rd Qu.: 5.000  
    ##  Max.   :5.000   Max.   :136438   Max.   :152542   Max.   :11.000  
    ##                                                                    
    ##      begin             end         Speaker.figure_surface
    ##  Min.   :   437   Min.   :  1155   Marinelli : 5660      
    ##  1st Qu.: 37171   1st Qu.: 37345   Romeo     : 5585      
    ##  Median : 72974   Median : 73212   Prinz     : 5553      
    ##  Mean   : 72860   Mean   : 73334   Julia     : 5112      
    ##  3rd Qu.:108197   3rd Qu.:108889   Odoardo G.: 3398      
    ##  Max.   :152267   Max.   :152542   (Other)   :28581      
    ##                                    NA's      :   18      
    ##  Speaker.figure_id Token.surface       Token.pos        
    ##  Min.   : 0.00     Length:53907       Length:53907      
    ##  1st Qu.: 4.00     Class :character   Class :character  
    ##  Median : 9.00     Mode  :character   Mode  :character  
    ##  Mean   :11.62                                          
    ##  3rd Qu.:18.00                                          
    ##  Max.   :43.00                                          
    ##  NA's   :18                                             
    ##  Token.lemma            length          tokens         types     
    ##  Length:53907       Min.   :25365   Min.   :   2   Min.   :   2  
    ##  Class :character   1st Qu.:25365   1st Qu.:2171   1st Qu.: 671  
    ##  Mode  :character   Median :28542   Median :3322   Median : 964  
    ##                     Mean   :27047   Mean   :3514   Mean   :1035  
    ##                     3rd Qu.:28542   3rd Qu.:5553   3rd Qu.:1350  
    ##                     Max.   :28542   Max.   :5660   Max.   :1767  
    ##                                                                  
    ##    utterances    utteranceLengthMean utteranceLengthSd   firstBegin    
    ##  Min.   :  1.0   Min.   : 2.00       Min.   : 1.528    Min.   :   437  
    ##  1st Qu.: 51.0   1st Qu.:27.30       1st Qu.:30.385    1st Qu.:  4943  
    ##  Median : 88.0   Median :35.37       Median :48.167    Median : 18411  
    ##  Mean   :100.5   Mean   :36.14       Mean   :46.588    Mean   : 23527  
    ##  3rd Qu.:153.0   3rd Qu.:44.07       3rd Qu.:53.486    3rd Qu.: 27410  
    ##  Max.   :221.0   Max.   :59.32       Max.   :94.678    Max.   :147300  
    ##                                      NA's   :126                       
    ##     lastEnd      
    ##  Min.   :  3768  
    ##  1st Qu.:128429  
    ##  Median :135639  
    ##  Mean   :125754  
    ##  3rd Qu.:145622  
    ##  Max.   :152542  
    ## 

This figure statistics table already contains all the information we need and can be inspected and analysed directly. The remaining steps are only needed if you want to plot this information as a stacked bar chart.

``` r
# Create a matrix
mat <- figurematrix(fstat)
summary(mat)
```

    ##        Length Class  Mode     
    ## values 53908  -none- numeric  
    ## labels 53907  -none- character
    ## cs     53908  -none- numeric

``` r
head(mat$values,5)
```

    ##      [,1]
    ## [1,] 5660
    ## [2,] 5660
    ## [3,] 5660
    ## [4,] 5660
    ## [5,] 5660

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

First, we will use the function `utteranceStatistics()` to extract numbers about utterances

``` r
ustat <- utteranceStatistics(rksp.0$mtext, 
                              numberOfFigures = 10, # include 10 figures per drama
                              normalizeByDramaLength = FALSE # use absolute values
                            )
colnames(ustat)
```

    ## [1] "corpus"          "drama"           "figure"          "begin"          
    ## [5] "utteranceLength"

This creates a table with a single row for each utterance. We can now inspect the variance in utterance length

``` r
par(mar=c(10,2,2,2))
boxplot(utteranceLength ~ figure, # what do we want to correlate 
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
ustat <- utteranceStatistics(rksp.0$mtext, 
                              numberOfFigures = 10, # include 10 figures per drama
                              normalizeByDramaLength = FALSE # use absolute values
                            )
par(mar=c(2,10,2,2))
stripchart(begin ~ figure, data=ustat, 
           las=1, # horizontal labels
           pch=20, # use a small bullet as symbol
           col=qd.colors, # get nice colors
           xaxt="n" # suppress the x axis
           )

# add vertical lines for act beginning
abline(v=unique(rksp.0$mtext$begin.Act)[-1])
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-9-1.png)

Please note that the information contained in this plot is very similar to the information in the [visual and relative configuration matrices](Configuration-Matrices).
