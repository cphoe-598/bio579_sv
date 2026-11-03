#!/usr/bin/env Rscript

pacman::p_load(vcfR, data.table)


# read VCF
vcf <- read.vcfR("./data/ALL.wgs.mergedSV.v8.20130502.svs.genotypes.vcf")

# convert to long format
vcf_tidy <- vcfR2tidy(vcf,
                      single_frame = TRUE,
                      info_types   = TRUE,
                      format_types = TRUE)
rm(vcf); gc()

# set to data.table then select cols
setDT(vcf_tidy$dat)
vcf_tidy$dat <- vcf_tidy$dat[, .(CHROM, POS, ID, REF, ALT, QUAL, SVTYPE, MSTART, MEND, MEINFO, SVLEN, CIEND, CIPOS, AF, EAS_AF, EUR_AF, AFR_AF, AMR_AF, SAS_AF, AC, AN, Indiv, gt_GT, gt_GT_alleles)]

# write data
fwrite(vcf_tidy$dat, "./data/variants.tsv", sep = "\t")
# fwrite(vcf_tidy$meta, "./data/variants_meta.tsv", sep = "\t")

