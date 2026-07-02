# Data Format Specification

## Input Data Formats

### 1. Position Definition File (`*_pos.txt`)

**Purpose**: Defines ORF coordinates and analysis parameters for each transcript.

**File Naming Convention**: `{transcript_id}_pos.txt`

**Format**: Tab-delimited text file with header row

**Columns**:

| Column | Data Type | Description | Example |
|--------|-----------|-------------|---------|
| transcript_id | String | Unique transcript identifier | NM_001234.5 |
| start | Integer | ORF start codon position (1-based) | 100 |
| stop | Integer | ORF stop codon position (1-based) | 500 |
| transcript_length | Integer | Total transcript length in nucleotides | 2000 |
| ORF_type | String | Classification of ORF (canonical, frameshifted, uORF, etc.) | canonical |
| mean_expression | Double | Average expression level or mean RPM | 150.5 |
| Ribosome_pausing_threshold | Double | Minimum max_RPM value for codon qualification | 5.0 |

**Example File**:
```
transcript_id    start    stop    transcript_length    ORF_type    mean_expression    Ribosome_pausing_threshold
NM_001001        1        1500    3000                 canonical   250.5              5.0
NM_001001        1600     2100    3000                 uORF        45.3               2.0
NM_001002        200      1200    2500                 frameshifted 180.2             3.5
```

**Notes**:
- Position coordinates are **1-based** (matching standard genomic conventions)
- Multiple ORFs per transcript are allowed (processed separately)
- `stop` coordinate should be the position of the last nucleotide in the stop codon
- Threshold values are dataset-specific; typically 2-10 RPM depending on sequencing depth

---

### 2. P-Site Footprint File (`*_psite.txt`)

**Purpose**: Lists individual ribosome P-site footprints with RPM values.

**File Naming Convention**: `{transcript_id}_psite.txt`

**Format**: Tab-delimited text file (optional header)

**Columns**:

| Column | Data Type | Description | Example |
|--------|-----------|-------------|---------|
| raw_id | String | Identifier for the raw alignment | NM_001001_P1 |
| position | Integer | Nucleotide position of P-site footprint (1-based) | 150 |
| nucleotide | Character | Single nucleotide at this position | A |
| RPM | Double | Reads Per Million normalized ribosome occupancy | 2.5 |

**Example File**:
```
raw_id            position    nucleotide    RPM
NM_001001_P1      150         A             2.5
NM_001001_P2      151         T             1.8
NM_001001_P3      152         G             3.2
NM_001001_P4      153         C             2.1
```

**Notes**:
- One footprint per row (one nucleotide per P-site)
- RPM values calculated as: `(read_count / total_reads) * 1,000,000`
- **Method 3 filtering** (active): Positions must satisfy `start <= position <= (stop-3)`
- P-site typically occupies 3 nucleotide positions for a single codon

---

## Processing and Intermediate Formats

### 3. Codon-Collapsed Intermediate

**Generated internally during E-P-A site analysis**

**Structure**:
```
codon_idx    codon_positions        codon_seq    sum_RPM    max_RPM
1            150,151,152            ATG          7.5        3.2
2            153,154,155            TTG          5.2        2.1
3            156,157,158            GAT          8.1        4.0
```

**Purpose**: Grouping P-site footprints into 3-nucleotide codons for analysis

---

## Output Data Formats

### 4. EPA Sites Output (`*_filtered_EPA_sites.txt`)

**Purpose**: Main output containing filtered E-P-A window information for paused codons.

**File Naming Convention**: `{transcript_id}_{orf_type}_filtered_EPA_sites.txt`

**Format**: Tab-delimited text file with header row

**Columns** (18 total):

| # | Column | Data Type | Description |
|---|--------|-----------|-------------|
| 1 | transcript_id | String | Transcript identifier |
| 2 | start | Integer | ORF start position |
| 3 | stop | Integer | ORF stop position |
| 4 | e_codon_idx | Integer | Exit site codon index (P-site index - 1) |
| 5 | e_positions | String | Comma-separated nucleotide positions at E-site |
| 6 | e_codon_seq | String | 3-nucleotide codon sequence at E-site |
| 7 | e_sum_RPM | Double | Total RPM at E-site |
| 8 | e_max_RPM | Double | Maximum RPM at E-site |
| 9 | p_codon_idx | Integer | Peptidyl site (stalling codon) index |
| 10 | p_positions | String | Comma-separated nucleotide positions at P-site |
| 11 | p_codon_seq | String | 3-nucleotide codon sequence at P-site (ANCHOR) |
| 12 | p_sum_RPM | Double | Total RPM at P-site |
| 13 | p_max_RPM | Double | Maximum RPM at P-site |
| 14 | a_codon_idx | Integer | Aminoacyl site codon index (P-site index + 1) |
| 15 | a_positions | String | Comma-separated nucleotide positions at A-site |
| 16 | a_codon_seq | String | 3-nucleotide codon sequence at A-site |
| 17 | a_sum_RPM | Double | Total RPM at A-site |
| 18 | a_max_RPM | Double | Maximum RPM at A-site |

**Example Output**:
```
transcript_id    start    stop    e_codon_idx    e_positions    e_codon_seq    e_sum_RPM    e_max_RPM    p_codon_idx    p_positions    p_codon_seq    p_sum_RPM    p_max_RPM    a_codon_idx    a_positions    a_codon_seq    a_sum_RPM    a_max_RPM
NM_001001        100      500     1              150,151,152    ATG            7.5          3.2          2              153,154,155    TTG            5.2          2.1          3              156,157,158    GAT            8.1          4.0
NM_001001        100      500     3              156,157,158    GAT            8.1          4.0          4              159,160,161    CAT            6.8          3.5          5              162,163,164    AAT            7.2          3.8
```

