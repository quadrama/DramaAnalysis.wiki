-   [Who's talking how much? (Tokens)](#whos-talking-how-much-tokens)
-   [Who's talking how often? (Utterances)](#whos-talking-how-often-utterances)

![0.4.1](https://img.shields.io/badge/v-0.4.1-blue.svg) ![0.4.2](https://img.shields.io/badge/v-0.4.2-blue.svg)

We're assuming here that we have loaded some texts using `load.text()`, and that this text is stored as a data.frame in the variable `text`. For this example, we have loaded Emilia Galotti and Romeo und Julia, both coming from the TextGrid repository.

Who's talking how much? (Tokens)
--------------------------------

First, we calculate figure statistics.

``` r
fstat <- figure.statistics(text, names=TRUE, normalize=FALSE)
summary(fstat)
```

    ##     drama                             figure       tokens      
    ##  rksp.0:15                               : 1   Min.   :   2.0  
    ##  vndf.0:37   Abraham, Bedienter Montagues: 1   1st Qu.:  60.5  
    ##              Angelo, und einige Bediente.: 1   Median : 257.5  
    ##              APPIANI                     : 1   Mean   :1036.7  
    ##              Balthasar, Romeos Diener    : 1   3rd Qu.:1198.0  
    ##              BATTISTA                    : 1   Max.   :5660.0  
    ##              (Other)                     :46                   
    ##      types          utterances    utterance_length_mean
    ##  Min.   :   2.0   Min.   :  1.0   Min.   :  2.00       
    ##  1st Qu.:  47.5   1st Qu.:  3.0   1st Qu.: 15.94       
    ##  Median : 140.0   Median : 10.5   Median : 23.91       
    ##  Mean   : 354.8   Mean   : 31.5   Mean   : 27.72       
    ##  3rd Qu.: 495.0   3rd Qu.: 48.5   3rd Qu.: 33.47       
    ##  Max.   :1767.0   Max.   :221.0   Max.   :155.75       
    ##                                                        
    ##  utterance_length_sd  first_begin        last_end          length     
    ##  Min.   : 1.528      Min.   :   437   Min.   :  3768   Min.   :25365  
    ##  1st Qu.:11.332      1st Qu.:  4919   1st Qu.: 75088   1st Qu.:25365  
    ##  Median :28.863      Median : 29306   Median :128674   Median :28542  
    ##  Mean   :30.949      Mean   : 53536   Mean   :105136   Mean   :27626  
    ##  3rd Qu.:45.670      3rd Qu.:106816   3rd Qu.:143375   3rd Qu.:28542  
    ##  Max.   :99.975      Max.   :147300   Max.   :152542   Max.   :28542  
    ##  NA's   :9

This figure statistics table already contains all the information we need and can be inspected and analysed directly. The remaining steps are only needed if you want to plot this information as a stacked bar chart.

``` r
# Create a matrix
mat <- figurematrix(fstat)
summary(mat)
```

    ##        Length Class  Mode     
    ## values 76     -none- numeric  
    ## labels 74     -none- character
    ## cs     76     -none- numeric

``` r
head(mat$values,5)
```

    ##      rksp.0 vndf.0
    ## [1,]   5660   5585
    ## [2,]   5553   5112
    ## [3,]   2962   3322
    ## [4,]   2775   2897
    ## [5,]   2363   2749

`mat` is a list containing three things: `values` is a matrix storing the number of tokens a figure speaks, `labels` contains the names of figures corresponding to the respective cell in `values` and `cs` contains summed token numbers, such that the entries can be stacked.

``` r
# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

# Add figure names (if needed/wanted)
text(x=b,y=t(mat$cs+(mat$values/2)),
     labels=t(substr(mat$labels,0,20)))
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-3-1.png)

Since many of these labels are barely readable, we can restrict the number of displayed labels to, say, the top 5 figures (i.e., the five figures that speak the most). We do this by selecting only the top 5 rows in the matrices, using the function `head()`.

``` r
# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

top <- 5

# Add figure names (if needed/wanted)
text(x=b, y=t(head(mat$cs,top)+(head(mat$values,top)/2)),
     labels=t(substr(head(mat$labels,top),0,20)))
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-4-1.png)

Who's talking how often? (Utterances)
-------------------------------------

So far, we have counted words.
