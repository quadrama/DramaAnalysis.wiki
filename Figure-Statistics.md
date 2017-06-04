![0.5.1](https://img.shields.io/badge/v-0.5.1-blue.svg)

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
fstat <- figureStatistics(text, names=TRUE, normalize=FALSE)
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
    ##    utterances     utteranceLengthMean utteranceLengthSd   firstBegin    
    ##  Min.   :  1.00   Min.   : 2.00       Min.   : 1.528    Min.   :   437  
    ##  1st Qu.:  3.75   1st Qu.:15.94       1st Qu.:10.719    1st Qu.:  4830  
    ##  Median : 12.00   Median :23.91       Median :28.367    Median : 27273  
    ##  Mean   : 34.12   Mean   :25.46       Mean   :29.014    Mean   : 52028  
    ##  3rd Qu.: 50.25   3rd Qu.:32.07       3rd Qu.:41.900    3rd Qu.:123901  
    ##  Max.   :221.00   Max.   :59.32       Max.   :94.678    Max.   :147300  
    ##                                       NA's   :7                         
    ##     lastEnd           length     
    ##  Min.   :  3768   Min.   :25365  
    ##  1st Qu.: 76521   1st Qu.:25365  
    ##  Median :129572   Median :28542  
    ##  Mean   :106552   Mean   :27682  
    ##  3rd Qu.:145428   3rd Qu.:28542  
    ##  Max.   :152542   Max.   :28542  
    ## 

This figure statistics table already contains all the information we need and can be inspected and analysed directly. The remaining steps are only needed if you want to plot this information as a stacked bar chart.

``` r
# Create a matrix
mat <- figurematrix(fstat)
```

    ##      drama             figure tokens types utterances utteranceLengthMean
    ##  1: rksp.0          DER PRINZ   5553  1307        157            35.36943
    ##  2: rksp.0   DER KAMMERDIENER     42    34          6             7.00000
    ##  3: rksp.0              Conti    764   325         24            31.83333
    ##  4: rksp.0          Marinelli   5660  1350        221            25.61086
    ##  5: rksp.0       CAMILLO ROTA    106    62          6            17.66667
    ##  6: rksp.0    CLAUDIA GALOTTI   2137   671         73            29.27397
    ##  7: rksp.0              PIRRO    366   207         25            14.64000
    ##  8: rksp.0    ODOARDO GALOTTI   3398   935        108            31.46296
    ##  9: rksp.0             Angelo    678   315         28            24.21429
    ## 10: rksp.0     EMILIA GALOTTI   2363   661         64            36.92188
    ## 11: rksp.0            APPIANI   1133   433         48            23.60417
    ## 12: rksp.0           BATTISTA    203   117         11            18.45455
    ## 13: rksp.0             ORSINA   2962   794         64            46.28125
    ## 14: vndf.0             Simson    268   142         17            15.76471
    ## 15: vndf.0           Gregorio    200   138         14            14.28571
    ## 16: vndf.0            Abraham     80    51          6            13.33333
    ## 17: vndf.0           Benvolio   1393   645         62            22.46774
    ## 18: vndf.0             Tybalt    397   226         19            20.89474
    ## 19: vndf.0         EIN BÜRGER     64    49          3            21.33333
    ## 20: vndf.0       Graf Capulet   2749   964         50            54.98000
    ## 21: vndf.0     Gräfin Capulet    954   445         42            22.71429
    ## 22: vndf.0      Graf Montague    338   225          9            37.55556
    ## 23: vndf.0    Gräfin Montague     56    46          3            18.66667
    ## 24: vndf.0            Escalus    654   384         16            40.87500
    ## 25: vndf.0              Romeo   5585  1767        153            36.50327
    ## 26: vndf.0 Ein Page des Paris    737   386         27            27.29630
    ## 27: vndf.0       DER BEDIENTE    247   138         10            24.70000
    ## 28: vndf.0           WÄRTERIN   2917   863         89            32.77528
    ## 29: vndf.0              Julia   5112  1554        116            44.06897
    ## 30: vndf.0           Mercutio   2171   906         51            42.56863
    ## 31: vndf.0    ERSTER BEDIENTE     81    57          3            27.00000
    ## 32: vndf.0   ZWEITER BEDIENTE     49    40          2            24.50000
    ## 33: vndf.0    ZWEITER CAPULET     30    17          2            15.00000
    ## 34: vndf.0            LORENZO   3322  1236         56            59.32143
    ## 35: vndf.0              Peter    305   153         12            25.41667
    ## 36: vndf.0     ERSTE BEDIENTE     16    15          1            16.00000
    ## 37: vndf.0    ERSTER MUSIKANT     62    48          6            10.33333
    ## 38: vndf.0   ZWEITER MUSIKANT     71    59          4            17.75000
    ## 39: vndf.0    Drei Musikanten      2     2          1             2.00000
    ## 40: vndf.0   DRITTER MUSIKANT     14    11          1            14.00000
    ## 41: vndf.0          Balthasar    278   149         12            23.16667
    ## 42: vndf.0      Ein Apotheker     63    54          4            15.75000
    ## 43: vndf.0             MARCUS    115    83          4            28.75000
    ## 44: vndf.0            WÄCHTER     10    10          1            10.00000
    ## 45: vndf.0     ERSTER WÄCHTER    136    95          4            34.00000
    ## 46: vndf.0    ZWEITER WÄCHTER     13    13          1            13.00000
    ## 47: vndf.0    DRITTER WÄCHTER     31    28          1            31.00000
    ## 48: vndf.0      ERSTER WÄRTER     22    21          1            22.00000
    ##      drama             figure tokens types utterances utteranceLengthMean
    ##     utteranceLengthSd firstBegin lastEnd length rank
    ##  1:         43.172327        437  136152  25365    2
    ##  2:          5.215362       1160   24974  25365   13
    ##  3:         40.141778       2667   12228  25365    8
    ##  4:         30.384695      13166  134570  25365    1
    ##  5:         19.179851      25599   26936  25365   12
    ##  6:         29.318301      27029  112598  25365    6
    ##  7:         10.719453      27136   50463  25365   10
    ##  8:         41.899842      27410  135639  25365    3
    ##  9:         21.382508      28804   64922  25365    9
    ## 10:         48.166808      36801  135024  25365    5
    ## 11:         25.821597      44486   56777  25365    7
    ## 12:         33.380724      67514   86541  25365   11
    ## 13:         52.298129      88156  112254  25365    4
    ## 14:          8.598906       1083    3768  28542   15
    ## 15:          9.769880       1162   30741  28542   17
    ## 16:         11.944315       2918  116513  28542   21
    ## 17:         32.391416       3773   78614  28542    7
    ## 18:         14.286337       3888   96084  28542   11
    ## 19:          1.527525       4354   76978  28542   23
    ## 20:         54.265218       4513  152261  28542    5
    ## 21:         24.111818       4574  147770  28542    8
    ## 22:         31.816313       4780  152169  28542   12
    ## 23:          8.386497       4846   79134  28542   26
    ## 24:         50.663432       4943  152542  28542   10
    ## 25:         53.485503       8817  142712  28542    1
    ## 26:         28.366848      13032  151370  28542    9
    ## 27:         29.378942      14778   32212  28542   16
    ## 28:         50.041745      18411  128429  28542    4
    ## 29:         63.547548      18585  145622  28542    2
    ## 30:         56.856400      24568   75151  28542    6
    ## 31:         16.643317      29807   30506  28542   20
    ## 32:          3.535534      29935  122766  28542   27
    ## 33:          9.899495      31628   31959  28542   29
    ## 34:         94.678232      49534  150598  28542    3
    ## 35:         21.546813      58061  130356  28542   13
    ## 36:                NA     122459  122526  28542   31
    ## 37:          3.444803     128228  130417  28542   25
    ## 38:          6.898067     128435  130574  28542   22
    ## 39:                NA     129073  129091  28542   35
    ## 40:                NA     129987  130054  28542   32
    ## 41:         20.497598     131445  150970  28542   14
    ## 42:         10.626225     133385  134511  28542   24
    ## 43:         29.959695     134978  136061  28542   19
    ## 44:                NA     145307  145363  28542   34
    ## 45:         41.319890     145682  147234  28542   18
    ## 46:                NA     146270  146349  28542   33
    ## 47:                NA     146456  146607  28542   28
    ## 48:                NA     147300  147429  28542   30
    ##     utteranceLengthSd firstBegin lastEnd length rank

``` r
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

First, we will use the function `utteranceStatistics()` to extract numbers about utterances

``` r
ustat <- utteranceStatistics(rksp.0.text, 
                              numberOfFigures = 10, # include 10 figures per drama
                              normalizeByDramaLength = FALSE # use absolute values
                            )
colnames(ustat)
```

    ## [1] "drama"           "figure"          "begin"           "dramaLength"    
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
data(rksp.0.mtext)

ustat <- utteranceStatistics(rksp.0.mtext, 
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
abline(v=unique(rksp.0.mtext$begin.Act)[-1])
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-9-1.png)

Please note that the information contained in this plot is very similar to the information in the [visual and relative configuration matrices](Configuration-Matrices).
