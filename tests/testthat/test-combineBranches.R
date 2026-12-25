# Two pretend Branches: the pairs within each genus of Halo_DF.  Unlike in real
# Branches, their node IDs come from the same tree.
halo_branches <- function() {
  list(Halobacterium = Halo_DF[Halo_DF$focalClade %in% "Halobacterium", ],
       Haloferax     = Halo_DF[Halo_DF$focalClade %in% "Haloferax", ])
}

test_that("combineBranches() concatenates tables and records their Branch", {
  b  <- halo_branches()
  df <- combineBranches(b)
  expect_equal(nrow(df), 8)
  expect_equal(df$Branch, rep(c("Halobacterium", "Haloferax"), c(6, 2)))
  expect_equal(rownames(df), c(rownames(b$Halobacterium), rownames(b$Haloferax)))
  expect_equal(names(df), c(names(Halo_DF), "Branch"))
  expect_equal(df[df$Branch == "Haloferax", "percent_aligned"], b$Haloferax$percent_aligned)
})

test_that("combineBranches() matches columns by name and fills missing ones", {
  b <- halo_branches()
  b$Haloferax <- rev(b$Haloferax)
  b$Haloferax$aligned_score_Total <- NULL
  b$Haloferax$new_statistic       <- 1:2
  df <- combineBranches(b)
  expect_equal(df$percent_aligned,     Halo_DF[rownames(df), "percent_aligned"])
  expect_equal(df$aligned_score_Total, c(b$Halobacterium$aligned_score_Total, NA, NA))
  expect_equal(df$new_statistic,       c(rep(NA, 6), 1:2))
})

test_that("combineBranches() keeps the nodes of different trees apart", {
  b <- halo_branches()
  b$Halobacterium$MRCA <- 8 # The node ID of Haloferax.
  b$Halobacterium$MRCA[1] <- 0
  df <- combineBranches(b)
  expect_equal(df$MRCA, c("0", rep("Halobacterium 8", 5), rep("Haloferax 8", 2)))
  tb <- ScrambledTreeBuilder:::MRCAs(df)
  tb <- tb[tb$type == "MRCA", ]
  expect_equal(tb$MRCA, c("Halobacterium 8", "Haloferax 8"))
  expect_equal(tb$n, c(5L, 2L))
  expect_equal(tb$x, c(mean(b$Halobacterium$percent_difference_local[-1]),
                       mean(b$Haloferax$percent_difference_local)))
})

test_that("combineBranches() works on tables without MRCAs", {
  b <- lapply(halo_branches(), \(df) df[, c("species1", "species2", "percent_aligned")])
  expect_named(combineBranches(b), c("species1", "species2", "percent_aligned", "Branch"))
})

test_that("combineBranches() stops when a pair is in several Branches", {
  b <- halo_branches()
  b$All <- Halo_DF
  expect_error(combineBranches(b), "8 pairs are in several Branches.* in Halobacterium and All")
})

test_that("combineBranches() needs one unique name per table", {
  b <- halo_branches()
  expect_error(combineBranches(unname(b)), "unique name")
  expect_error(combineBranches(setNames(b, c("A", "A"))), "unique name")
  expect_error(combineBranches(setNames(b, c("A", ""))), "unique name")
})

test_that("averageResults() keeps the Branch column", {
  a <- averageResults(combineBranches(halo_branches()))
  expect_equal(nrow(a), 4)
  expect_equal(a$Branch, a$focalClade)
})

test_that("MRCA_2D_plot() colors combined tables by Branch", {
  b <- lapply(halo_branches(), \(df) df[, ! names(df) %in% c("focalClade", "focalColor")])
  p <- MRCA_2D_plot(combineBranches(b))
  expect_setequal(p$data$clade, c("Halobacterium", "Haloferax"))
  expect_length(unique(ggplot2::layer_data(p)$colour), 2)
})

test_that("MRCA_2D_plot() accepts Branches and focal clades of the same name", {
  p <- MRCA_2D_plot(combineBranches(halo_branches()))
  expect_equal(ggplot2::layer_data(p)$colour,
               ifelse(p$data$clade == "Haloferax", "green3", "blue"))
})
