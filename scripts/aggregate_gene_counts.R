if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager", repos="https://cloud.r-project.org")
if (!requireNamespace("tximport", quietly = TRUE)) BiocManager::install("tximport", update=FALSE)
if (!requireNamespace("biomaRt", quietly = TRUE)) BiocManager::install("biomaRt", update=FALSE)

library(tximport)
library(biomaRt)

cat("--> Fetching Drosophila transcript-to-gene mapping...\n")
mart <- useMart("ensembl", dataset = "dmelanogaster_gene_ensembl")
tx2gene <- getBM(attributes = c("ensembl_transcript_id", "ensembl_gene_id"), mart = mart)

cat("--> Locating Kallisto abundance files...\n")
samples <- c("control_rep1", "control_rep2", "msl2_rep1", "msl2_rep2", "mof_rep1", "mof_rep2")
files <- file.path("kallisto", samples, "abundance.tsv")
names(files) <- samples

cat("--> Aggregating transcript-level counts to gene-level matrix...\n")
txi <- tximport(files, type = "kallisto", tx2gene = tx2gene, ignoreTxVersion = TRUE)

write.csv(txi$counts, "results/gene_counts_matrix.csv")
write.csv(txi$abundance, "results/gene_tpm_matrix.csv")

cat("SUCCESS: Gene count matrix saved to results/gene_counts_matrix.csv!\n")
