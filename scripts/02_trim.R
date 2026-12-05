#!/usr/bin/env Rscript

pacman::p_load(vcfR, data.table)

# ----------------------------------------------------------------------------
# READ CSV, GET LONG FORMAT

vcf <- read.vcfR("../data/ALL.wgs.mergedSV.v8.20130502.svs.genotypes.vcf")
vcf <- vcfR2tidy(vcf,
                 single_frame = TRUE,
                 info_types   = TRUE,
                 format_types = TRUE)
setDT(vcf$dat)


# ----------------------------------------------------------------------------
# TRIM

# JUST FOR NOW, LIMIT NUMBER OF ROWS, AND LEAVE ALL COLS
# vcf$dat <- vcf$dat[SVTYPE %chin% c("INS", "DEL"), ]

# get altered genotypes and select cols
vcf$dat <- vcf$dat[grepl("1", gt_GT),
				   .(CHROM, ID,
					 POS, END, LEN = END - POS, SVLEN,
					 REF, ALT,
					 QUAL, IMPRECISE,
					 SVTYPE, MEINFO,
					 AF, EAS_AF, EUR_AF, AFR_AF, AMR_AF, SAS_AF,
					 AC, AN,
					 Indiv, gt_GT)]

# CHROM, POS, ID, REF, ALT, QUAL, SVTYPE, MSTART, MEND,
# MEINFO, SVLEN, CIEND, CIPOS, AF, EAS_AF, EUR_AF, AFR_AF,
# AMR_AF, SAS_AF, AC, AN, Indiv, gt_GT, gt_GT_alleles

# ----------------------------------------------------------------------------
# WRITE DATA

fwrite(vcf$dat,  "../data/variants.tsv",      sep = "\t")
fwrite(vcf$meta, "../data/variants_meta.tsv", sep = "\t")

