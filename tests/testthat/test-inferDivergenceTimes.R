test_that("inferDivergenceTimes() accepts the output of getTimeline()", {
  skip("Known bug: getMRCA() needs a 'divergenceTime' column, but getTimeline() calls it 'divtime'.")
  tree <- Halo_Tree
  tree$NCBI_id <- ifelse(tree$isTip, 1000 + tree$node, NA)
  # Timelines with the columns of getTimeline(), for ancestors of known ages.
  age <- c("7" = 500, "8" = 100, "9" = 400, "10" = 300, "11" = 200)
  timelines <- lapply(setNames(1:6, 1001:1006), \(tip) {
    ancestors <- as.character(tidytree::ancestor(tree, tip)$node)
    data.frame(NCBIid = -1, name = ancestors, rank = "unknown", divtime = age[ancestors],
               divtimeCI_low = NA, divtimeCI_high = NA)
  })
  result <- ScrambledTreeBuilder:::inferDivergenceTimes(tree, timelines = timelines)$tree
  expect_equal(result$divergenceTime[7:11], unname(age))
})
