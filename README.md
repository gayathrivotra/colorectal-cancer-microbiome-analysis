# Colorectal Cancer-Associated Gut Microbiome Analysis

## Project overview

This project investigates microbial taxonomic profiles in publicly
available stool shotgun metagenomic sequencing data associated with
colorectal neoplasia.

The work combines read-level taxonomic classification across 25
sequencing runs with detailed metagenomic assembly, MAG recovery,
genome annotation and defence-system prediction for one selected
sample.

## Dataset

- Archive: European Nucleotide Archive (ENA)
- Project accession: PRJEB91658
- Sample type: Stool
- Sequencing: Paired-end shotgun metagenomic sequencing
- Read-level analysis: 25 assigned sequencing runs
- Detailed assembly sample: ERR15198444

The 25 runs were assigned for the group project. The detailed
assembly and MAG analysis was restricted to ERR15198444 following
the supervisor's direction.

Clinical group comparisons require verified sample phenotype
metadata. Taxonomic findings alone do not establish disease status
or causation.

## Bioinformatics workflow

### 1. Quality control
- FastQC
- MultiQC

### 2. Human-read removal
- Bowtie2
- Samtools

Reads unmapped to the GRCh38 human reference were retained for
downstream microbial analysis.

### 3. Read-level taxonomic classification
- Kraken2
- Applied to the 25 assigned samples
- R used for taxonomic summaries and visualisations

### 4. Metagenomic assembly
- MetaSPAdes
- Detailed assembly of ERR15198444

### 5. Contig-level taxonomic classification
- Bowtie2 and Samtools for read mapping to assembled contigs
- Kraken2 classification of assembled contigs
- Comparison of read-level and contig-level taxonomic profiles

### 6. MAG recovery
- MetaBAT2
- 11 candidate bins recovered from ERR15198444

### 7. MAG quality assessment
- CheckM2
- Completeness and contamination estimates
- Five candidate MAGs selected for further investigation:
  bin.2, bin.4, bin.6, bin.8 and bin.9

### 8. Genome annotation
- Bakta 1.12.2
- Light database, version 6.0
- Five selected MAGs annotated

### 9. Defence-system analysis
- DefenseFinder 3.0.0
- DefenceFinder and CasFinder models 3.1.0
- Five selected MAGs analysed

### 10. Statistical summaries and visualisation
- R 4.5.2
- Taxonomic abundance summaries
- Microbial heatmap
- Shannon diversity plot
- Before-and-after assembly comparison
- Defence-system comparison

## Main results

### Kraken2 read-level analysis
Taxonomic classification was performed on 25 sequencing runs.

### Before-and-after assembly comparison
For ERR15198444:
- 138,928 assembled contigs were classified.
- 82,900 contigs were classified (59.67%).
- 56,028 contigs were unclassified (40.33%).

At species rank, the two Kraken2 reports contained:
- 621 taxa detected in both reports
- 826 taxa detected only in the read report
- 81 taxa detected only in the contig report

Read fragments and contigs are different input units. These percentages
and taxon counts describe classification results; they are not direct
measurements of changes in microbial abundance.

### MAG recovery and quality
MetaBAT2 recovered 11 candidate bins.

Five bins were selected for further investigation using a preliminary
screen of at least 50% completeness and less than 10% contamination.

The selected bins should be described as candidate MAGs. The
CheckM2 estimates do not by themselves establish that every bin
meets all criteria for a high-quality genome.

### Bakta annotation
Five selected MAGs were annotated.

### DefenseFinder
Predicted defence-system counts:
- bin.2: 13
- bin.4: 0
- bin.6: 9
- bin.8: 0
- bin.9: 3

These are computational predictions, not experimental evidence of
active defence against bacteriophages.

## Processing times

Bakta elapsed times for the five MAGs:
- bin.2: 89.43 seconds
- bin.4: 63.72 seconds
- bin.6: 72.10 seconds
- bin.8: 55.63 seconds
- bin.9: 52.19 seconds

The recorded elapsed times are available in
`results/processing_times.csv`.

Other stage timings are included where recorded. Missing timings
and estimates are identified as such.

## Limitations

- Detailed assembly and MAG analysis were performed on one sample.
- GTDB-Tk was not performed because of local hardware resource
  limitations.
- Kraken2 read-level and contig-level percentages have different
  denominators and should not be compared as equivalent abundance
  measurements.
- MAG quality estimates are computational predictions.
- DefenceFinder predictions require further biological validation.
- The workflow was executed in individual tools and scripts; it is
  not yet a fully automated Snakemake or Nextflow pipeline.
- Clinical interpretation requires verified sample metadata and
  appropriate comparisons.

## Repository structure

- `data/`: run metadata and public FASTQ download links
- `scripts/`: shell and R analysis scripts
- `results/`: selected reports, tables and figures
- `README.md`: project workflow, results and limitations

Large raw sequencing files, reference databases and intermediate
files are excluded from this repository.

## Main software

- FastQC and MultiQC
- Bowtie2 and Samtools
- MetaSPAdes
- Kraken2
- MetaBAT2
- CheckM2
- Bakta
- DefenseFinder
- R

## Reproducibility

The scripts and selected outputs are provided for review.
Software versions, reference databases, parameters and sample
metadata should be checked before reproducing the analysis.
