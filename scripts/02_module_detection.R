library(tidyverse)

# Load processed expression data
expr <- read_tsv("data/processed/K562_expression_processed.tsv")

# Prepare matrix for clustering
expr_matrix <- expr %>%
  select(gene_id, logTPM)

# Scale expression values (convert to numeric vector)
expr_matrix <- expr_matrix %>%
  mutate(scaled_logTPM = as.numeric(scale(logTPM)))

# Set number of modules
set.seed(123)
k <- 5

# K-means clustering on scaled values
km <- kmeans(expr_matrix$scaled_logTPM, centers = k)

# Add module assignments
expr_modules <- expr_matrix %>%
  mutate(module = paste0("Module_", km$cluster))

# Save module assignments
write_tsv(
  expr_modules,
  "data/processed/K562_expression_modules.tsv"
)
