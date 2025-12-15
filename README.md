# Chromatin-State–Driven Gene Module Analysis

## Overview
This project presents an integrative computational analysis of RNA-seq gene expression and ChIP-seq histone modification data to investigate how chromatin states influence coordinated gene expression programs. Using public ENCODE datasets from human K562 cells, genes were grouped into expression-based modules and linked to promoter-associated chromatin signatures.

The project demonstrates practical skills in transcriptomics, epigenomics, genomic coordinate handling, and data integration using reproducible computational workflows.

---

## Biological Motivation
Gene expression is tightly regulated by chromatin structure and histone modifications. Active and repressive chromatin states at gene promoters play a central role in determining transcriptional output. Rather than analyzing genes individually, this study adopts a systems-level approach to identify gene modules with coordinated expression and examine whether these modules exhibit distinct chromatin landscapes.

---

## Data Sources
- **RNA-seq (polyA+)**: ENCODE gene-level quantification (K562, GRCh38)
- **ChIP-seq (BigWig)**:  
  - H3K4me3 (active promoter mark)  
  - H3K27me3 (Polycomb-mediated repression)
- **Gene annotation**: GENCODE v44 (GRCh38)

All datasets are publicly available and processed using standardized ENCODE pipelines.

---

## Analysis Workflow
1. RNA-seq expression filtering and log normalization  
2. Expression-based gene module detection using clustering  
3. Promoter annotation (TSS ± 2 kb) from GENCODE  
4. Extraction of promoter-level histone signals using DeepTools  
5. Integration of chromatin signals with expression modules  
6. Visualization of module-wise chromatin enrichment patterns  

---

## Key Results
- Genes clustered into distinct expression modules
- Highly expressed modules show enrichment for **H3K4me3**
- Low-expression modules show increased **H3K27me3**
- Results are consistent with known active and repressive chromatin states

---
## Key Figures

### Module-wise promoter chromatin states
**H3K4me3 (active promoter mark)**  
![H3K4me3 by module](results/figures/H3K4me3_by_module.png)

**H3K27me3 (repressive Polycomb mark)**  
![H3K27me3 by module](results/figures/H3K27me3_by_module.png)

---
## Tools & Technologies
- Linux (WSL / Ubuntu)
- Python (pandas)
- R (tidyverse, ggplot2)
- DeepTools
- BEDTools
- Git & GitHub

---

## Methods Snapshot
- RNA-seq gene-level expression processed and log-normalized in R
- Expression modules detected using unsupervised clustering
- Promoters defined as TSS ± 2 kb (GENCODE v19, hg19)
- ChIP-seq signals (H3K4me3, H3K27me3) summarized per promoter using DeepTools
- Chromatin signals integrated with expression modules and visualized using ggplot2

---
## Project Structure

Chromatin_Module_Analysis/
├── data/
│ ├── raw/
│ └── processed/
├── scripts/
├── results/
│ └── figures/
├── env/
└── README.md

---

## Reproducibility
All analyses were performed using a dedicated conda environment. Scripts are modular and can be re-run sequentially to reproduce results.

---

## Future Directions
- Extend analysis to additional histone marks (H3K27ac, H3K9me3)
- Incorporate enhancer-level chromatin features
- Apply the workflow to other cell types or developmental contexts
- Integrate chromatin accessibility (ATAC-seq)

---

## Author
Urmila Parvathy
