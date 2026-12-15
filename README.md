# Assignment4_IntroToR
- Programmer: Katie Hansen
- Programming Language: R
- R Version: 4.6.1
- Script Version: 1.0
- Submission Date: December 14, 2026

## Purpose
This R script analyzes a DNA sequence from the human chromosome 1 alternative assembly (chr1_GL383518v1_alt) downloaded from the UCSC Genome Browser. The program reads the DNA sequence, identifies nucleotides at specific positions, and generates the sequence's reverse complement. It also counts how many times each nucleotide (A, C, G, and T) appears in every 1,000-base section. These counts are organized into a data frame, and the total number of nucleotides in each section is calculated to identify any differences from the expected count of 1,000.

## Required Files
- chr1_GL383518v1_alt.fa.gz: A compressed FASTA file containing the human chromosome 1 alternative assembly DNA sequence.
- ReadMe.md: This file explains the script's purpose, required software, and instructions for running the program.
- You can download the DNA sequence from the UCSC Genome Browser (https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/).

## Required Software and Packages
- R: The programming language used to run the script.
-RStudio (optional): An application that makes it easier to write, edit, and run R code.
- Biostrings: An R package used to read DNA sequences, create reverse complements, and count nucleotides.
- BiocManager: A package used to install Biostrings.

## Instructions for Running the Script
- Step 1: Install R and RStudio
Download and install R from https://cran.r-project.org/. RStudio can also be installed if preferred.
- Step 2: Download the DNA sequence
Go to the UCSC Genome Browser and download: chr1_GL383518v1_alt.fa.gz
Save the file in the same folder as the R script.
- Step 3: Install and load Biostrings
Open R or RStudio and run:
> install.packages("BiocManager")
> BiocManager::install("Biostrings")
> library(Biostrings)
The installation commands only need to be run if the packages are not already installed.
- Step 4: Set the working directory
Set the working directory to the folder containing the R script and DNA sequence file.
In RStudio, select: Session > Set Working Directory > Choose Directory
- Step 5: Run the R script
Open chromosome1_analysis.R in RStudio and run the script.
- Step 6: View the results
The script will:
1. Read the chromosome 1 DNA sequence.
2. Print the 10th and 758th nucleotides.
3. Create the reverse complement of the DNA sequence.
4. Print the 79th nucleotide of the reverse complement.
5. Print nucleotides 500 through 800 of the reverse complement.
6. Count A, C, G, and T in each 1,000-base section.
7. Organize the nucleotide counts into a data frame.
8. Calculate the total nucleotide count for each kilobase.
9. Identify any sections where the total differs from 1,000.
The results can be viewed in the R console or RStudio Environment.

## Files and Objects Created
The script does not automatically save any new output files. Instead, it creates several objects in R that contain the results of the analysis.

- seq: Stores the original DNA sequence.
- rev_seq: Stores the reverse complement of the DNA sequence.
- dna: Stores the DNA sequence used for nucleotide counting.
- nucleotide_counts: A list containing the number of A, C, G, and T nucleotides in each kilobase.
- nucleotide_df: A data frame containing the nucleotide counts for each kilobase, along with the total count for each row.
These objects are stored in R's memory and can be viewed while the program is running.

## Expected Results
Each complete kilobase contains 1,000 nucleotides, so the expected sum of A, C, G, and T is 1,000 when all bases are identified. In my results, only one kilobase had a total that was different from 1,000. This section had a total of 439 nucleotides. The remaining kilobases had totals of 1,000.
