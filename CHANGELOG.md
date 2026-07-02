# Changelog

All notable changes to the Ribosome Pausing Analysis pipeline will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-06-19

### Added
- **Method 3 Implementation**: Stop codon enters P-site at position ≤ (orf_stop-3)
- **Comprehensive amino acid analysis framework** with two-part approach:
  - APE site amino acid profiling
  - Background baseline frequency analysis
- **Statistical comparison capabilities** for aging studies (Young vs Old samples)
- **Advanced visualization pipelines**:
  - Kullback-Leibler divergence calculations
  - Background-corrected information content plots
  - Raw frequency delta profiles
  - Direct occupancy ratio shift maps
- **Sequence logo generation** with `ggseqlogo` integration
- **Multi-method delta calculation approaches** for robust statistical analysis
- **Comprehensive README documentation** with usage examples
- **.gitignore** for R project files
- **LICENSE** file (MIT)
- **CHANGELOG** tracking

### Changed
- **Stop codon handling**: Migrated from METHOD 1 and METHOD 2 to METHOD 3
- **Output structure**: Now generates ORF-type-specific subdirectories
- **RPM calculation**: Enhanced RPM-weighted statistics for amino acid profiles
- **Aggregation logic**: Improved handling of missing E-site and A-site values using full_join

### Removed
- METHOD 1: `position <= orf_stop` (RETIRED 2026-06-18)
- METHOD 2: `position < orf_stop` (RETIRED 2026-06-19)
- Commented-out visualization code in favor of cleaner modular structure

### Fixed
- **Duplicate transcript handling**: Removed duplicate filtering (2026-06-17 change)
- **Loop closure syntax**: Fixed incomplete loop structures in background analysis
- **Data frame merging**: Corrected EPA window mapping joins
- **Amino acid translation**: Ensured complete codon-to-AA mapping

### Technical Details
- **Codon Filtering**: Now excludes complete stop codon triplets via `position <= (orf_stop-3)`
- **Join Strategy**: Uses left_join for E-site and A-site mapping with proper column naming
- **RPM Aggregation**: Computes sum_RPM and max_RPM for each codon position
- **Age Grouping**: Automatically detects age group from sample ID prefixes

## [1.0.0] - 2026-06-18

### Added
- Initial release of Ribosome Pausing Analysis pipeline
- **Basic E-P-A site filtering** for ribosome profiling data
- **Codon binning functionality**:
  - In-frame codon index calculation
  - RPM value aggregation at each codon
  - P-site threshold filtering
- **Adjacent site mapping**:
  - E-site (upstream codon) extraction
  - A-site (downstream codon) extraction
- **TSV output generation** for EPA sites
- **Sample processing loop** for batch directory scanning
- **ORF-type detection** and dynamic subdirectory creation
- **METHOD 1 implementation**: Stop codon at `position <= orf_stop`

### Features
- Automated transcript ORF definition reading
- RPM-based ribosome stalling detection
- Verbose logging for processing status
- Error handling for missing files
- Multi-file batch processing support

---

## Deprecated Methods

### METHOD 1 (RETIRED 2026-06-18)
```R
filter(position >= orf_start & position <= orf_stop)
```
**Issue**: Included entire stop codon triplet in analysis
**Replaced by**: METHOD 3

### METHOD 2 (RETIRED 2026-06-19)
```R
filter(position >= orf_start & position < orf_stop)
```
**Issue**: Excluded last position of ORF, causing boundary artifacts
**Replaced by**: METHOD 3

### METHOD 3 (ACTIVE from 2026-06-19)
```R
filter(position >= orf_start & position <= (orf_stop-3))
```
**Rationale**: Prevents complete stop codon triplet inclusion while maintaining ORF interior integrity

---

## Performance Notes

### v2.0 Performance
- **Time**: ~15-30 min per sample (4-core processor, 16GB RAM)
- **Memory**: Peak usage ~4-8GB for full genome processing
- **Output size**: ~50-150MB per sample (depending on gene count)

### v1.0 Performance
- **Time**: ~10-20 min per sample
- **Memory**: Peak usage ~2-4GB
- **Output size**: ~30-80MB per sample

---

## Future Roadmap

### v2.1 (Planned)
- [ ] Command-line interface (argparse integration)
- [ ] Configuration file support (YAML/JSON)
- [ ] Parallel processing with `future` or `parallel` packages
- [ ] Additional statistical methods (Bayesian approaches)

### v3.0 (Future)
- [ ] Snakemake/Nextflow workflow integration
- [ ] Interactive R Shiny dashboard
- [ ] Support for long-read sequencing data
- [ ] Machine learning-based pause site prediction
- [ ] Cloud deployment support (AWS/GCP)

### v3.5 (Long-term)
- [ ] Integration with Ensembl/NCBI annotation databases
- [ ] Real-time data processing pipelines
- [ ] Advanced multi-omics integration
- [ ] Publication-ready figure generation

---

## Bug Reports & Feature Requests

Please report any issues or suggest features via GitHub:
- [Report a Bug](https://github.com/nayan-research/ribosome-pausing-analysis/issues)
- [Request a Feature](https://github.com/nayan-research/ribosome-pausing-analysis/issues)
- [Start a Discussion](https://github.com/nayan-research/ribosome-pausing-analysis/discussions)

---

**Last Updated**: 2026-07-02
