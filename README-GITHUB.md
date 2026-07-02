# Ribosome Pausing Analysis - Publication-Ready Repository

Repository for comprehensive analysis of ribosome pausing dynamics in ribosome profiling (Ribo-seq) data using E-P-A site (Exit-Peptidyl-Aminoacyl) filtering and codon binning methodologies.

## Quick Links

- **Documentation**: [README.md](README.md)
- **Quick Start**: [QUICKSTART.md](QUICKSTART.md)
- **Data Formats**: [DATA_FORMAT.md](DATA_FORMAT.md)
- **Contributing**: [CONTRIBUTING.md](CONTRIBUTING.md)

## Key Features

✓ E-P-A site filtering for ribosome profiling analysis  
✓ Codon-level ribosome pausing detection  
✓ Amino acid statistics and aging comparative analysis  
✓ Well-documented production-ready code  
✓ Method 3 stop codon handling (position ≤ orf_stop-3)  

## Quick Start

```bash
# Clone repository
git clone https://github.com/nayan-research/ribosome-pausing-analysis.git
cd ribosome-pausing-analysis

# Install dependencies (R console)
packages <- c("dplyr", "readr", "stringr", "purrr", "tidyr")
install.packages(packages)

# Run analysis
Rscript ribosome_pausing_analysis.R
```

## Citation

```bibtex
@software{Ribosome_Pausing_Analysis_2026,
  title={Ribosome Pausing Analysis: E-P-A Site Filtering and Codon Binning Pipeline},
  author={Nayan},
  year={2026},
  url={https://github.com/nayan-research/ribosome-pausing-analysis}
}
```

## License

MIT License - See [LICENSE](LICENSE) for details.

## Support

- [GitHub Issues](https://github.com/nayan-research/ribosome-pausing-analysis/issues) - Bug reports and feature requests
- [GitHub Discussions](https://github.com/nayan-research/ribosome-pausing-analysis/discussions) - Questions and community
- [Contributing Guidelines](CONTRIBUTING.md) - How to contribute

## Status

**Version**: 2.0.0  
**Last Updated**: 2026-07-02  
**Status**: Stable
