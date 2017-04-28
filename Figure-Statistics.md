Figure Statistics
=================

``` r
# Calculate figure statistics (e.g., number of tokens, types, etc.)
fstat <- figure.statistics(text, names=TRUE, normalize=FALSE)

# Create a matrix
mat <- figurematrix(fstat)

# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

# Add figure names (if needed/wanted)
text(x=b,y=t(mat$cs+(mat$values/2)),labels=t(substr(mat$labels,0,20)))
```

![](Figure-Statistics_files/figure-markdown_github/unnamed-chunk-1-1.png)
