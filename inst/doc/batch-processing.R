## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>")

## -----------------------------------------------------------------------------
library(LeafInjuryR)
imgs <- system.file("extdata", c("leaf_example_01.jpg", "leaf_example_02.jpg"),
                    package = "LeafInjuryR")
out <- file.path(tempdir(), "leaf_batch")
b <- analyze_leaf_batch(imgs, output_dir = out, crop = "auto", progress = FALSE)
b
b$summary
list.files(out, recursive = TRUE)

## -----------------------------------------------------------------------------
bad <- tempfile(fileext = ".jpg"); writeLines("not an image", bad)
b2 <- analyze_leaf_batch(c(imgs[1], bad), progress = FALSE)
b2$results[, c("file", "status", "error_message")]

