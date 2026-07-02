# Repository Structure

```
ribosome-pausing-analysis/
│
├── README.md                          # Main project documentation
├── README-GITHUB.md                   # GitHub profile README (short version)
├── QUICKSTART.md                      # 5-minute setup guide
├── CHANGELOG.md                       # Version history and updates
├── CONTRIBUTING.md                    # Guidelines for contributors
├── CODE_OF_CONDUCT.md                 # Community standards
├── PUBLICATION_CHECKLIST.md           # Pre-publication verification
├── DATA_FORMAT.md                     # Input/output format specifications
├── REPOSITORY_STRUCTURE.md            # This file - repository layout guide
│
├── LICENSE                            # MIT License
├── Makefile                           # Common build/setup tasks
│
├── ribosome_pausing_analysis.R        # Main E-P-A filtering script
├── config.template.R                  # Configuration template
│
├── .gitignore                         # Git ignore patterns
├── .zenodo.json                       # Zenodo citation metadata
│
└── .github/
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.md              # Bug report template
    │   └── feature_request.md         # Feature request template
    │
    └── workflows/                     # CI/CD workflows (future)
        └── (GitHub Actions configs)
```

## File Descriptions

### Documentation Files (Public-Facing)

| File | Purpose | Audience |
|------|---------|----------|
| `README.md` | Comprehensive overview, methodology, and usage | Everyone |
| `README-GITHUB.md` | Concise GitHub profile card | GitHub visitors |
| `QUICKSTART.md` | 5-minute setup and basic usage | New users |
| `CHANGELOG.md` | Version history and technical changes | Developers/maintainers |
| `CONTRIBUTING.md` | How to contribute code/documentation | Contributors |
| `CODE_OF_CONDUCT.md` | Community guidelines and standards | Community members |
| `DATA_FORMAT.md` | Technical specification of data formats | Developers/power users |

### Core Analysis Scripts

| File | Purpose |
|------|---------|
| `ribosome_pausing_analysis.R` | Main pipeline for E-P-A filtering |
| `config.template.R` | Configuration template for customization |

### Configuration & Metadata

| File | Purpose |
|------|---------|
| `.gitignore` | Git ignore rules for R projects |
| `.zenodo.json` | Citation metadata for Zenodo/DOI |
| `Makefile` | Common tasks (install, test, setup) |

### Project Management

| File | Purpose |
|------|---------|
| `PUBLICATION_CHECKLIST.md` | Pre-publication validation steps |
| `REPOSITORY_STRUCTURE.md` | This file - navigation guide |

### GitHub Templates

| File | Purpose |
|------|---------|
| `.github/ISSUE_TEMPLATE/bug_report.md` | Structured bug reporting |
| `.github/ISSUE_TEMPLATE/feature_request.md` | Structured feature requests |

## How to Use This Repository

### For New Users
1. Start with → `README.md` (overview)
2. Then read → `QUICKSTART.md` (setup)
3. Refer to → `DATA_FORMAT.md` (data specs)

### For Developers
1. Check → `CONTRIBUTING.md` (guidelines)
2. Review → `CODE_OF_CONDUCT.md` (standards)
3. Read → `CHANGELOG.md` (history)

### For Publication/Citation
1. Use → `.zenodo.json` (metadata)
2. Reference → `LICENSE` (MIT terms)
3. Cite with → Bibtex from `README.md`

## Directory Naming Conventions

- **Markdown files** (`.md`): Documentation and guides
- **R scripts** (`.R`): Analysis and configuration
- **Config files** (`.template.*`): Templates for user customization
- **Hidden files** (`.gitignore`, `.zenodo.json`): System configuration

## Output Directories (Not Included)

When you run the analysis, the script creates:

```
outputs/                    # Created by user
├── logs/                   # Analysis logs
├── plots/                  # Visualization outputs
└── results/
    ├── *_filtered_EPA_sites.txt
    └── *_amino_acid_*.txt
```

These are **not** version controlled (see `.gitignore`).

## Git Workflow

```bash
# Clone
git clone https://github.com/nayan-research/ribosome-pausing-analysis.git

# Create feature branch
git checkout -b feature/my-feature

# Make changes, commit
git add .
git commit -m "Add new feature"

# Push and create PR
git push origin feature/my-feature
```

## Finding What You Need

### I want to...

- **Get started quickly** → `QUICKSTART.md`
- **Understand the methodology** → `README.md` (sections: Methodology, Technical Details)
- **Know what data formats are needed** → `DATA_FORMAT.md`
- **Contribute code** → `CONTRIBUTING.md`
- **Report a bug** → GitHub Issues (use bug_report.md template)
- **Suggest a feature** → GitHub Issues (use feature_request.md template)
- **Customize configuration** → `config.template.R`
- **See version history** → `CHANGELOG.md`
- **Cite this work** → `README.md` (Citation section) or `.zenodo.json`

---

## File Statistics

- **Total Files**: 18
- **Documentation**: 9 files (.md)
- **Scripts**: 2 files (.R)
- **Configuration**: 4 files
- **Templates**: 2 files (.md)

## Last Updated

2026-07-02

## License

All documentation and code: MIT License (see LICENSE file)
