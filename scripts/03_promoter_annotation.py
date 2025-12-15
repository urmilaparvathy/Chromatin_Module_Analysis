# ----------------------------------------
# STEP 7: Promoter Annotation (TSS ± 2kb)
# ----------------------------------------

import pandas as pd

# Input files
gtf_file = "data/raw/annotation/gencode.v44.annotation.gtf"
expr_file = "data/processed/K562_expression_modules.tsv"

# Load expression genes
expr_genes = pd.read_csv(expr_file, sep="\t")
gene_ids = set(expr_genes["gene_id"])

promoters = []

with open(gtf_file) as gtf:
    for line in gtf:
        if line.startswith("#"):
            continue
        
        fields = line.strip().split("\t")
        if fields[2] != "gene":
            continue
        
        chrom = fields[0]
        start = int(fields[3])
        end = int(fields[4])
        strand = fields[6]
        attributes = fields[8]

        # Extract gene_id
        if "gene_id" not in attributes:
            continue
        
        gene_id = attributes.split('gene_id "')[1].split('"')[0]

        # Keep only genes present in expression data
        if gene_id not in gene_ids:
            continue

        # Determine TSS
        if strand == "+":
            tss = start
        else:
            tss = end

        promoter_start = max(0, tss - 2000)
        promoter_end = tss + 2000

        promoters.append([chrom, promoter_start, promoter_end, gene_id, strand])

# Create DataFrame
promoter_df = pd.DataFrame(
    promoters,
    columns=["chrom", "start", "end", "gene_id", "strand"]
)

# Save as BED
promoter_df.to_csv(
    "data/processed/K562_promoters_2kb.bed",
    sep="\t",
    header=False,
    index=False
)
