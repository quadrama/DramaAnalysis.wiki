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

Copresence
----------

Configuration matrices are also often used to get an overview of who is copresent on stage. First, we create a configuration matrix that only represents presence or absence of a figure (and we switch to scenes). Obviously, the resulting matrix has many more columns.

``` r
c <- configuration(rksp.0.mtext, only.presence = TRUE, by="Scene")
c$matrix
```

    ##        1     2     3     4     5     6     7     8     9    10    11    12
    ## 1   TRUE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE
    ## 2   TRUE  TRUE  TRUE  TRUE  TRUE  TRUE  TRUE  TRUE FALSE FALSE FALSE FALSE
    ## 3  FALSE  TRUE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 10 FALSE FALSE FALSE FALSE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 13 FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE FALSE FALSE FALSE
    ## 15 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE  TRUE FALSE  TRUE
    ## 16 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE  TRUE  TRUE
    ## 18 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE  TRUE
    ## 19 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE
    ## 24 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 26 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 27 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 46 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 66 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 72 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ##       13    14    15    16    17    18    19    20    21    22    23    24
    ## 1  FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 2  FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE  TRUE FALSE  TRUE
    ## 3  FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 10 FALSE FALSE FALSE FALSE  TRUE  TRUE FALSE  TRUE  TRUE  TRUE  TRUE  TRUE
    ## 13 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 15 FALSE  TRUE  TRUE  TRUE  TRUE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE
    ## 16 FALSE FALSE FALSE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 18 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 19 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE FALSE FALSE
    ## 24  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 26 FALSE  TRUE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE  TRUE
    ## 27 FALSE FALSE  TRUE  TRUE  TRUE  TRUE  TRUE FALSE FALSE FALSE FALSE FALSE
    ## 46 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE
    ## 66 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 72 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ##       25    26    27    28    29    30    31    32    33    34    35    36
    ## 1  FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 2  FALSE FALSE FALSE  TRUE  TRUE FALSE  TRUE FALSE FALSE FALSE FALSE  TRUE
    ## 3  FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 10  TRUE FALSE  TRUE  TRUE  TRUE  TRUE FALSE  TRUE  TRUE FALSE FALSE  TRUE
    ## 13 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 15 FALSE  TRUE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE
    ## 16 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 18 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE  TRUE  TRUE FALSE
    ## 19 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 24  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 26 FALSE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 27 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 46  TRUE  TRUE FALSE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 66 FALSE FALSE FALSE FALSE FALSE  TRUE  TRUE  TRUE  TRUE  TRUE  TRUE FALSE
    ## 72 FALSE FALSE FALSE FALSE FALSE FALSE FALSE FALSE  TRUE FALSE FALSE FALSE
    ##       37    38    39    40    41    42    43
    ## 1  FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 2  FALSE FALSE FALSE  TRUE FALSE FALSE  TRUE
    ## 3  FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 10 FALSE  TRUE FALSE  TRUE FALSE FALSE  TRUE
    ## 13 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 15 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 16 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 18 FALSE  TRUE FALSE  TRUE FALSE  TRUE  TRUE
    ## 19 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 24 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 26 FALSE FALSE FALSE FALSE FALSE  TRUE  TRUE
    ## 27 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 46 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 66 FALSE FALSE FALSE FALSE FALSE FALSE FALSE
    ## 72  TRUE FALSE  TRUE FALSE  TRUE FALSE FALSE

Creating a co-occurrence matrix is a simple matter of matrix multiplication:

