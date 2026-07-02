# Contributing to Ribosome Pausing Analysis

Thank you for your interest in contributing! This document provides guidelines for contributing to the project.

## Code of Conduct

This project adheres to the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md). By participating, you are expected to uphold this code.

## How to Contribute

### Reporting Bugs

Before creating a bug report, please check the [issue list](https://github.com/nayan-research/ribosome-pausing-analysis/issues) to avoid duplicates.

**Include in bug reports:**
- Descriptive title
- Exact steps to reproduce
- Expected behavior vs actual behavior
- Screenshots or error messages
- R version and platform (Windows/macOS/Linux)
- Output of `sessionInfo()`

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. Provide:
- Clear description of the enhancement
- Rationale for why this would be useful
- Possible implementation approaches
- Related research or references

### Pull Requests

**Process:**
1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature-name`
3. Make changes with clear, descriptive commits
4. Add/update tests if applicable
5. Update documentation
6. Submit PR with clear description

**Guidelines:**
- One feature or fix per PR
- Keep PRs focused and manageable
- Include rationale in PR description
- Reference related issues
- Ensure code follows existing style
- Include examples for new functionality

### Improving Documentation

Documentation improvements are always welcome:
- Fix typos or unclear explanations
- Add examples or clarifications
- Improve formatting or organization
- Translate documentation (if supported)

**Submit documentation changes via:**
- Pull requests for major changes
- Issues for suggestions/typos

## Development Setup

1. **Clone and install dependencies:**
```R
# In R console:
packages <- c("dplyr", "readr", "stringr", "purrr", "tidyr", "testthat")
install.packages(packages)
```

2. **Run tests:**
```bash
Rscript -e "source('tests/run_all_tests.R')"
```

3. **Check for issues:**
```bash
# Linting (if configured)
Rscript -e "lintr::lint_dir('.')"
```

## Coding Standards

### R Style Guide

This project follows the [tidyverse style guide](https://style.tidyverse.org/):

- Use `<-` for assignment, not `=`
- Use `_` for spacing in variable names: `my_variable`
- Maximum line length: 80 characters
- Use meaningful variable names
- Comment complex logic
- Use `#' ` for roxygen comments

### Example:

```R
# Good
my_function <- function(data, threshold = 5.0) {
  # Filter data above threshold
  filtered <- data %>%
    filter(value >= threshold) %>%
    mutate(category = "high")
  return(filtered)
}

# Avoid
myfunction=function(d,t=5){
  d=d[d$v>=t,]
  return(d)
}
```

### Git Commit Messages

- Use present tense: "Add feature" not "Added feature"
- Use imperative mood: "Move cursor to..." not "Moves cursor to..."
- Limit subject line to 50 characters
- Reference issues: "Fixes #123" or "Relates to #456"
- Wrap body at 72 characters

**Examples:**
```
Add EPA site filtering with METHOD 3 stop codon handling
Fixes #45

- Implement position <= (orf_stop-3) filtering
- Add validation tests
- Update documentation
```

## Testing

### Writing Tests

If you add new functionality, please include tests:

```R
# tests/test_epa_filtering.R

test_that("EPA filtering excludes stop codon", {
  test_data <- tibble(
    position = 100:108,
    nucleotide = rep("A", 9)
  )
  
  result <- filter_epa_sites(test_data, orf_stop = 106)
  expect_equal(nrow(result), 2)  # Only positions 100-105
})
```

### Running Tests

```R
# Test individual file
source("tests/test_epa_filtering.R")

# Test all
source("tests/run_all_tests.R")
```

## Release Process

Releases are managed by maintainers. Version numbering follows [Semantic Versioning](https://semver.org/):
- MAJOR: Breaking changes
- MINOR: New features (backward compatible)
- PATCH: Bug fixes

Before each release:
1. Update version in CHANGELOG.md
2. Update version in scripts
3. Create git tag: `git tag v2.0.1`
4. Push tag: `git push origin v2.0.1`

## Recognition

Contributors will be:
- Listed in CHANGELOG.md for significant contributions
- Credited in release notes
- Added to CONTRIBUTORS.md file

## Questions?

- Check [README.md](README.md) for overview
- Read [DATA_FORMAT.md](DATA_FORMAT.md) for data specifications
- Review [CHANGELOG.md](CHANGELOG.md) for version details
- Ask in [GitHub Discussions](https://github.com/nayan-research/ribosome-pausing-analysis/discussions)

---

**Thank you for helping make this project better!**
