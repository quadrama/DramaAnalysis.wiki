-   [Matrices](#matrices)
-   [Copresence](#copresence)
    -   [As Heatmap](#as-heatmap)
    -   [As Network](#as-network)
    -   [Graph Export](#graph-export)
-   [References](#references)

![0.4.2](https://img.shields.io/badge/v-0.4.2-blue.svg)

Matrices
--------

As configuration matrices (Pfister 1988) are dependent on information about acts and scenes, we need to load the texts in such a way that this information is present. The function `load.text2()` does exactly that. Alternatively, one can use the dataset `rksp.0.mtext`.

``` r
require(DramaAnalysis)
```

    ## Loading required package: DramaAnalysis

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
    ## 8     0 1264  641  232    0
    ## 9     0 1189  417    0  757
    ## 11    0  622    0  765 2011
    ## 12    0  366    0    0    0
    ## 14    0    0  195    8    0
    ## 24    0    0    0 2962    0

``` r
c$figure
```

    ##  [1] CAMILLO ROTA     Conti            DER KAMMERDIENER DER PRINZ       
    ##  [5] Marinelli        Angelo           APPIANI          CLAUDIA GALOTTI 
    ##  [9] EMILIA GALOTTI   ODOARDO GALOTTI  PIRRO            BATTISTA        
    ## [13] ORSINA          
    ## 13 Levels: Angelo APPIANI BATTISTA CAMILLO ROTA CLAUDIA GALOTTI ... PIRRO

This creates a basic configuration matrix, but instead of just containing the presence or absence of a figure, it contains the number of spoken tokens for each act for each figure.

We can use this easily to create a stacked bar chart, showing the distribution visually (you probably need a color palette with more than ten colors ... )

``` r
barplot(c$matrix, 
        legend.text = c$figure, # legend text
        args.legend = list(cex=0.5), # smaller text in legend
        col=qd.colors)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-2-1.png)

Since each act has a different length, it would be useful to normalize each block, according to the total number of spoken tokens. This way, we can display the relative active presence of each figure in each act. We normalize by dividing by the sum of each column.

``` r
c$matrix <- scale(c$matrix, center=FALSE, scale=colSums(c$matrix))
c$matrix
```

    ##              1          2          3           4         5
    ## 1  0.021540337 0.00000000 0.00000000 0.000000000 0.0000000
    ## 2  0.155252997 0.00000000 0.00000000 0.000000000 0.0000000
    ## 3  0.008534851 0.00000000 0.00000000 0.000000000 0.0000000
    ## 4  0.598862020 0.00000000 0.22250404 0.131480579 0.1875141
    ## 5  0.215809795 0.09552293 0.42817616 0.223793272 0.1886410
    ## 6  0.000000000 0.07540330 0.06041042 0.000000000 0.0000000
    ## 7  0.000000000 0.20536523 0.00000000 0.000000000 0.0000000
    ## 8  0.000000000 0.22911002 0.14779802 0.037705184 0.0000000
    ## 9  0.000000000 0.21551568 0.09614941 0.000000000 0.1706108
    ## 11 0.000000000 0.11274243 0.00000000 0.124329595 0.4532342
    ## 12 0.000000000 0.06634040 0.00000000 0.000000000 0.0000000
    ## 14 0.000000000 0.00000000 0.04496196 0.001300179 0.0000000
    ## 24 0.000000000 0.00000000 0.00000000 0.481391191 0.0000000
    ## attr(,"scaled:scale")
    ##    1    2    3    4    5 
    ## 4921 5517 4337 6153 4437

``` r
barplot(c$matrix, 
        legend.text=c$figure, # set legend text
        args.legend=list(cex=0.5), # smaller font in legend
        col=qd.colors)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-3-1.png)

Copresence
----------

Configuration matrices are also often used to get an overview of who is copresent on stage. First, we create a configuration matrix that only represents presence or absence of a figure (and we switch to scenes). Obviously, the resulting matrix has many more columns.

``` r
c <- configuration(rksp.0.mtext, only.presence = TRUE, by="Scene")

# to see the matrix (not shown here):
# c$matrix 
```

Creating a co-occurrence matrix is a simple matter of matrix multiplication:

``` r
rksp.0.co <- c$matrix %*% t(c$matrix)
rownames(rksp.0.co) <- c$figure
colnames(rksp.0.co) <- c$figure
rksp.0.co
```

    ##                  DER KAMMERDIENER DER PRINZ Conti Marinelli CAMILLO ROTA
    ## DER KAMMERDIENER                2         2     0         0            0
    ## DER PRINZ                       2        17     2         9            1
    ## Conti                           0         2     2         0            0
    ## Marinelli                       0         9     0        19            0
    ## CAMILLO ROTA                    0         1     0         0            1
    ## CLAUDIA GALOTTI                 0         0     0         3            0
    ## PIRRO                           0         0     0         1            0
    ## ODOARDO GALOTTI                 0         2     0         4            0
    ## Angelo                          0         0     0         1            0
    ## EMILIA GALOTTI                  0         2     0         4            0
    ## APPIANI                         0         0     0         2            0
    ## BATTISTA                        0         1     0         3            0
    ## ORSINA                          0         1     0         3            0
    ##                  CLAUDIA GALOTTI PIRRO ODOARDO GALOTTI Angelo
    ## DER KAMMERDIENER               0     0               0      0
    ## DER PRINZ                      0     0               2      0
    ## Conti                          0     0               0      0
    ## Marinelli                      3     1               4      1
    ## CAMILLO ROTA                   0     0               0      0
    ## CLAUDIA GALOTTI               13     3               3      0
    ## PIRRO                          3     4               1      1
    ## ODOARDO GALOTTI                3     1              12      0
    ## Angelo                         0     1               0      2
    ## EMILIA GALOTTI                 3     0               2      0
    ## APPIANI                        4     1               0      0
    ## BATTISTA                       2     0               0      0
    ## ORSINA                         1     0               3      0
    ##                  EMILIA GALOTTI APPIANI BATTISTA ORSINA
    ## DER KAMMERDIENER              0       0        0      0
    ## DER PRINZ                     2       0        1      1
    ## Conti                         0       0        0      0
    ## Marinelli                     4       2        3      3
    ## CAMILLO ROTA                  0       0        0      0
    ## CLAUDIA GALOTTI               3       4        2      1
    ## PIRRO                         0       1        0      0
    ## ODOARDO GALOTTI               2       0        0      3
    ## Angelo                        0       0        0      0
    ## EMILIA GALOTTI                7       1        1      0
    ## APPIANI                       1       5        0      0
    ## BATTISTA                      1       0        4      0
    ## ORSINA                        0       0        0      6

### As Heatmap

This can be visualised in a simple heat map:

``` r
rksp.0.co[lower.tri(rksp.0.co,diag=TRUE)] <- NA

par(mar=c(10,10,1,1)) # plot margins
image(rksp.0.co, 
      col = rgb(64,111,184, alpha=(seq(0,255)),maxColorValue = 256),#rev(gray((0:15)/15)),
      xaxt= "n", # no x axis
      yaxt= "n",  # no y axis
      frame=TRUE
      )
# add the x axis
axis(1, at = seq(0,1,length.out = length(c$figure)), labels = c$figure, las=3)
# add the y axis
axis(2, at = seq(0,1,length.out = length(c$figure)), labels = c$figure, las=1)
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-6-1.png)

Apparently, Marinelli and Der Prinz have the most shared scenes. Marinelli also shares a scene with most other figures (vertical bar).

### As Network

... or even a co-occurrence network, using the package `igraph`. A nice introduction in igraph can be found in (Arnold and Tilton 2015), particularly for literary networks.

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
g <- graph_from_adjacency_matrix(rksp.0.co, 
                                 weighted=TRUE, # weighted graph
                                 mode="undirected", # no direction
                                 diag=FALSE # no looping edges
                                )

# Now we plot
plot.igraph(g, 
            layout=layout_with_gem, # how to lay out the graph
            main="Co-Occurrence Network of Emilia Galotti",  # title
            vertex.label.cex=0.6, # label size
            vertex.label.color="black", # font color
            vertex.color=qd.colors[4], # vertex color
            vertex.frame.color=NA, # no vertex border
            edge.width=E(g)$weight # edges are scaled according to their weight
            )  
```

![](Configuration-Matrices_files/figure-markdown_github/unnamed-chunk-7-1.png)

### Graph Export

As a final step, one might want to further work on the graph using [Gephi](https://gephi.org), or other tools. In order to do so, one can export the graph into an appropriate file:

``` r
write_graph(g, 
            "rksp.0.graphml",
            format="graphml")
```

This results in a file called [`rksp.0.graphml`](rksp.0.graphml), that starts similarly as this:

``` xml
<?xml version="1.0" encoding="UTF-8"?>
<graphml xmlns="http://graphml.graphdrawing.org/xmlns"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://graphml.graphdrawing.org/xmlns
         http://graphml.graphdrawing.org/xmlns/1.0/graphml.xsd">
<!-- Created by igraph -->
  <key id="v_name" for="node" attr.name="name" attr.type="string"/>
  <key id="e_weight" for="edge" attr.name="weight" attr.type="double"/>
  <graph id="G" edgedefault="undirected">
    <node id="n0">
      <data key="v_name">DER KAMMERDIENER</data>
    </node>
    <node id="n1">
      <data key="v_name">DER PRINZ</data>
    </node>
    ...
```

This file can be opened with Gephi.

References
----------

Arnold, Taylor, and Lauren Tilton. 2015. *Humanities Data in R*. Springer International Publishing. doi:[10.1007/978-3-319-20702-5](https://doi.org/10.1007/978-3-319-20702-5).

Pfister, Manfred. 1988. *The Theory and Analysis of Drama*. Translated by John Halliday. European Studies in English Literature. Cambridge University Press. doi:[10.1017/CBO9780511553998](https://doi.org/10.1017/CBO9780511553998).