``` r
rksp.0.co <- c$matrix %*% t(c$matrix)
rownames(rksp.0.co) <- c$figure
colnames(rksp.0.co) <- c$figure
rksp.0.co
```

    ##                                     DER KAMMERDIENER DER PRINZ
    ## DER KAMMERDIENER                                   2         2
    ## DER PRINZ                                          2        17
    ## Conti, Maler.                                      0         2
    ## Marinelli, Kammerherr des Prinzen.                 0         9
    ## CAMILLO ROTA                                       0         1
    ## Claudia Galotti, Eltern der Emilia.                0         0
    ## PIRRO                                              0         0
    ## Odoardo,                                           0         2
    ## Angelo, und einige Bediente.                       0         0
    ## CLAUDIA GALOTTI                                    0         0
    ## Emilia Galotti.                                    0         2
    ## APPIANI                                            0         0
    ## BATTISTA                                           0         1
    ## ORSINA                                             0         1
    ## ODOARDO GALOTTI                                    0         0
    ##                                     Conti, Maler.
    ## DER KAMMERDIENER                                0
    ## DER PRINZ                                       2
    ## Conti, Maler.                                   2
    ## Marinelli, Kammerherr des Prinzen.              0
    ## CAMILLO ROTA                                    0
    ## Claudia Galotti, Eltern der Emilia.             0
    ## PIRRO                                           0
    ## Odoardo,                                        0
    ## Angelo, und einige Bediente.                    0
    ## CLAUDIA GALOTTI                                 0
    ## Emilia Galotti.                                 0
    ## APPIANI                                         0
    ## BATTISTA                                        0
    ## ORSINA                                          0
    ## ODOARDO GALOTTI                                 0
    ##                                     Marinelli, Kammerherr des Prinzen.
    ## DER KAMMERDIENER                                                     0
    ## DER PRINZ                                                            9
    ## Conti, Maler.                                                        0
    ## Marinelli, Kammerherr des Prinzen.                                  19
    ## CAMILLO ROTA                                                         0
    ## Claudia Galotti, Eltern der Emilia.                                  2
    ## PIRRO                                                                1
    ## Odoardo,                                                             4
    ## Angelo, und einige Bediente.                                         1
    ## CLAUDIA GALOTTI                                                      1
    ## Emilia Galotti.                                                      4
    ## APPIANI                                                              2
    ## BATTISTA                                                             3
    ## ORSINA                                                               3
    ## ODOARDO GALOTTI                                                      1
    ##                                     CAMILLO ROTA
    ## DER KAMMERDIENER                               0
    ## DER PRINZ                                      1
    ## Conti, Maler.                                  0
    ## Marinelli, Kammerherr des Prinzen.             0
    ## CAMILLO ROTA                                   1
    ## Claudia Galotti, Eltern der Emilia.            0
    ## PIRRO                                          0
    ## Odoardo,                                       0
    ## Angelo, und einige Bediente.                   0
    ## CLAUDIA GALOTTI                                0
    ## Emilia Galotti.                                0
    ## APPIANI                                        0
    ## BATTISTA                                       0
    ## ORSINA                                         0
    ## ODOARDO GALOTTI                                0
    ##                                     Claudia Galotti, Eltern der Emilia.
    ## DER KAMMERDIENER                                                      0
    ## DER PRINZ                                                             0
    ## Conti, Maler.                                                         0
    ## Marinelli, Kammerherr des Prinzen.                                    2
    ## CAMILLO ROTA                                                          0
    ## Claudia Galotti, Eltern der Emilia.                                  11
    ## PIRRO                                                                 3
    ## Odoardo,                                                              3
    ## Angelo, und einige Bediente.                                          0
    ## CLAUDIA GALOTTI                                                       0
    ## Emilia Galotti.                                                       3
    ## APPIANI                                                               4
    ## BATTISTA                                                              1
    ## ORSINA                                                                1
    ## ODOARDO GALOTTI                                                       0
    ##                                     PIRRO Odoardo,
    ## DER KAMMERDIENER                        0        0
    ## DER PRINZ                               0        2
    ## Conti, Maler.                           0        0
    ## Marinelli, Kammerherr des Prinzen.      1        4
    ## CAMILLO ROTA                            0        0
    ## Claudia Galotti, Eltern der Emilia.     3        3
    ## PIRRO                                   4        1
    ## Odoardo,                                1        9
    ## Angelo, und einige Bediente.            1        0
    ## CLAUDIA GALOTTI                         0        0
    ## Emilia Galotti.                         0        2
    ## APPIANI                                 1        0
    ## BATTISTA                                0        0
    ## ORSINA                                  0        3
    ## ODOARDO GALOTTI                         0        1
    ##                                     Angelo, und einige Bediente.
    ## DER KAMMERDIENER                                               0
    ## DER PRINZ                                                      0
    ## Conti, Maler.                                                  0
    ## Marinelli, Kammerherr des Prinzen.                             1
    ## CAMILLO ROTA                                                   0
    ## Claudia Galotti, Eltern der Emilia.                            0
    ## PIRRO                                                          1
    ## Odoardo,                                                       0
    ## Angelo, und einige Bediente.                                   2
    ## CLAUDIA GALOTTI                                                0
    ## Emilia Galotti.                                                0
    ## APPIANI                                                        0
    ## BATTISTA                                                       0
    ## ORSINA                                                         0
    ## ODOARDO GALOTTI                                                0
    ##                                     CLAUDIA GALOTTI Emilia Galotti.
    ## DER KAMMERDIENER                                  0               0
    ## DER PRINZ                                         0               2
    ## Conti, Maler.                                     0               0
    ## Marinelli, Kammerherr des Prinzen.                1               4
    ## CAMILLO ROTA                                      0               0
    ## Claudia Galotti, Eltern der Emilia.               0               3
    ## PIRRO                                             0               0
    ## Odoardo,                                          0               2
    ## Angelo, und einige Bediente.                      0               0
    ## CLAUDIA GALOTTI                                   2               0
    ## Emilia Galotti.                                   0               7
    ## APPIANI                                           0               1
    ## BATTISTA                                          1               1
    ## ORSINA                                            0               0
    ## ODOARDO GALOTTI                                   0               0
    ##                                     APPIANI BATTISTA ORSINA
    ## DER KAMMERDIENER                          0        0      0
    ## DER PRINZ                                 0        1      1
    ## Conti, Maler.                             0        0      0
    ## Marinelli, Kammerherr des Prinzen.        2        3      3
    ## CAMILLO ROTA                              0        0      0
    ## Claudia Galotti, Eltern der Emilia.       4        1      1
    ## PIRRO                                     1        0      0
    ## Odoardo,                                  0        0      3
    ## Angelo, und einige Bediente.              0        0      0
    ## CLAUDIA GALOTTI                           0        1      0
    ## Emilia Galotti.                           1        1      0
    ## APPIANI                                   5        0      0
    ## BATTISTA                                  0        4      0
    ## ORSINA                                    0        0      6
    ## ODOARDO GALOTTI                           0        0      1
    ##                                     ODOARDO GALOTTI
    ## DER KAMMERDIENER                                  0
    ## DER PRINZ                                         0
    ## Conti, Maler.                                     0
    ## Marinelli, Kammerherr des Prinzen.                1
    ## CAMILLO ROTA                                      0
    ## Claudia Galotti, Eltern der Emilia.               0
    ## PIRRO                                             0
    ## Odoardo,                                          1
    ## Angelo, und einige Bediente.                      0
    ## CLAUDIA GALOTTI                                   0
    ## Emilia Galotti.                                   0
    ## APPIANI                                           0
    ## BATTISTA                                          0
    ## ORSINA                                            1
    ## ODOARDO GALOTTI                                   4

This can be visualised in a simple heat map:

``` r
image(rksp.0.co, col = rev(gray((0:15)/15)),xaxt= "n", yaxt= "n")
axis(1, at = seq(0,1,length.out = length(c$figure)), labels = c$figure, las=3)
axis(2, at = seq(0,1,length.out = length(c$figure)), labels = c$figure, las=1)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-6-1.png)

... or even a co-occurrence network, using the package `igraph`:

``` r
require(igraph)
```

    ## Loading required package: igraph

    ## 
    ## Attaching package: 'igraph'

    ## The following objects are masked from 'package:stats':
    ## 
    ##     decompose, spectrum

    ## The following object is masked from 'package:base':
    ## 
    ##     union

``` r
g <- graph_from_adjacency_matrix(rksp.0.co, weighted = TRUE, mode="undirected", diag=FALSE)
lay <- layout_nicely(g)
plot.igraph(g, layout=lay, vertex.label.cex=0.6, main="Co-Occurrence Network of Emilia Galotti", vertex.label.color="black", vertex.color=qd.colors[4], vertex.frame.color=NA, edge.width=E(g)$weight)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-7-1.png)
