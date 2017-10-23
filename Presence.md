![1.1.0](https://img.shields.io/badge/v-1.1.0-blue.svg)

This guide is also available as a vignette in the R console: `vignette(Figure-Statistics)`.

---

-   [Loading texts](#loading-texts)
-   [Calculating presences](#calculating-presences)
-   [Plotting](#plotting)

Loading texts
-------------

``` r
data("rksp.0")
data("vndf.0")
texts <- rbind(rksp.0$mtext, vndf.0$mtext)
```

Calculating presences
---------------------

``` r
pres <- list()
pres[[1]] <- presence(texts[drama=="rksp.0",])
```

    ## Warning in mapply(function(x, y) {: Länge des längeren Objektes
    ##  ist kein Vielfaches der Länge des kürzeren Objektes

``` r
#pres[[2]] <- presence(texts[drama=="vndf.0",])
```

Plotting
--------

``` r
par(xpd=TRUE)
for (p in pres) {
  plot(p$active/p$scenes, p$passive/p$scenes, frame.plot = FALSE, xlim=c(0,1), ylim=c(0,1), xlab="Active", ylab="Passive")
  text(p$active/p$scenes, p$passive/p$scenes, labels=substr(p$figure,0,20), pos=3)
  
}
```

![](Presence_files/figure-markdown_github/unnamed-chunk-3-1.png)
