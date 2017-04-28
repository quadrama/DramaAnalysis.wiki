We're assuming here that we have loaded some texts using `load.text()`, and that this text is stored as a data.frame in the variable `text`.

Who's talking how much?
-----------------------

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
mat
```

    ## $values
    ##       rksp.0 vndf.0
    ##  [1,]   5660   5585
    ##  [2,]   5553   5112
    ##  [3,]   2962   3322
    ##  [4,]   2775   2897
    ##  [5,]   2363   2749
    ##  [6,]   2040   2171
    ##  [7,]   1133   1393
    ##  [8,]    764    954
    ##  [9,]    678    737
    ## [10,]    623    654
    ## [11,]    366    397
    ## [12,]    203    338
    ## [13,]    106    305
    ## [14,]     97    278
    ## [15,]     42    268
    ## [16,]     NA    247
    ## [17,]     NA    200
    ## [18,]     NA    136
    ## [19,]     NA    115
    ## [20,]     NA     81
    ## [21,]     NA     80
    ## [22,]     NA     71
    ## [23,]     NA     64
    ## [24,]     NA     63
    ## [25,]     NA     62
    ## [26,]     NA     56
    ## [27,]     NA     49
    ## [28,]     NA     31
    ## [29,]     NA     30
    ## [30,]     NA     22
    ## [31,]     NA     18
    ## [32,]     NA     16
    ## [33,]     NA     14
    ## [34,]     NA     13
    ## [35,]     NA     10
    ## [36,]     NA      2
    ## [37,]     NA      2
    ## [38,]     NA     NA
    ## 
    ## $labels
    ##       rksp.0                               
    ##  [1,] "Marinelli, Kammerherr des Prinzen." 
    ##  [2,] "DER PRINZ"                          
    ##  [3,] "ORSINA"                             
    ##  [4,] "Odoardo,"                           
    ##  [5,] "Emilia Galotti."                    
    ##  [6,] "Claudia Galotti, Eltern der Emilia."
    ##  [7,] "APPIANI"                            
    ##  [8,] "Conti, Maler."                      
    ##  [9,] "Angelo, und einige Bediente."       
    ## [10,] "ODOARDO GALOTTI"                    
    ## [11,] "PIRRO"                              
    ## [12,] "BATTISTA"                           
    ## [13,] "CAMILLO ROTA"                       
    ## [14,] "CLAUDIA GALOTTI"                    
    ## [15,] "DER KAMMERDIENER"                   
    ## [16,] NA                                   
    ## [17,] NA                                   
    ## [18,] NA                                   
    ## [19,] NA                                   
    ## [20,] NA                                   
    ## [21,] NA                                   
    ## [22,] NA                                   
    ## [23,] NA                                   
    ## [24,] NA                                   
    ## [25,] NA                                   
    ## [26,] NA                                   
    ## [27,] NA                                   
    ## [28,] NA                                   
    ## [29,] NA                                   
    ## [30,] NA                                   
    ## [31,] NA                                   
    ## [32,] NA                                   
    ## [33,] NA                                   
    ## [34,] NA                                   
    ## [35,] NA                                   
    ## [36,] NA                                   
    ## [37,] NA                                   
    ##       vndf.0                                                             
    ##  [1,] "Romeo, Montagues Sohn"                                            
    ##  [2,] "Julia, Capulets Tochter"                                          
    ##  [3,] "LORENZO"                                                          
    ##  [4,] "WÄRTERIN"                                                         
    ##  [5,] "Capulet, Häupter zweier Häuser, welche in Zwist mit einander sind"
    ##  [6,] "Mercutio, Verwandter des Prinzen und Romeos Freund"               
    ##  [7,] "Benvolio, Montagues Neffe und Romeos Freund"                      
    ##  [8,] "Gräfin Capulet"                                                   
    ##  [9,] "Ein Page des Paris"                                               
    ## [10,] "Escalus, Prinz von Verona"                                        
    ## [11,] "Tybalt, Neffe der Gräfin Capulet"                                 
    ## [12,] "Montague"                                                         
    ## [13,] "Peter"                                                            
    ## [14,] "Balthasar, Romeos Diener"                                         
    ## [15,] "Simson"                                                           
    ## [16,] "DER BEDIENTE"                                                     
    ## [17,] "Gregorio, Bediente Capulets"                                      
    ## [18,] "ERSTER WÄCHTER"                                                   
    ## [19,] "MARCUS"                                                           
    ## [20,] "ERSTER BEDIENTE"                                                  
    ## [21,] "Abraham, Bedienter Montagues"                                     
    ## [22,] "ZWEITER MUSIKANT"                                                 
    ## [23,] "EIN BÜRGER"                                                       
    ## [24,] "Ein Apotheker"                                                    
    ## [25,] "ERSTER MUSIKANT"                                                  
    ## [26,] "Gräfin Montague"                                                  
    ## [27,] "ZWEITER BEDIENTE"                                                 
    ## [28,] "DRITTER WÄCHTER"                                                  
    ## [29,] "ZWEITER CAPULET"                                                  
    ## [30,] "ERSTER WÄRTER"                                                    
    ## [31,] ""                                                                 
    ## [32,] "ERSTE BEDIENTE"                                                   
    ## [33,] "DRITTER MUSIKANT"                                                 
    ## [34,] "ZWEITER WÄCHTER"                                                  
    ## [35,] "WÄCHTER"                                                          
    ## [36,] "Drei Musikanten"                                                  
    ## [37,] "WÄRTRERIN"                                                        
    ## 
    ## $cs
    ##       rksp.0 vndf.0
    ##  [1,]      0      0
    ##  [2,]   5660   5585
    ##  [3,]  11213  10697
    ##  [4,]  14175  14019
    ##  [5,]  16950  16916
    ##  [6,]  19313  19665
    ##  [7,]  21353  21836
    ##  [8,]  22486  23229
    ##  [9,]  23250  24183
    ## [10,]  23928  24920
    ## [11,]  24551  25574
    ## [12,]  24917  25971
    ## [13,]  25120  26309
    ## [14,]  25226  26614
    ## [15,]  25323  26892
    ## [16,]  25365  27160
    ## [17,]     NA  27407
    ## [18,]     NA  27607
    ## [19,]     NA  27743
    ## [20,]     NA  27858
    ## [21,]     NA  27939
    ## [22,]     NA  28019
    ## [23,]     NA  28090
    ## [24,]     NA  28154
    ## [25,]     NA  28217
    ## [26,]     NA  28279
    ## [27,]     NA  28335
    ## [28,]     NA  28384
    ## [29,]     NA  28415
    ## [30,]     NA  28445
    ## [31,]     NA  28467
    ## [32,]     NA  28485
    ## [33,]     NA  28501
    ## [34,]     NA  28515
    ## [35,]     NA  28528
    ## [36,]     NA  28538
    ## [37,]     NA  28540
    ## [38,]     NA  28542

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
