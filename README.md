# Ribosome Pausing Analysis

Comprehensive R-based pipeline for analyzing ribosome pausing dynamics at codon-specific sites in ribosome profiling (Ribo-seq) data. This toolkit focuses on examining E-P-A site (Exit-Peptidyl-Aminoacyl) dynamics and amino acid-specific pausing patterns.

## Overview

This repository contains tools for:
- **E-P-A Site Analysis**: Filtering and binning codon ribosome footprints at three functional sites of the ribosome
- **Amino Acid Statistics**: Computing amino acid preferences at ribosome stalling sites
- **Codon Pausing Dynamics**: Identifying and characterizing ribosome pausing patterns based on RPM (Reads Per Million) thresholds
- **AGE-RELATED STUDIES**: Comparative analysis of pausing patterns between young and aging samples

## Repository Contents

### Scripts

#### 1. `ribosome_pausing_analysis.R`
**Purpose**: E-P-A site filtering and codon binning for ribosome profiling data.

**Key Features**:
- Processes P-site ribosome footprint data against transcript coordinates
- Implements three-tier stop codon handling methods
- Method 3 (ACTIVE): Stop codon enters P-site at `position <= (orf_stop-3)`
- Maps adjacent E-site (upstream) and A-site (downstream) metrics via table joins
- Generates TSV output with comprehensive EPA window information
- Automatically creates ORF-type-specific subdirectories for outputs

**Input Requirements**:
- `*_pos.txt` files: Transcript ORF position definitions
- `*_psite.txt` files: Ribosome P-site footprint positions with RPM values

**Output**:
- `*_filtered_EPA_sites.txt`: Tab-delimited EPA window metrics

**Usage**:
```R
source("ribosome_pausing_analysis.R")
# Edit base_project_dir to point to your data directory
```

#### 2. `ribosome_pausing_analysis_aa_stats.R`
**Purpose**: Comprehensive amino acid analysis at E-P-A sites with RPM-weighted statistics.

**Key Features**:
- Two-part analysis framework:
  1. **APE Analysis**: Amino acids at Exit-Peptidyl-Aminoacyl sites
  2. **Background Analysis**: Amino acid baseline frequency in coding regions
- Translates codons to amino acids with full stop codon handling
- Computes per-sample, per-ORF-type statistics:
  - Amino acid counts
  - Sum of RPM values
  - Median RPM across observations
- Generates aggregated amino acid profile matrices
- Supports statistical comparison across conditions (Young vs Old)

**Advanced Features**:
- Kullback-Leibler divergence calculations for information-theoretic analysis
- Sequence logo generation with background correction
- Multi-method visualization pipelines:
  - Background-corrected information content
  - Raw frequency delta profiles
  - Direct occupancy ratio shift maps

**Input Requirements**:
- `*_EPA_sites.txt` files: EPA site annotations with codon sequences
- `*_psite.txt` files: P-site footprint data

**Output**:
- `*_amino_acid_APE.txt`: E-P-A position-specific amino acid statistics
- `*_amino_acid_background.txt`: Background amino acid baseline frequencies

**Usage**:
```R
source("ribosome_pausing_analysis_aa_stats.R")
# Adjust input_path and output_dir as needed
```

## Technical Details

### Methodology

#### Stop Codon Handling (METHOD 3 - Active)
The pipeline uses an inclusive boundary for stop codon handling:
- Stop codon enters P-site when: `position <= (orf_stop-3)`
- This prevents inclusion of the complete stop codon triplet
- Retired methods: METHOD 1 (position ≤ orf_stop) and METHOD 2 (position < orf_stop)

#### Codon Indexing
- Codon indices calculated in-frame relative to ORF start: `codon_idx = (position - orf_start) // 3 + 1`
- Ensures consistent positioning across transcripts

#### EPA Window Mapping
For each qualifying P-site codon:
- **E-site**: P-codon index - 1 (upstream codon)
- **P-site**: Target codon (ribosome stalling anchor)
- **A-site**: P-codon index + 1 (downstream codon)

### Data Structures

#### EPA Site Output Columns
```
transcript_id       - Transcript identifier
start              - ORF start position
stop               - ORF stop position
e_codon_idx        - Exit site codon index
e_positions        - Comma-separated P-site positions at E-site
e_codon_seq        - Exit site codon sequence
e_sum_RPM          - Total RPM at exit site
e_max_RPM          - Maximum RPM at exit site
p_codon_idx        - Peptidyl site codon index
p_positions        - Comma-separated P-site positions at P-site
p_codon_seq        - Peptidyl site codon sequence
p_sum_RPM          - Total RPM at peptidyl site
p_max_RPM          - Maximum RPM at peptidyl site
a_codon_idx        - Aminoacyl site codon index
a_positions        - Comma-separated P-site positions at A-site
a_codon_seq        - Aminoacyl site codon sequence
a_sum_RPM          - Total RPM at aminoacyl site
a_max_RPM          - Maximum RPM at aminoacyl site
```

### Dependencies

Required R packages:
- `dplyr` - Data manipulation and grouping
- `readr` - Efficient file reading
- `stringr` - String manipulation
- `purrr` - Functional programming tools
- `tidyr` - Data reshaping

Optional (for advanced analysis):
- `ggseqlogo` - Sequence logo visualization
- `ggplot2` - Statistical graphics

## Installation & Setup

1. **Clone or download the repository**:
```bash
git clone https://github.com/nayan-research/ribosome-pausing-analysis.git
cd ribosome-pausing-analysis
```

