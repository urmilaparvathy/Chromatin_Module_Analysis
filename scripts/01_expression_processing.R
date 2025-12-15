library(tidyverse)

# Load RNA-seq gene quantification data
expr <- read_tsv("data/raw/rnaseq/K562_RNAseq_gene_expression.tsv")

# Inspect structure
glimpse(expr)

# Select relevant columns (ENCODE format)
expr_clean <- expr %>%
  select(gene_id, TPM)

# Remove lowly expressed genes
expr_filtered <- expr_clean %>%
  filter(TPM > 1)

# Log-transform expression
expr_processed <- expr_filtered %>%
  mutate(logTPM = log2(TPM + 1))

# Save processed expression data
write_tsv(
  expr_processed,
  "data/processed/K562_expression_processed.tsv"
)
