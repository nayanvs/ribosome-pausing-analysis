# Configuration Template for Ribosome Pausing Analysis

## Instructions
1. Copy this file: `cp config.template.R config.R`
2. Edit the paths and parameters in your copy
3. Source it in your R scripts: `source("config.R")`

# ============================================================================
# PROJECT CONFIGURATION
# ============================================================================

# Project name for logging and output organization
PROJECT_NAME <- "MyRibosomeStudy"

# Date of analysis
ANALYSIS_DATE <- Sys.Date()

# ============================================================================
# DATA PATHS
# ============================================================================

# Root directory containing all sample subdirectories
# Expected structure: base_data_dir/Sample_1_3/sorfpsite/, Sample_2_3/sorfpsite/, etc.
BASE_DATA_DIR <- "/path/to/your/ribo-seq/data"

# Output directory for processed results
OUTPUT_DIR <- file.path(BASE_DATA_DIR, "outputs")

# Directory for plots and visualizations (if applicable)
PLOTS_DIR <- file.path(OUTPUT_DIR, "plots")

# Directory for logs
LOGS_DIR <- file.path(OUTPUT_DIR, "logs")

# Create directories if they don't exist
if (!dir.exists(OUTPUT_DIR)) dir.create(OUTPUT_DIR, recursive = TRUE)
if (!dir.exists(PLOTS_DIR)) dir.create(PLOTS_DIR, recursive = TRUE)
if (!dir.exists(LOGS_DIR)) dir.create(LOGS_DIR, recursive = TRUE)

# ============================================================================
# ANALYSIS PARAMETERS
# ============================================================================

# Ribosome pausing threshold range
# Scripts will use transcript-specific thresholds from *_pos.txt files
# These are defaults if not specified in input files
DEFAULT_RPM_THRESHOLD_MIN <- 2.0
DEFAULT_RPM_THRESHOLD_MAX <- 10.0

# ORF type filtering (if you want to process specific ORF types only)
# Set to NULL to process all ORF types found in data
# Example: ORF_TYPES_TO_PROCESS <- c("canonical", "frameshifted")
ORF_TYPES_TO_PROCESS <- NULL

# ============================================================================
# SAMPLE METADATA
# ============================================================================

# Define sample groups for comparative analysis
# Used for age group detection and statistical comparisons
SAMPLE_PREFIXES <- list(
  young = "^Young",      # Regex: samples starting with "Young"
  old = "^Old"           # Regex: samples starting with "Old"
)

# Alternative: Define explicit sample names
# YOUNG_SAMPLES <- c("Young_1", "Young_2", "Young_3")
# OLD_SAMPLES <- c("Old_1", "Old_2", "Old_3")

# ============================================================================
# EPA SITE ANALYSIS SETTINGS
# ============================================================================

# Method selection (currently v2.0 uses METHOD 3)
EPA_METHOD <- 3  # Do not change - v2.0+ uses METHOD 3

# Method 3: Position filter is `position <= (orf_stop - 3)`
# This prevents complete stop codon inclusion while maintaining ORF integrity

# Include E-site codons at ORF boundaries (start position)?
INCLUDE_BOUNDARY_E_SITES <- TRUE

# Include A-site codons at ORF boundaries (end position)?
INCLUDE_BOUNDARY_A_SITES <- TRUE

# ============================================================================
# AMINO ACID ANALYSIS SETTINGS
# ============================================================================

# Metrics to calculate for amino acids
# Options: "aa_count", "sum_sum_RPM", "median_sum_RPM"
AMINO_ACID_METRICS <- c("aa_count", "sum_sum_RPM", "median_sum_RPM")

# Generate visualization plots?
GENERATE_PLOTS <- FALSE  # Set to TRUE if ggplot2 and ggseqlogo are installed

# Statistical test for comparative analysis
# Options: "t.test", "wilcox.test", "ks.test"
STATISTICAL_TEST <- "t.test"

# Significance level
ALPHA <- 0.05

# ============================================================================
# VISUALIZATION SETTINGS (Optional)
# ============================================================================

# Amino acid color scheme (ggseqlogo)
# Available schemes: "hydrophobicity", "chemistry", "charge"
AA_COLOR_SCHEME <- "hydrophobicity"

# Output formats for plots
# Options: "pdf", "png", "svg", "tiff"
PLOT_FORMATS <- c("pdf", "png")

# DPI for raster formats (png, tiff)
PLOT_DPI <- 300

