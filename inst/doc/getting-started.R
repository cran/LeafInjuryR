## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>", fig.width = 7, fig.height = 5.5)

## ----eval = FALSE-------------------------------------------------------------
#  install.packages("BiocManager")
#  BiocManager::install("wilhanvalasco/LeafInjuryR")   # installs EBImage too
#  install.packages(c("shiny", "bslib", "DT"))          # graphical interface

## -----------------------------------------------------------------------------
library(LeafInjuryR)
f <- system.file("extdata", "leaf_example_02.jpg", package = "LeafInjuryR")
res <- analyze_leaf(f, crop = "auto", multiclass = TRUE)
res
plot(res)

## -----------------------------------------------------------------------------
validate_leaf(res)

## ----eval = FALSE-------------------------------------------------------------
#  run_leafinjury_app()

