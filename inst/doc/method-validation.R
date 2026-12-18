## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>", fig.width = 7, fig.height = 4)

## -----------------------------------------------------------------------------
library(LeafInjuryR)
width <- 120; height <- 90
x <- matrix(seq_len(width), width, height)
y <- matrix(seq_len(height), width, height, byrow = TRUE)
cx <- width / 2; cy <- height / 2
leaf_mask <- ((x - cx) / (width * 0.35))^2 + ((y - cy) / (height * 0.35))^2 <= 1
necrotic <- leaf_mask & ((x - cx * 0.8)^2 + (y - cy)^2 <= 8^2)
chlorotic <- leaf_mask & !necrotic & x > cx * 1.25 & x <= cx * 1.4
injury_mask <- necrotic | chlorotic

colors <- list(background = c(0.94, 0.94, 0.93), healthy = c(0.30, 0.60, 0.12),
               necrotic = c(0.42, 0.25, 0.10), chlorotic = c(0.85, 0.72, 0.20))
arr <- array(0, c(width, height, 3))
for (ch in 1:3) {
  layer <- matrix(colors$background[ch], width, height)
  layer[leaf_mask] <- colors$healthy[ch]
  layer[chlorotic] <- colors$chlorotic[ch]
  layer[necrotic] <- colors$necrotic[ch]
  arr[, , ch] <- layer
}
set.seed(1)  # vignette code runs in its own R process
arr <- pmin(pmax(arr + rnorm(length(arr), 0, 0.01), 0), 1)
img <- EBImage::Image(arr, colormode = EBImage::Color)

res <- analyze_leaf(img)
v <- validate_leaf(res, reference_leaf_mask = leaf_mask,
                   reference_injury_mask = injury_mask)
v
plot(v)

