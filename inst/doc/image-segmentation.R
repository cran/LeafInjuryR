## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>", fig.width = 7, fig.height = 4)

## -----------------------------------------------------------------------------
library(LeafInjuryR)
f <- system.file("extdata", "leaf_example_02.jpg", package = "LeafInjuryR")

## -----------------------------------------------------------------------------
img <- crop_leaf(f, mode = "auto")
attr(img, "crop_info")$bbox
img_m <- crop_leaf(f, mode = "manual", x = c(200, 900), y = c(60, 650))
dim(img_m)

## -----------------------------------------------------------------------------
seg <- segment_leaf(img, multiclass = TRUE)
seg
plot(seg)
seg$details$segmentation$strategy

## -----------------------------------------------------------------------------
fix <- data.frame(action = c("healthy", "remove_leaf"),
                  shape = c("rect", "circle"),
                  xmin = c(40, NA), xmax = c(140, NA), ymin = c(220, NA), ymax = c(300, NA),
                  x = c(NA, 20), y = c(NA, 20), radius = c(NA, 12))
seg2 <- segment_leaf(img, mode = "manual", corrections = fix, segmentation = seg)
c(before = seg$metrics$injured_percent, after = seg2$metrics$injured_percent)
seg2$corrections