**Notes**:
- One row per paused codon EPA window
- E-site and A-site may contain `NA` values if positions fall outside ORF boundaries
- Codon indices are 1-based (relative to ORF start)
- All RPM values are already normalized

---

### 5. Amino Acid APE Statistics (`*_amino_acid_APE.txt`)

**Purpose**: Aggregated amino acid statistics at E-P-A sites for comparative analysis.

**File Naming Convention**: `{sample_id}_amino_acid_APE.txt`

**Format**: Tab-delimited text file with header row

**Columns** (12 total):

| # | Column | Data Type | Description |
|---|--------|-----------|-------------|
| 1 | sample | String | Sample identifier (e.g., "Young_1") |
| 2 | orf_type | String | ORF classification (canonical, frameshifted, etc.) |
| 3 | amino_acid | String | Single-letter amino acid code or special marker |
| 4 | e_aa_count | Integer | Number of observations at E-site |
| 5 | e_sum_sum_RPM | Double | Total RPM across all E-site observations |
| 6 | e_median_sum_RPM | Double | Median RPM at E-site |
| 7 | p_aa_count | Integer | Number of observations at P-site (ANCHOR) |
| 8 | p_sum_sum_RPM | Double | Total RPM across all P-site observations |
| 9 | p_median_sum_RPM | Double | Median RPM at P-site |
| 10 | a_aa_count | Integer | Number of observations at A-site |
| 11 | a_sum_sum_RPM | Double | Total RPM across all A-site observations |
| 12 | a_median_sum_RPM | Double | Median RPM at A-site |

**Special Amino Acid Codes**:
- `X` - Stop codon (UAA, UAG, UGA)
- `O` - Empty E-site (NA/START position)
- `A-Y` - Standard IUPAC single-letter amino acid codes

**Example Output**:
```
sample    orf_type    amino_acid    e_aa_count    e_sum_sum_RPM    e_median_sum_RPM    p_aa_count    p_sum_sum_RPM    p_median_sum_RPM    a_aa_count    a_sum_sum_RPM    a_median_sum_RPM
Young_1   canonical   M             45            350.2            7.5                 42            285.6            6.8                 40            295.1            7.2
Young_1   canonical   L             128           1205.4           8.9                 125           1155.2           9.1                 120           1180.5           9.0
Young_1   canonical   X             15            95.3             5.2                 18            110.8             6.0                 12            75.4             5.0
Old_1     canonical   M             42            320.1            6.9                 40            265.3             6.5                 38            280.2            6.8
Old_1     canonical   L             125           1150.3           8.5                 122           1100.1           8.7                 118           1125.3           8.6
```

---

### 6. Amino Acid Background Statistics (`*_amino_acid_background.txt`)

**Purpose**: Baseline amino acid frequencies in coding regions for normalization.

**File Naming Convention**: `{sample_id}_amino_acid_background.txt`

**Format**: Tab-delimited text file with header row

**Columns** (6 total):

| # | Column | Data Type | Description |
|---|--------|-----------|-------------|
| 1 | sample | String | Sample identifier |
| 2 | orf_type | String | ORF classification |
| 3 | amino_acid | String | Single-letter amino acid code |
| 4 | aa_count | Integer | Number of codon observations |
| 5 | sum_sum_RPM | Double | Total RPM across observations |
| 6 | median_sum_RPM | Double | Median RPM value |

**Example Output**:
```
sample    orf_type    amino_acid    aa_count    sum_sum_RPM    median_sum_RPM
Young_1   canonical   M             150         1250.5         8.2
Young_1   canonical   L             450         4105.2         9.1
Young_1   canonical   A             380         3125.4         8.5
```

---

## Special Cases and Edge Cases

### Handling Missing Data

1. **Empty E-site**: When `e_codon_idx = 0` (first codon)
   - E-site values are `NA`
   - Represented as amino acid code `O` in aggregate stats

2. **Empty A-site**: When `a_codon_idx` exceeds number of codons
   - A-site values are `NA`
   - Included in aggregation using `full_join`

3. **Below Threshold**: Codons with `max_RPM < Ribosome_pausing_threshold`
   - Completely excluded from EPA output

---

## Data Quality Metrics

### Recommended Checks

1. **Coverage**:
   - Expected: ≥70% of ORF positions covered by ≥1 footprint
   - Warning: <50% coverage suggests inadequate sequencing depth

2. **RPM Range**:
   - Expected: 0.1 - 100 RPM for typical Ribo-seq experiments
   - Outliers: Values >200 RPM may indicate alignment artifacts

3. **Codon Skew**:
   - Expected: Relatively uniform distribution across codons
   - Bias: Extremely skewed distribution may indicate sequence-specific biases

---

## Version Compatibility

- **Current Version**: 2.0 (as of 2026-07-02)
- **Methods Used**: METHOD 3 (position ≤ orf_stop-3)
- **R Version Required**: 3.6.0 or higher
- **Tidyverse Requirements**: dplyr ≥ 1.0.0, readr ≥ 1.3.0

---

## Related Documentation

- [README.md](README.md) - Overview and methodology
- [QUICKSTART.md](QUICKSTART.md) - Quick setup guide
- [CHANGELOG.md](CHANGELOG.md) - Version history
- [config.template.R](config.template.R) - Configuration template

---

**Last Updated**: 2026-07-02  
**Version**: 2.0.0  
**Repository**: https://github.com/nayan-research/ribosome-pausing-analysis