2. **Install dependencies** (if not already installed):
```R
install.packages(c("dplyr", "readr", "stringr", "purrr", "tidyr"))
# Optional visualization packages
install.packages(c("ggseqlogo", "ggplot2"))
```

3. **Configure paths** in the R scripts:
   - Edit `base_project_dir` or `input_path` variables to point to your data directory
   - Scripts expect nested directory structure: `sample_dir/*_3/sorfpsite/`

## Usage Examples

### Basic E-P-A Site Analysis
```R
# Step 1: Source the main analysis script
source("ribosome_pausing_analysis.R")

# The script will:
# - Scan base_project_dir for *_3/sorfpsite directories
# - Process all pos and psite files
# - Generate *_filtered_EPA_sites.txt outputs organized by ORF type
```

### Amino Acid Statistics with Comparative Analysis
```R
# Step 1: Run the amino acid analysis
source("ribosome_pausing_analysis_aa_stats.R")

# This generates:
# - *_amino_acid_APE.txt (E-P-A position amino acid profiles)
# - *_amino_acid_background.txt (baseline amino acid frequencies)

# Step 2: Optionally create visualizations (scripts provided in full version)
# - Boundary shift maps (with/without background correction)
# - Occupancy ratio shift maps
# - Information-theoretic sequence logos
```

## Directory Structure Expected

```
your_data_directory/
├── Young_1_3/
│   └── sorfpsite/
│       ├── transcript1_pos.txt
│       ├── transcript1_psite.txt
│       ├── transcript2_pos.txt
│       └── transcript2_psite.txt
├── Young_2_3/
│   └── sorfpsite/
│       ├── ...
└── Old_1_3/
    └── sorfpsite/
        └── ...
```

## Output Directory Structure

The pipeline creates:
```
sorfpsite/
├── canonical/
│   ├── tx_canonical_filtered_EPA_sites.txt
│   └── ...
├── frameshifted/
│   ├── tx_frameshifted_filtered_EPA_sites.txt
│   └── ...
├── sample_id_amino_acid_APE.txt
└── sample_id_amino_acid_background.txt
```

## Key Parameters

### P-Site Threshold
- Defined in `*_pos.txt` as `Ribosome_pausing_threshold`
- Specifies minimum max_RPM value for a codon to qualify as paused
- Typically set based on experimental signal-to-noise ratio

### Age Grouping
- Young samples: sample IDs not matching `^Old` prefix
- Old samples: sample IDs starting with `Old` prefix
- Used in comparative aging analyses

## Citation

If you use this pipeline in your research, please cite:

```bibtex
@software{Ribosome_Pausing_Analysis_2026,
  title={Ribosome Pausing Analysis: E-P-A Site Filtering and Codon Binning Pipeline},
  author={Nayan},
  year={2026},
  url={https://github.com/nayan-research/ribosome-pausing-analysis},
  note={Comprehensive toolkit for analyzing ribosome pausing dynamics in Ribo-seq data}
}
```

## License

MIT License - See LICENSE file for details

## Authors

- **Nayan** - Primary development
- Aging biology and ribosome pausing dynamics research

## Version History

### v2.0 (2026-06-19)
- METHOD 3 activated: Stop codon enters P-site at position ≤ (orf_stop-3)
- Comprehensive amino acid analysis framework
- Comparative aging study support
- Advanced visualization pipelines

### v1.0 (2026-06-18)
- Initial EPA site filtering implementation
- Basic codon binning functionality

## Known Limitations

1. **Hardcoded Paths**: Input/output paths are currently hardcoded and require manual editing
2. **ORF-Type Specific**: Assumes specific directory structures for ORF types (canonical, frameshifted, etc.)
3. **Sample Naming**: Age group detection relies on sample ID prefixes ("Young", "Old")
4. **Memory Usage**: Large datasets may require substantial RAM for full genome-wide analysis

## Future Improvements

- [ ] Command-line argument support for flexible path configuration
- [ ] Support for additional sample metadata formats
- [ ] Parallelization for large-scale analyses
- [ ] Alternative statistical methods (Bayesian approaches)
- [ ] Interactive R Shiny dashboard for visualization
- [ ] Workflow integration (Snakemake, Nextflow)

## Troubleshooting

### No directories matching pattern found
- Verify `base_project_dir` path is correct
- Check that directories follow `*_3/sorfpsite` naming convention
- Ensure read permissions on target directories

### Empty output files
- Confirm input `*_pos.txt` and `*_psite.txt` files exist and are readable
- Check that files contain data beyond headers
- Verify RPM values exceed defined thresholds

### Memory errors on large datasets
- Process samples individually rather than batch
- Consider subsetting transcript lists
- Check available system RAM before processing

## Contact & Support

For issues, questions, or contributions:
- **GitHub Issues**: Report bugs or request features via [GitHub Issues](https://github.com/nayan-research/ribosome-pausing-analysis/issues)
- **Discussions**: Join community discussions on [GitHub Discussions](https://github.com/nayan-research/ribosome-pausing-analysis/discussions)
- **Pull Requests**: Contributions welcome! Please see CONTRIBUTING.md for guidelines

## Acknowledgments

This pipeline builds on principles from:
- Ribo-seq data analysis (Ingolia et al., 2009)
- Codon optimization studies
- Aging biology and translational control research

---

**Last Updated**: 2026-07-02  
**Status**: Stable (v2.0)  
**Citation**: 10.5281/zenodo.XXXXXXXXX (pending DOI assignment)

## Disclaimer

This software is provided "as-is" without warranty. While tested on multiple datasets, users should validate results with their specific data. See LICENSE for full terms.
