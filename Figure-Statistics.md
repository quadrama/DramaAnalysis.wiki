We're assuming here that we have loaded some texts using `load.text()`, and that this text is stored as a data.frame in the variable `text`.

Who's talking how much?
-----------------------

First, we calculate figure statistics.

``` r
fstat <- figure.statistics(text, names=TRUE, normalize=FALSE)
fstat
```

    ##     drama
    ## 1  vndf.0
    ## 2  vndf.0
    ## 3  rksp.0
    ## 4  rksp.0
    ## 5  vndf.0
    ## 6  rksp.0
    ## 7  vndf.0
    ## 8  rksp.0
    ## 9  vndf.0
    ## 10 rksp.0
    ## 11 rksp.0
    ## 12 rksp.0
    ## 13 vndf.0
    ## 14 rksp.0
    ## 15 rksp.0
    ## 16 vndf.0
    ## 17 vndf.0
    ## 18 vndf.0
    ## 19 vndf.0
    ## 20 vndf.0
    ## 21 vndf.0
    ## 22 rksp.0
    ## 23 vndf.0
    ## 24 vndf.0
    ## 25 vndf.0
    ## 26 vndf.0
    ## 27 vndf.0
    ## 28 vndf.0
    ## 29 vndf.0
    ## 30 vndf.0
    ## 31 vndf.0
    ## 32 vndf.0
    ## 33 vndf.0
    ## 34 vndf.0
    ## 35 rksp.0
    ## 36 vndf.0
    ## 37 vndf.0
    ## 38 rksp.0
    ## 39 rksp.0
    ## 40 rksp.0
    ## 41 vndf.0
    ## 42 rksp.0
    ## 43 vndf.0
    ## 44 vndf.0
    ## 45 vndf.0
    ## 46 vndf.0
    ## 47 vndf.0
    ## 48 vndf.0
    ## 49 vndf.0
    ## 50 vndf.0
    ## 51 vndf.0
    ## 52 vndf.0
    ##                                                               figure
    ## 1                                                                   
    ## 2                                       Abraham, Bedienter Montagues
    ## 3                                       Angelo, und einige Bediente.
    ## 4                                                            APPIANI
    ## 5                                           Balthasar, Romeos Diener
    ## 6                                                           BATTISTA
    ## 7                        Benvolio, Montagues Neffe und Romeos Freund
    ## 8                                                       CAMILLO ROTA
    ## 9  Capulet, Häupter zweier Häuser, welche in Zwist mit einander sind
    ## 10                                                   CLAUDIA GALOTTI
    ## 11                               Claudia Galotti, Eltern der Emilia.
    ## 12                                                     Conti, Maler.
    ## 13                                                      DER BEDIENTE
    ## 14                                                  DER KAMMERDIENER
    ## 15                                                         DER PRINZ
    ## 16                                                   Drei Musikanten
    ## 17                                                  DRITTER MUSIKANT
    ## 18                                                   DRITTER WÄCHTER
    ## 19                                                     Ein Apotheker
    ## 20                                                        EIN BÜRGER
    ## 21                                                Ein Page des Paris
    ## 22                                                   Emilia Galotti.
    ## 23                                                    ERSTE BEDIENTE
    ## 24                                                   ERSTER BEDIENTE
    ## 25                                                   ERSTER MUSIKANT
    ## 26                                                    ERSTER WÄCHTER
    ## 27                                                     ERSTER WÄRTER
    ## 28                                         Escalus, Prinz von Verona
    ## 29                                                    Gräfin Capulet
    ## 30                                                   Gräfin Montague
    ## 31                                       Gregorio, Bediente Capulets
    ## 32                                           Julia, Capulets Tochter
    ## 33                                                           LORENZO
    ## 34                                                            MARCUS
    ## 35                                Marinelli, Kammerherr des Prinzen.
    ## 36                Mercutio, Verwandter des Prinzen und Romeos Freund
    ## 37                                                          Montague
    ## 38                                                   ODOARDO GALOTTI
    ## 39                                                          Odoardo,
    ## 40                                                            ORSINA
    ## 41                                                             Peter
    ## 42                                                             PIRRO
    ## 43                                             Romeo, Montagues Sohn
    ## 44                                                            Simson
    ## 45                                  Tybalt, Neffe der Gräfin Capulet
    ## 46                                                           WÄCHTER
    ## 47                                                          WÄRTERIN
    ## 48                                                         WÄRTRERIN
    ## 49                                                  ZWEITER BEDIENTE
    ## 50                                                   ZWEITER CAPULET
    ## 51                                                  ZWEITER MUSIKANT
    ## 52                                                   ZWEITER WÄCHTER
    ##    tokens types utterances utterance_length_mean utterance_length_sd
    ## 1      18    16          1              18.00000                  NA
    ## 2      80    51          6              13.33333           11.944315
    ## 3     678   315         28              24.21429           21.382508
    ## 4    1133   433         48              23.60417           25.821597
    ## 5     278   149         12              23.16667           20.497598
    ## 6     203   117         11              18.45455           33.380724
    ## 7    1393   645         62              22.46774           32.391416
    ## 8     106    62          6              17.66667           19.179851
    ## 9    2749   964         50              54.98000           54.265218
    ## 10     97    64          2              48.50000           53.033009
    ## 11   2040   655         71              28.73239           28.863203
    ## 12    764   325         24              31.83333           40.141778
    ## 13    247   138         10              24.70000           29.378942
    ## 14     42    34          6               7.00000            5.215362
    ## 15   5553  1307        157              35.36943           43.172327
    ## 16      2     2          1               2.00000                  NA
    ## 17     14    11          1              14.00000                  NA
    ## 18     31    28          1              31.00000                  NA
    ## 19     63    54          4              15.75000           10.626225
    ## 20     64    49          3              21.33333            1.527525
    ## 21    737   386         27              27.29630           28.366848
    ## 22   2363   661         64              36.92188           48.166808
    ## 23     16    15          1              16.00000                  NA
    ## 24     81    57          3              27.00000           16.643317
    ## 25     62    48          6              10.33333            3.444803
    ## 26    136    95          4              34.00000           41.319890
    ## 27     22    21          1              22.00000                  NA
    ## 28    654   384         16              40.87500           50.663432
    ## 29    954   445         42              22.71429           24.111818
    ## 30     56    46          3              18.66667            8.386497
    ## 31    200   138         14              14.28571            9.769880
    ## 32   5112  1554        116              44.06897           63.547548
    ## 33   3322  1236         56              59.32143           94.678232
    ## 34    115    83          4              28.75000           29.959695
    ## 35   5660  1350        221              25.61086           30.384695
    ## 36   2171   906         51              42.56863           56.856400
    ## 37    338   225          9              37.55556           31.816313
    ## 38    623   289          4             155.75000           99.974580
    ## 39   2775   800        104              26.68269           30.161141
    ## 40   2962   794         64              46.28125           52.298129
    ## 41    305   153         12              25.41667           21.546813
    ## 42    366   207         25              14.64000           10.719453
    ## 43   5585  1767        153              36.50327           53.485503
    ## 44    268   142         17              15.76471            8.598906
    ## 45    397   226         19              20.89474           14.286337
    ## 46     10    10          1              10.00000                  NA
    ## 47   2897   862         87              33.29885           50.483503
    ## 48      2     2          1               2.00000                  NA
    ## 49     49    40          2              24.50000            3.535534
    ## 50     30    17          2              15.00000            9.899495
    ## 51     71    59          4              17.75000            6.898067
    ## 52     13    13          1              13.00000                  NA
    ##    first_begin last_end length
    ## 1        90558    90661  28542
    ## 2         2918   116513  28542
    ## 3        28804    64922  25365
    ## 4        44486    56777  25365
    ## 5       131445   150970  28542
    ## 6        67514    86541  25365
    ## 7         3773    78614  28542
    ## 8        25599    26936  25365
    ## 9         4513   152261  28542
    ## 10       36324    74898  25365
    ## 11       27029   112598  25365
    ## 12        2667    12228  25365
    ## 13       14778    32212  28542
    ## 14        1160    24974  25365
    ## 15         437   136152  25365
    ## 16      129073   129091  28542
    ## 17      129987   130054  28542
    ## 18      146456   146607  28542
    ## 19      133385   134511  28542
    ## 20        4354    76978  28542
    ## 21       13032   151370  28542
    ## 22       36801   135024  25365
    ## 23      122459   122526  28542
    ## 24       29807    30506  28542
    ## 25      128228   130417  28542
    ## 26      145682   147234  28542
    ## 27      147300   147429  28542
    ## 28        4943   152542  28542
    ## 29        4574   147770  28542
    ## 30        4846    79134  28542
    ## 31        1162    30741  28542
    ## 32       18585   145622  28542
    ## 33       49534   150598  28542
    ## 34      134978   136061  28542
    ## 35       13166   134570  25365
    ## 36       24568    75151  28542
    ## 37        4780   152169  28542
    ## 38      101601   128918  25365
    ## 39       27410   135639  25365
    ## 40       88156   112254  25365
    ## 41       58061   130356  28542
    ## 42       27136    50463  25365
    ## 43        8817   142712  28542
    ## 44        1083     3768  28542
    ## 45        3888    96084  28542
    ## 46      145307   145363  28542
    ## 47       18411   128429  28542
    ## 48       58038    58056  28542
    ## 49       29935   122766  28542
    ## 50       31628    31959  28542
    ## 51      128435   130574  28542
    ## 52      146270   146349  28542

``` r
# Create a matrix
mat <- figurematrix(fstat)

# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

# Add figure names (if needed/wanted)
text(x=b,y=t(mat$cs+(mat$values/2)),labels=t(substr(mat$labels,0,20)))
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-2-1.png)
