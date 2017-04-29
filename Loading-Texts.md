![0.4.0](https://img.shields.io/badge/v-0.4.0-blue.svg) ![0.4.1](https://img.shields.io/badge/v-0.4.1-blue.svg) ![0.4.2](https://img.shields.io/badge/v-0.4.2-blue.svg)

Default Loading
---------------

The package offers multiple ways of loading parts of an annotated text into R. Most functions, however, expect text that has been loaded using the function `load.text()`. Texts can be loaded directly from XMI files, if the directory in which the files are stored is known. This has to be configured. In this guide, we assume the texts to be in a directory called `DATADIR`. The directory is expected to have a sub directory called `xmi`, with further sub directories for different data sources (e.g., `tg` for files coming from the TextGrid repository).

``` r
library(DramaAnalysis)
setup(datadir=DATADIR)
rksp.0.text <- load.text("tg:rksp.0", tokens=TRUE)
colnames(rksp.0.text)
```

    ## [1] "length"                 "drama"                 
    ## [3] "begin"                  "end"                   
    ## [5] "Speaker.figure_surface" "Speaker.figure_id"     
    ## [7] "Token.surface"          "Token.pos"             
    ## [9] "Token.lemma"

The resulting data.frame contains nine columns, with each word on a separate row. Column names are displayed above: Columns 1 and 2 are about the entire dramatic text (length in tokens and id), columns 3-6 are about utterances: begin and end character position of the utterance, and the speaker name and numeric id. The remaining 3 columns contain the surface, part of speech and lemma of each token.

``` r
summary(rksp.0.text)
```

    ##      length         drama           begin             end        
    ##  Min.   :25365   rksp.0:25365   Min.   :   437   Min.   :  1155  
    ##  1st Qu.:25365                  1st Qu.: 34607   1st Qu.: 34922  
    ##  Median :25365                  Median : 68388   Median : 68911  
    ##  Mean   :25365                  Mean   : 68445   Mean   : 68821  
    ##  3rd Qu.:25365                  3rd Qu.:102639   3rd Qu.:102675  
    ##  Max.   :25365                  Max.   :135644   Max.   :136152  
    ##                                                                  
    ##                          Speaker.figure_surface Speaker.figure_id
    ##  Marinelli, Kammerherr des Prinzen. :5660       Min.   : 0.000   
    ##  DER PRINZ                          :5553       1st Qu.: 2.000   
    ##  ORSINA                             :2962       Median : 4.000   
    ##  Odoardo,                           :2775       Mean   : 6.838   
    ##  Emilia Galotti.                    :2363       3rd Qu.:11.000   
    ##  Claudia Galotti, Eltern der Emilia.:2040       Max.   :18.000   
    ##  (Other)                            :4012                        
    ##  Token.surface     Token.pos      Token.lemma   
    ##  ,      : 1698   $.     : 2930   --     : 4797  
    ##  –      : 1229   NN     : 2814   der    : 1289  
    ##  .      : 1171   PPER   : 2583   –      : 1229  
    ##  ?      :  724   ADV    : 1960   sie    :  713  
    ##  !      :  680   $,     : 1698   sein   :  680  
    ##  Sie    :  498   ART    : 1433   ich    :  630  
    ##  (Other):19365   (Other):11947   (Other):16027
