# Enrichment Analysis (GO BP) with clusterProfiler

This folder contains an R script for running Gene Ontology (GO) Biological Process (BP) enrichment analysis on a list of significant human gene symbols and visualizing results.

## File

- `Code_Enrichplot_TOG.R`: Performs ID conversion (SYMBOL -> ENTREZID), runs GO enrichment, and generates enrichment plots.

## What the script does

1. Loads required Bioconductor packages:
   - clusterProfiler
   - org.Hs.eg.db
   - enrichplot
2. Defines an example vector of significant genes (`sig_genes`).
3. Converts gene symbols to Entrez IDs using `bitr()`.
4. Runs GO enrichment with `enrichGO()` using:
   - Ontology: BP
   - Multiple testing correction: BH
   - p-value cutoff: 0.05
   - q-value cutoff: 0.2
5. Prints the top rows of enrichment results.
6. Draws three visualizations:
   - `barplot(ego, showCategory = 10)`
   - `dotplot(ego, showCategory = 10)`
   - `cnetplot(ego, showCategory = 5)`

## Requirements

- R (recommended recent version, e.g., >= 4.2)
- Internet connection for first-time package installation

## Install dependencies

In R:

```r
install.packages("BiocManager")
BiocManager::install(c("clusterProfiler", "org.Hs.eg.db", "enrichplot"))
```

## Run the script

From R console or RStudio:

```r
source("Code_Enrichplot_TOG.R")
```

Or from terminal:

```bash
Rscript Code_Enrichplot_TOG.R
```

## Customize for your data

- Replace the example `sig_genes` vector with your own significant genes (HGNC gene symbols).
- (Optional) Define a proper background/universe gene list and pass it to `enrichGO()` via `universe = ...` for more rigorous enrichment.
- Tune `showCategory`, `pvalueCutoff`, and `qvalueCutoff` to fit your analysis needs.

## Notes

- This script is configured for human genes using `org.Hs.eg.db`.
- If symbols fail to map, check gene naming consistency and species annotation package.
- The script currently opens plots in the active graphics device; add `pdf()`/`png()` calls if you want saved figure files.
# EnrichmentAnalysis
