# Quick Start Guide

## 5-Minute Setup

### Step 1: Clone the Repository
```bash
git clone https://github.com/nayan-research/ribosome-pausing-analysis.git
cd ribosome-pausing-analysis
```

### Step 2: Install R Dependencies
```R
# In R console:
packages <- c("dplyr", "readr", "stringr", "purrr", "tidyr")
install.packages(packages)
```

### Step 3: Prepare Your Data
Organize your data in the expected directory structure:
```
/path/to/data/
├── Sample1_3/sorfpsite/
│   ├── transcript1_pos.txt
│   ├── transcript1_psite.txt
│   └── ...
├── Sample2_3/sorfpsite/
│   └── ...
```

### Step 4: Edit Configuration
Open `ribosome_pausing_analysis.R` and update:
```R
base_project_dir <- "/path/to/your/data"  # Line 20
```

### Step 5: Run Analysis
```bash
# From terminal:
Rscript ribosome_pausing_analysis.R

# Or from R console:
source("ribosome_pausing_analysis.R")
```

### Step 6: Check Results
```bash
find . -name "*_filtered_EPA_sites.txt" | head -5
# Expected output: Lists of generated EPA site files
```

---

## Running Amino Acid Analysis

```R
# Step 1: Run EPA site analysis first (as above)

# Step 2: Run amino acid analysis
source("ribosome_pausing_analysis_aa_stats.R")

# Step 3: Check outputs
list.files(pattern = "*amino_acid.*")
```

---

## Input File Formats

### Position File (`*_pos.txt`)
Tab-delimited with columns:
```
transcript_id    start    stop    transcript_length    ORF_type    mean_expression    Ribosome_pausing_threshold
NM_001234        100      500     2000                 canonical   150.5              5.0
NM_001235        200      400     1800                 frameshifted 120.3             3.5
```

### P-Site File (`*_psite.txt`)
Tab-delimited with columns:
```
raw_id           position    nucleotide    RPM
NM_001234_pos1   100         A             2.5
NM_001234_pos2   101         T             3.1
```

---

## Output Files

### EPA Sites Output
`{transcript}_{orf_type}_filtered_EPA_sites.txt`

Contains columns:
- `transcript_id`, `start`, `stop`
- E-site: `e_codon_idx`, `e_positions`, `e_codon_seq`, `e_sum_RPM`, `e_max_RPM`
- P-site: `p_codon_idx`, `p_positions`, `p_codon_seq`, `p_sum_RPM`, `p_max_RPM`
- A-site: `a_codon_idx`, `a_positions`, `a_codon_seq`, `a_sum_RPM`, `a_max_RPM`

### Amino Acid Statistics Output
1. `{sample_id}_amino_acid_APE.txt` - E-P-A site amino acid profiles
2. `{sample_id}_amino_acid_background.txt` - Baseline amino acid frequencies

---

## Common Tasks

### Analyze Multiple Samples
Just ensure all samples are in subdirectories under your `base_project_dir`:
```
data/
├── Young_1_3/sorfpsite/
├── Young_2_3/sorfpsite/
├── Old_1_3/sorfpsite/
└── Old_2_3/sorfpsite/
```
Then run the script once - it processes all samples automatically.

### Filter Results by ORF Type
```R
# In R:
results <- read_tsv("outputs/Young_1_3_filtered_EPA_sites.txt")
canonical_only <- filter(results, orf_type == "canonical")
frameshifted <- filter(results, orf_type == "frameshifted")
```

### Compare Age Groups
```R
# Run amino acid analysis first, then:
young_data <- read_tsv("Young_1_3_amino_acid_APE.txt")
old_data <- read_tsv("Old_1_3_amino_acid_APE.txt")

# Compare amino acid frequencies
young_freq <- young_data %>% group_by(amino_acid) %>% summarize(mean_count = mean(p_aa_count))
old_freq <- old_data %>% group_by(amino_acid) %>% summarize(mean_count = mean(p_aa_count))
```

---

## Troubleshooting

### Error: "No directories matching pattern found"
**Problem**: Script can't find your data  
**Solution**: Check:
1. `base_project_dir` path is correct
2. Subdirectories end with `_3`
3. All have `sorfpsite` subfolder

### Error: "No *_pos.txt files found"
**Problem**: Missing position files  
**Solution**:
```bash
ls -la /your/data/Sample_3/sorfpsite/
# Should see files like: transcript_pos.txt
```

### Slow Performance
**Solution**: Process one sample at a time
```R
# Edit script to process specific sample directory only
target_dirs <- c("/path/to/Sample1_3/sorfpsite")
```

---

## Getting Help

1. **Check the README**: Full documentation in [README.md](README.md)
2. **View CHANGELOG**: Version history and fixes in [CHANGELOG.md](CHANGELOG.md)
3. **Data Format**: Input/output specifications in [DATA_FORMAT.md](DATA_FORMAT.md)
4. **Open an issue**: [GitHub Issues](https://github.com/nayan-research/ribosome-pausing-analysis/issues)
5. **Community**: [GitHub Discussions](https://github.com/nayan-research/ribosome-pausing-analysis/discussions)

---

## Next Steps

After running the basic analysis:
1. ✅ Check EPA site outputs
2. ✅ Review amino acid statistics
3. ✅ Compare between samples (if applicable)
4. ✅ Generate custom visualizations with ggplot2

For advanced analysis and visualization, see the full README.md file.

---

**Quick Reference Commands**

```bash
# Navigate to repo
cd Ribosome-Pausing-Analysis

# Check if data is accessible
ls /path/to/your/data/

# Run EPA analysis
Rscript ribosome_pausing_analysis.R

# Run amino acid analysis
Rscript -e "source('ribosome_pausing_analysis_aa_stats.R')"

# Check for output files
find . -name "*filtered_EPA_sites.txt" -o -name "*amino_acid*.txt"
```

---

**Last Updated**: 2026-07-02
