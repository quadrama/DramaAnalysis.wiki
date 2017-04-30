-   [Learning correlations with genres](#learning-correlations-with-genres)
-   [Applying correlations to new texts](#applying-correlations-to-new-texts)

![0.4.1](https://img.shields.io/badge/v-0.4.1-blue.svg)

![0.4.2](https://img.shields.io/badge/v-0.4.2-blue.svg)

Learning correlations with genres
---------------------------------

``` r
ids.t <- load.set(c("tragoedie,trauerspiel"))
ids.c <- load.set(c("komoedie,lustspiel"))

# remove ids present in both sets
isect <- intersect(ids.t$id, ids.c$id)
ids.t <- ids.t[! ids.t$id %in% isect,1]
ids.c <- ids.c[! ids.c$id %in% isect,1]

# load texts of tragedies
t.text <- load.text(levels(ids.t), tokens = TRUE)
# load texts of comedies
c.text <- load.text(levels(ids.c), tokens = TRUE)
# make a joint table
all.text <- rbind(t.text, c.text)
```

Analysing word correlations with genres requires to have loaded all the relevant texts. Please see [this page](Loading-Texts) on how to do that. We will assume here that we have two separate data.frames, one containing the texts of tragedies, and one containing the texts of comedies.

First, we'll count word frequencies.

``` r
all.freq <- frequencytable(all.text, 
                           names=TRUE, 
                           # only use nouns, full verbs and adjectives
                           accepted.pos=c(postags$de$n, postags$de$vv, postags$de$adj)
                          )
all.freq <- t(scale(t(all.freq)))

# create a factor that contains the target assignments
outcomes <- factor(c(
  rep("T", length(ids.t)),
  rep("C", length(ids.c))
))

p <- corr.analysis(all.freq, outcomes)

wf_comedy <- head(p, 50)$word
wf_comedy
```

    ##  [1] "Frauenzimmer"    "Einfall"         "Jungfer"        
    ##  [4] "vortrefflich"    "anfangen"        "gewissen"       
    ##  [7] "machen"          "wirkliche"       "kriegen"        
    ## [10] "deutsch"         "bekommen"        "Ehemann"        
    ## [13] "Verse"           "umgehen"         "einbilden"      
    ## [16] "hübsch"          "neugierig"       "vernünftiger"   
    ## [19] "Heiraten"        "gewisses"        "liebenswürdiger"
    ## [22] "einsehen"        "andere"          "nehme"          
    ## [25] "jährlich"        "wahrhaftig"      "Bedienten"      
    ## [28] "Teller"          "Pfeife"          "ärgerlich"      
    ## [31] "sagen"           "Meinetwegen"     "eingenommen"    
    ## [34] "Redensarten"     "lieber"          "vorgekommen"    
    ## [37] "Ausdrücke"       "verlegen"        "Prügel"         
    ## [40] "Mannspersonen"   "verwünschte"     "verspottet"     
    ## [43] "Stande"          "gesagt"          "Amte"           
    ## [46] "Kaffee"          "lächerlich"      "Woche"          
    ## [49] "versichere"      "Umstände"

``` r
wf_tragedy <- tail(p, 50)$word
wf_tragedy
```

    ##  [1] "Land"     "Bild"     "Zeichen"  "letzte"   "Arm"      "mächtig" 
    ##  [7] "Seele"    "Lippen"   "Ohr"      "nah"      "Fluch"    "Schmach" 
    ## [13] "Feind"    "Schlaf"   "Auge"     "Blick"    "Nacht"    "tief"    
    ## [19] "Schwert"  "deiner"   "führt"    "Meer"     "gab"      "Frieden" 
    ## [25] "Leib"     "Schatten" "Abgrund"  "Heil"     "Licht"    "lebt"    
    ## [31] "Opfer"    "Leben"    "Grab"     "sterben"  "bricht"   "Sturm"   
    ## [37] "sah"      "Kraft"    "Erde"     "Aug"      "Sonne"    "Mord"    
    ## [43] "Macht"    "ward"     "Weg"      "Mörder"   "Haupt"    "Blut"    
    ## [49] "Brust"    "Tod"

Applying correlations to new texts
----------------------------------

``` r
ids.kleist <- c("tg:r0n2.0", "tg:r0px.0", "tg:r0sb.0")

kleist.text <- load.text(ids.kleist, tokens=TRUE)
kleist.tendency <- cbind(
  dictionary.statistics.single(kleist.text, wf_comedy,
    bylist=list(kleist.text$drama), normalize.by.field = FALSE),
  -dictionary.statistics.single(kleist.text, wf_tragedy,
    bylist=list(kleist.text$drama), normalize.by.field = FALSE)[,2]
)

colnames(kleist.tendency) <- c("drama", "Comedy", "Tragedy")
kleist.tendency
```

    ##    drama Comedy Tragedy
    ## 1 r0n2.0     21     -59
    ## 2 r0px.0     68     -66
    ## 3 r0sb.0     41     -20

Plotting this is straightforward

``` r
# we need some room left of the plot
par(mar=c(10,5,3,3))

# plot the comedy direction
barplot(kleist.tendency[,2],
  horiz=T, # make a horizontal plot
  xlim=c(-600,600),  # leave room on the axis for the other direction
  names.arg=kleist.tendency$drama, # y axis names
  las=1,    # horizontal y axis
  col = qd.colors, # colors
  border=NA # no border around bars
)
barplot(kleist.tendency[,3], 
        horiz=T, 
        add=T, 
        col=qd.colors, 
        border=NA)
text(c(50,-50),c(-1),labels=c("Komödie","Tragödie"),xpd=T)
```

![](Genre-Correlation-Analysis_files/figure-markdown_github/unnamed-chunk-4-1.png)
