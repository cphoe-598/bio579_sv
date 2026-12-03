# BIO 579 - Impressive report

**Author:** Colin Phoebe

**Date:** 2026-12-01

---

## Overview and questions

*Subject to change*

This will be a mostly exploratory analysis of genomic structural variation across human populations. Structural variants (SVs) are a major source of genomic diversity, despite being more much more rare than point mutations. I will utilize the SV map (VCF) produced by Phase 3 of the 1000 Genomes Project. This dataset spans 2504 individuals representing 26 global populations (nationalities), further grouped into "super-populations".

I plan to address the following questions (subject to change). I wrote in what visuals I anticipate making for each one.

-   What are the allele frequencies for different SV classes for different nationalities?
    -   Grouped/stacked bar charts
-   What is the relationship between SV size and frequency?
    -   Scatter plots with regression lines
-   What are the size distributions between SV classes? For example between insertions and deletions.
    -   Histograms
-   Where do SVs tend to occur on different chromosomes?
    -   Dot plots (?)
-   Are there significant differences in the frequency of Alu elements (or some other SV type) across nationalities?
    -   Bar chart accompanied by ANOVA results table
-   OLD: How does allele frequency for different SV classes differ?
    -   Histograms

#### References

-   Collins RL, Talkowski ME. Diversity and consequences of structural variation in the human genome. Nat Rev Genet 2025;26(7):443–62. https://doi.org/10.1038/s41576-024-00808-9.
-   Fairley S, Lowy-Gallego E, Perry E et al. The International Genome Sample Resource (IGSR) collection of open human genomic variation resources. Nucleic Acids Research 2020;48(D1):D941–7. https://doi.org/10.1093/nar/gkz836.
-   Stuart KC, Oomen RA, Tigano A et al. A Beginner’s Guide to Structural Variants in Eco‐Evolutionary Population Genomics. Molecular Ecology 2026;35(2):e70216. https://doi.org/10.1111/mec.70216.

---

## Project directory

```
.
├── README.md
│
│   # this dir is currently not visible.
├── data/
│   ├── ALL.wgs.mergedSV.v8.20130502.svs.genotypes.vcf     # uncompressed, the compressed, 1000 Genomes VCF
│   ├── ALL.wgs.mergedSV.v8.20130502.svs.genotypes.vcf.gz
│   ├── data_urls.txt                                      # URLs for downloading 1000 Genomes data
│   ├── variants.tsv                                       # tabular version of VCF data
│   └── variants_meta.tsv                                  # metadata
│
└── scripts/
    ├── fetch_data.slurm  # download 1000 Genomes data
    ├── test.R            # current test script for trimming the VCF data
    └── test.slurm        # runs test.R as a batch job
```