# Plot dimensions
PLOT_WIDTH <- 6.5
PLOT_HEIGHT <- 7

# ============================================================================
# LOGGING AND VERBOSITY
# ============================================================================

# Verbosity level
# Options: 0 = silent, 1 = minimal, 2 = standard, 3 = verbose, 4 = debug
VERBOSITY <- 2

# Save logs to file?
SAVE_LOGS <- TRUE

# Include timestamp in all messages?
INCLUDE_TIMESTAMP <- TRUE

# ============================================================================
# PERFORMANCE SETTINGS
# ============================================================================

# Use parallel processing?
USE_PARALLEL <- FALSE

# Number of cores to use (if parallel = TRUE)
N_CORES <- parallel::detectCores() - 1

# Maximum file size (MB) to process
# Files larger than this will be skipped with warning
MAX_FILE_SIZE_MB <- 1000

# ============================================================================
# ADVANCED SETTINGS
# ============================================================================

# Remove duplicate transcripts?
REMOVE_DUPLICATES <- FALSE

# Handle missing E/A-site values with full_join (TRUE) or left_join (FALSE)
USE_FULL_JOIN <- TRUE

# Round RPM values to N decimal places
RPM_PRECISION <- 2

# Scientific notation for very small/large numbers?
USE_SCIENTIFIC_NOTATION <- FALSE

# ============================================================================
# FUNCTION: Load this configuration
# ============================================================================

# Helper function to display current configuration
print_config <- function() {
  cat("\n")
  cat("=== RIBOSOME PAUSING ANALYSIS - CONFIGURATION SUMMARY ===\n")
  cat("Project:", PROJECT_NAME, "\n")
  cat("Analysis Date:", as.character(ANALYSIS_DATE), "\n")
  cat("Data Directory:", BASE_DATA_DIR, "\n")
  cat("Output Directory:", OUTPUT_DIR, "\n")
  cat("EPA Method:", EPA_METHOD, "\n")
  cat("Verbosity Level:", VERBOSITY, "\n")
  cat("Parallel Processing:", USE_PARALLEL, "\n")
  if (USE_PARALLEL) cat("  -> Cores:", N_CORES, "\n")
  cat("==========================================================\n\n")
}

# Helper function to validate configuration
validate_config <- function() {
  errors <- c()
  
  # Check base data directory exists
  if (!dir.exists(BASE_DATA_DIR)) {
    errors <- c(errors, paste("BASE_DATA_DIR does not exist:", BASE_DATA_DIR))
  }
  
  # Check output directory is writable
  if (!dir.exists(OUTPUT_DIR)) {
    tryCatch({
      dir.create(OUTPUT_DIR, recursive = TRUE, showWarnings = FALSE)
    }, error = function(e) {
      errors <- c(errors, paste("Cannot create OUTPUT_DIR:", OUTPUT_DIR))
    })
  }
  
  # Check EPA method is valid
  if (!EPA_METHOD %in% c(1, 2, 3)) {
    errors <- c(errors, "EPA_METHOD must be 1, 2, or 3")
  }
  
  # Check verbosity is in valid range
  if (!VERBOSITY %in% 0:4) {
    errors <- c(errors, "VERBOSITY must be between 0 and 4")
  }
  
  # Check statistical test is valid
  valid_tests <- c("t.test", "wilcox.test", "ks.test")
  if (!STATISTICAL_TEST %in% valid_tests) {
    errors <- c(errors, paste("STATISTICAL_TEST must be one of:", paste(valid_tests, collapse=", ")))
  }
  
  # Report results
  if (length(errors) == 0) {
    cat("✓ Configuration validation passed!\n")
    return(TRUE)
  } else {
    cat("✗ Configuration errors found:\n")
    for (err in errors) {
      cat("  - ", err, "\n", sep="")
    }
    return(FALSE)
  }
}

# ============================================================================
# INITIALIZATION (runs when config is sourced)
# ============================================================================

# Suppress package startup messages
suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
  library(stringr)
  library(purrr)
  library(tidyr)
})

# Print configuration summary
if (VERBOSITY > 0) {
  print_config()
}

# Validate configuration
if (!validate_config()) {
  stop("Configuration validation failed. Please review the errors above.")
}

# Set scientific notation globally if requested
if (!USE_SCIENTIFIC_NOTATION) {
  options(scipen = 999)
}

cat("✓ Configuration loaded successfully at", as.character(Sys.time()), "\n\n")

# ============================================================================
# END OF CONFIGURATION
# ============================================================================
