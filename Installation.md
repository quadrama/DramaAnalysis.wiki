Version-specific installation instructions can be found on the [releases-page](https://github.com/quadrama/DramaAnalysis/releases/).

The most tricky thing (at least on Windows) is the installation and configuration of rJava. When testing [this answer](http://stackoverflow.com/questions/7019912/using-the-rjava-package-on-win7-64-bit-with-r/7604469#7604469) proved to be helpful.

Verification
------------

Once you think you have installed the package, you can run

``` r
library(DramaAnalysis)
```

    ## Loading required package: rJava

    ## Loading required package: methods

``` r
setup()

## Apr 28, 2017 10:41:45 AM de.unistuttgart.ims.drama.data.DataLoader loadConfig
## INFO: No config file found, using default values. /Users/reiterns/Documents/QuaDramA/DramaAnalysis.wiki/settings.properties
```

When you see the above output, rJava and DramaAnalysis are working fine. The **path** you're seeing on the last line should be different (unless you're on a Mac and your user name is `reiterns`).

You can now start [loading texts](Loading-Texts).
