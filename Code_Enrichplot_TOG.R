# Install if needed
# install.packages("BiocManager")
#BiocManager::install(c("clusterProfiler", "org.Hs.eg.db", "enrichplot"))

library(clusterProfiler)
library(org.Hs.eg.db)
library(enrichplot)

# Example input: vector of significant gene symbols
sig_genes <- c("TP53", "MYC", "EGFR", "STAT3", "BCL2", "CDK1", "CCNB1", "MKI67")

# Convert SYMBOL to ENTREZID
gene_df <- bitr(sig_genes,
                fromType = "SYMBOL",
                toType = "ENTREZID",
                OrgDb = org.Hs.eg.db)

# Optional universe/background: all tested genes
# universe_genes <- bitr(all_tested_genes, fromType="SYMBOL", toType="ENTREZID", OrgDb=org.Hs.eg.db)

ego <- enrichGO(
  gene          = gene_df$ENTREZID,
  OrgDb         = org.Hs.eg.db,
  keyType       = "ENTREZID",
  ont           = "BP",
  pAdjustMethod = "BH",
  pvalueCutoff  = 0.05,
  qvalueCutoff  = 0.2,
  readable      = TRUE
  # universe    = universe_gene_df$ENTREZID
)

head(as.data.frame(ego))
barplot(ego, showCategory = 10)
dotplot(ego, showCategory = 10)
cnetplot(ego, showCategory = 5)

