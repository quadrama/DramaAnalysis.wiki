*This page describes how to create some descriptive statistics about figures in dramatic texts.*

## Who's talking how much
```R
# Calculate figure statistics (e.g., number of tokens, types, etc.)
fstat <- figure.statistics(text, names=TRUE, normalize=FALSE)

# Create a matrix
fstat.matrix <- figure.matrix(fstat)

# Plot a stacked bar plot
b <- barplot(mat$values,col=qd.colors)

# Add figure names (if needed/wanted)
text(x=b,y=t(mat$cs+(mat$values/2)),labels=t(substr(mat$labels,0,20)))
```
