# ----------------------------------------
# STEP 9: Module-wise Chromatin Integration
# ----------------------------------------

library(tidyverse)

# Load expression modules
modules <- read_tsv(
  "data/processed/K562_expression_modules.tsv",
  show_col_types = FALSE
) %>%
  mutate(gene_id = as.character(gene_id))

# Load promoter BED (contains gene_id)
promoters <- read_tsv(
  "data/processed/K562_promoters_2kb.bed",
  col_names = c("chr", "start", "end", "gene_id"),
  show_col_types = FALSE
) %>%
  mutate(gene_id = as.character(gene_id))

# Load chromatin signal table (same row order as promoters)
chromatin <- read_tsv(
  "data/processed/K562_promoter_chromatin.tsv",
  show_col_types = FALSE
)

# Combine promoter gene_id with chromatin signals (row-wise)
chromatin_annot <- tibble(
  gene_id = promoters$gene_id,
  H3K4me3 = chromatin[[4]],
  H3K27me3 = chromatin[[5]]
)

# Merge with expression modules
plot_data <- inner_join(modules, chromatin_annot, by = "gene_id")

# Create output directory
dir.create("results/figures", recursive = TRUE, showWarnings = FALSE)

# ---- H3K4me3 by module ----
p1 <- ggplot(plot_data, aes(x = module, y = H3K4me3, fill = module)) +
  geom_boxplot(outlier.size = 0.3) +
  theme_minimal() +
  labs(
    title = "H3K4me3 promoter signal across expression modules",
    x = "Expression module",
    y = "Mean H3K4me3 signal"
  ) +
  theme(legend.position = "none")

ggsave(
  "results/figures/H3K4me3_by_module.png",
  plot = p1,
  width = 7,
  height = 5
)

# ---- H3K27me3 by module ----
p2 <- ggplot(plot_data, aes(x = module, y = H3K27me3, fill = module)) +
  geom_boxplot(outlier.size = 0.3) +
  theme_minimal() +
  labs(
    title = "H3K27me3 promoter signal across expression modules",
    x = "Expression module",
    y = "Mean H3K27me3 signal"
  ) +
  theme(legend.position = "none")

ggsave(
  "results/figures/H3K27me3_by_module.png",
  plot = p2,
  width = 7,
  height = 5
)

message("Module-wise chromatin plots generated successfully.")

