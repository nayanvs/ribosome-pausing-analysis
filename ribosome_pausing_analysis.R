#!/usr/bin/env Rscript

# ==============================================================================
# Ribo-seq E-P-A Site Filtering and Codon Binning 
#### METHOD 1: STOP CODON ENTERS PSITE (position <= orf_stop) RETIRED ON 2026/06/18)
#### METHOD 2: STOP CODON ENTERS PSITE (position <  orf_stop) RETIRED ON 2026/06/19)
#### METHOD 3: STOP CODON ENTERS PSITE (position <=  (orf_stop-3)) ACTIVATED ON 2026/06/19)
# ==============================================================================

suppressPackageStartupMessages({
	library(dplyr)
	library(readr)
	library(stringr)
	library(purrr)
	library(tidyr)
})

# ==============================================================================
# Path Configuration for RStudio Testing
# ==============================================================================
base_project_dir <- "/Data/nayan/Shortcut_Data/2022-11-09"

cat("Scanning for directories matching '*_3/sorfpsite' inside:", base_project_dir, "\n")

target_dirs <- Sys.glob(file.path(base_project_dir, "*_3", "sorfpsite"))

if (length(target_dirs) == 0) {
	stop("No directories matching '*_3/sorfpsite' were found. Check your 'base_project_dir' path.")
}

# Iterate over each found directory
for (dir_path in target_dirs) {
	cat("\n------------------------------------------------------------------------\n")
	cat("Processing directory:", dir_path, "\n")
	
	pos_files <- list.files(path = dir_path, pattern = "_pos\\.txt$", full.names = TRUE)
	
	if (length(pos_files) == 0) {
		cat("  No *_pos.txt files found here. Skipping.\n")
		next
	}
	
	for (pos_file in pos_files) {
		base_dir <- dirname(pos_file)
		file_name <- basename(pos_file)
		tx_id <- str_remove(file_name, "_pos\\.txt$")
		
		psite_file <- file.path(base_dir, paste0(tx_id, "_psite.txt"))
		
		if (!file.exists(psite_file)) {
			cat(sprintf("  Warning: Matching psite file not found for %s. Skipping.\n", tx_id))
			next
		}
		
		cat(sprintf("  Processing transcript: %s\n", tx_id))
		
		# Load Data
		pos_df <- read_tsv(
			pos_file, 
			col_names = c("transcript_id", "start", "stop", "transcript_length", "ORF_type", "mean_expression", "Ribosome_pausing_threshold"),
			col_types = "ciiicdd",
			show_col_types = FALSE
		)
		
		psite_df <- read_tsv(
			psite_file, 
			col_names = c("raw_id", "position", "nucleotide", "RPM"),
			col_types = "cicd",
			show_col_types = FALSE
		)
		
		# Loop over each ORF definition
		for (i in seq_len(nrow(pos_df))) {
			orf_info <- pos_df[i, ]
			
			orf_start <- orf_info$start
			orf_stop  <- orf_info$stop
			orf_type  <- orf_info$ORF_type
			threshold <- orf_info$Ribosome_pausing_threshold
			
			# Step 1: Process and collapse ALL codons in the ORF first
			all_codons <- psite_df %>% 
				filter(position >= orf_start & position <= (orf_stop-3)) %>%  # removed stop
				mutate(codon_idx = (position - orf_start) %/% 3 + 1) %>% 
				group_by(codon_idx) %>% 
				dplyr::summarize(
					codon_positions = paste(position, collapse = ","),
					codon_seq       = paste(nucleotide, collapse = ""),
					sum_RPM         = sum(RPM),
					max_RPM         = max(RPM),
					.groups = "drop"
				)
			
			if (nrow(all_codons) == 0) next
			
			# Step 2: Identify the qualifying P-site codons based on the threshold
			qualifying_p_sites <- all_codons %>% 
				filter(max_RPM >= threshold) %>% 
				select(
					p_codon_idx = codon_idx, 
					p_positions = codon_positions, 
					p_codon_seq = codon_seq, 
					p_sum_RPM   = sum_RPM, 
					p_max_RPM   = max_RPM
				)
			
			if (nrow(qualifying_p_sites) == 0) {
				cat(sprintf("    -> No codons met the threshold for %s\n", orf_type))
				next
			}
			
			# Step 3: Map adjacent E-site (upstream) and A-site (downstream) metrics via joins
			processed_epa_windows <- qualifying_p_sites %>% 
				# Find E site (p_codon_idx - 1)
				mutate(e_codon_idx = p_codon_idx - 1) %>% 
				left_join(
					all_codons %>% select(
						codon_idx, 
						e_positions = codon_positions, 
						e_codon_seq = codon_seq,
						e_sum_RPM   = sum_RPM,
						e_max_RPM   = max_RPM
					),
					by = c("e_codon_idx" = "codon_idx")
				) %>% 
				# Find A site (p_codon_idx + 1)
				mutate(a_codon_idx = p_codon_idx + 1) %>% 
				left_join(
					all_codons %>% select(
						codon_idx, 
						a_positions = codon_positions, 
						a_codon_seq = codon_seq,
						a_sum_RPM   = sum_RPM,
						a_max_RPM   = max_RPM
					),
					by = c("a_codon_idx" = "codon_idx")
				) %>% 
				# Construct metadata columns and organize output structure
				mutate(
					transcript_id = tx_id,
					start = orf_start,
					stop = orf_stop
				) %>% 
				select(
					transcript_id, start, stop,
					# E Site Metrics
					e_codon_idx, e_positions, e_codon_seq, e_sum_RPM, e_max_RPM,
					# P Site Metrics (Stalling Anchor)
					p_codon_idx, p_positions, p_codon_seq, p_sum_RPM, p_max_RPM,
					# A Site Metrics
					a_codon_idx, a_positions, a_codon_seq, a_sum_RPM, a_max_RPM
				)
			
			# Dynamic Subdirectory Creation by ORF Type
			orf_output_dir <- file.path(base_dir, orf_type)
			if (!dir.exists(orf_output_dir)) {
				dir.create(orf_output_dir, recursive = TRUE, showWarnings = FALSE)
			}
			
			# Save final EPA filtered file into the subdirectory
			output_filename <- file.path(orf_output_dir, sprintf("%s_%s_filtered_EPA_sites.txt", tx_id, orf_type))
			write_tsv(processed_epa_windows, output_filename)
		}
	}
}

cat("\nProcessing complete!\n")
