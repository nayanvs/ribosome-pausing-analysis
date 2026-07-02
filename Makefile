.PHONY: help install test clean docs check-config validate-data

help:
	@echo "Ribosome Pausing Analysis - Common Tasks"
	@echo "========================================"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  install           - Install R dependencies"
	@echo "  test              - Run basic validation checks"
	@echo "  clean             - Remove temporary files and outputs"
	@echo "  docs              - Open documentation"
	@echo "  check-config      - Validate configuration file"
	@echo "  setup             - Complete initial setup"
	@echo "  help              - Show this help message"
	@echo ""

install:
	@echo "Installing R dependencies..."
	@Rscript -e "packages <- c('dplyr', 'readr', 'stringr', 'purrr', 'tidyr'); install.packages(packages)"
	@echo "✓ Dependencies installed"

setup: install
	@echo ""
	@echo "Setup complete! Next steps:"
	@echo "1. Copy config template: cp config.template.R config.R"
	@echo "2. Edit config.R with your data paths"
	@echo "3. Run analysis: Rscript ribosome_pausing_analysis.R"
	@echo ""

test:
	@echo "Running validation checks..."
	@Rscript -e "cat('✓ R environment loaded\n')"
	@test -f ribosome_pausing_analysis.R && echo "✓ Main script found" || echo "✗ Main script missing"
	@test -f README.md && echo "✓ Documentation found" || echo "✗ Documentation missing"
	@echo "Basic checks complete"

clean:
	@echo "Cleaning temporary files..."
	@find . -name "*.tmp" -delete
	@find . -name ".Rhistory" -delete
	@find . -name ".RData" -delete
	@find . -name ".Rdata" -delete
	@echo "✓ Cleaned"

docs:
	@echo "Opening documentation..."
	@test -f README.md && echo "See README.md" || echo "README.md not found"

check-config:
	@echo "Checking configuration..."
	@test -f config.R && echo "✓ config.R found" || echo "⚠ config.R not found (use config.template.R)"
	@Rscript -e "source('config.R'); cat('✓ Config validation passed\n')" 2>/dev/null || echo "✗ Config validation failed"

.DEFAULT_GOAL := help
