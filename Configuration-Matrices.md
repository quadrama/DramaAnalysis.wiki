Loading texts
-------------

As configuration matrices are dependent on information about acts and scenes, we need to load the texts in such a way that this information is present. The function `load.text2()` does exactly that. Alternatively, one can use the dataset `rksp.0.mtext`.

``` r
library(DramaAnalysis)
```

    ## Loading required package: rJava

    ## Loading required package: methods

``` r
data(rksp.0.mtext)
colnames(rksp.0.mtext)
```

    ##  [1] "drama"                  "length.Act"            
    ##  [3] "begin.Act"              "end.Act"               
    ##  [5] "Number.Act"             "Regular.Act"           
    ##  [7] "length.Scene"           "begin.Scene"           
    ##  [9] "end.Scene"              "Number.Scene"          
    ## [11] "Regular.Scene"          "length"                
    ## [13] "begin"                  "end"                   
    ## [15] "Speaker.figure_surface" "Speaker.figure_id"     
    ## [17] "Token.surface"          "Token.pos"             
    ## [19] "Token.lemma"

In addition to the regular text and speakers, this table also contains informatio about the scenes and acts in which each token is spoken.

``` r
c <- configuration(rksp.0.mtext)
c$matrix
```

    ##       1    2    3    4    5
    ## 1   106    0    0    0    0
    ## 2   764    0    0    0    0
    ## 3    42    0    0    0    0
    ## 4  2947    0  965  809  832
    ## 5  1062  527 1857 1377  837
    ## 6     0  416  262    0    0
    ## 7     0 1133    0    0    0
    ## 8     0   86   11    0    0
    ## 9     0 1178  630  232    0
    ## 10    0 1189  417    0  757
    ## 12    0  622    0  759 1394
    ## 13    0  366    0    0    0
    ## 15    0    0  195    8    0
    ## 25    0    0    0    6  617
    ## 27    0    0    0 2962    0

``` r
c$figure
```

    ##  [1] CAMILLO ROTA                       
    ##  [2] Conti, Maler.                      
    ##  [3] DER KAMMERDIENER                   
    ##  [4] DER PRINZ                          
    ##  [5] Marinelli, Kammerherr des Prinzen. 
    ##  [6] Angelo, und einige Bediente.       
    ##  [7] APPIANI                            
    ##  [8] CLAUDIA GALOTTI                    
    ##  [9] Claudia Galotti, Eltern der Emilia.
    ## [10] Emilia Galotti.                    
    ## [11] Odoardo,                           
    ## [12] PIRRO                              
    ## [13] BATTISTA                           
    ## [14] ODOARDO GALOTTI                    
    ## [15] ORSINA                             
    ## 15 Levels: Angelo, und einige Bediente. APPIANI BATTISTA ... PIRRO

This creates a basic configuration matrix, but instead of just containing the presence or absence of a figure, it contains the number of spoken tokens for each act for each figure.

We can use this easily to create a stacked bar chart, showing the distribution visually (you probably need a color palette with more than ten colors ... )

``` r
barplot(c$matrix, legend.text = c$figure, args.legend = list(cex=0.5), col=qd.colors)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-2-1.png)

Since each act has a different length, it would be useful to normalize each block, according to the total number of spoken tokens. This way, we can display the relative active presence of each figure in each act. We normalize by dividing by the sum of each column.

``` r
c$matrix <- scale(c$matrix, center=FALSE, scale=colSums(c$matrix))
c$matrix
```

    ##              1          2           3            4         5
    ## 1  0.021540337 0.00000000 0.000000000 0.0000000000 0.0000000
    ## 2  0.155252997 0.00000000 0.000000000 0.0000000000 0.0000000
    ## 3  0.008534851 0.00000000 0.000000000 0.0000000000 0.0000000
    ## 4  0.598862020 0.00000000 0.222504035 0.1314805786 0.1875141
    ## 5  0.215809795 0.09552293 0.428176159 0.2237932716 0.1886410
    ## 6  0.000000000 0.07540330 0.060410422 0.0000000000 0.0000000
    ## 7  0.000000000 0.20536523 0.000000000 0.0000000000 0.0000000
    ## 8  0.000000000 0.01558818 0.002536315 0.0000000000 0.0000000
    ## 9  0.000000000 0.21352184 0.145261702 0.0377051845 0.0000000
    ## 10 0.000000000 0.21551568 0.096149412 0.0000000000 0.1706108
    ## 12 0.000000000 0.11274243 0.000000000 0.1233544612 0.3141762
    ## 13 0.000000000 0.06634040 0.000000000 0.0000000000 0.0000000
    ## 15 0.000000000 0.00000000 0.044961955 0.0013001788 0.0000000
    ## 25 0.000000000 0.00000000 0.000000000 0.0009751341 0.1390579
    ## 27 0.000000000 0.00000000 0.000000000 0.4813911913 0.0000000
    ## attr(,"scaled:scale")
    ##    1    2    3    4    5 
    ## 4921 5517 4337 6153 4437

``` r
barplot(c$matrix, legend.text = c$figure, args.legend = list(cex=0.5), col=qd.colors)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-3-1.png)
