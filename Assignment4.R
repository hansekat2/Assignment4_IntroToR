# load the DNA sequence
seq <- readDNAStringSet("chr1_GL383518v1_alt.fa.gz")

# print the 10th letter of this sequence
as.character(subseq(seq[[1]], start = 10, width = 1))

# print the 758th letter of this sequence
as.character(subseq(seq[[1]], start = 758, width = 1))

# create the reverse complement of the DNA sequence
rev_seq <- reverseComplement(seq)

# print the 79th letter of the reverse complement
as.character(subseq(rev_seq[[1]], start = 79, width = 1))

# print letters 500 through 800
as.character(subseq(rev_seq[[1]], start = 500, end = 800))

# extract the DNA sequence
dna <- seq[[1]]

# create an empty list to store nucleotide counts
nucleotide_counts <- list()

# loop through the sequence in sections of 1000 bases
for (i in seq(1, length(dna), by = 1000)) {

  # determine the ending position of each kilobase
  end <- min(i + 999, length(dna))

  # extract the current kilobase
  kb <- subseq(dna, start = i, end = end)

  # count the number of A, T, C, and G nucleotides
  counts <- alphabetFrequency(kb, baseOnly = TRUE)

  # store the counts in the list
  nucleotide_counts[[length(nucleotide_counts) + 1]] <- counts
}

# print the nucleotide counts for each kilobase
nucleotide_counts

# convert the list from Part 3 into a data frame
nucleotide_df <- as.data.frame(do.call(rbind, nucleotide_counts))

# keep only the four nucleotide columns (A, C, G, T)
nucleotide_df <- nucleotide_df[, c("A", "C", "G", "T")]

# display the first 6 rows of the data frame
head(nucleotide_df)

# display nucleotide counts for the first 1000 base pairs
nucleotide_df[1, ]

# repeat for every kilobase in the sequence
nucleotide_df

# each list is now stored as an individual row
nrow(nucleotide_df)

# calculate the sum of each row
nucleotide_df$Total <- rowSums(nucleotide_df)

# display the data frame with the totals
head(nucleotide_df)

# find rows where the total is not equal to 1000
nucleotide_df[nucleotide_df$Total != 1000, ]

# count how many rows do not equal 1000
sum(nucleotide_df$Total != 1000)

## The expected sum is is 1000 for each list because each kilobase contains 1000 nucleotides.
## There is only 1 list whose sums are not equal to 1000, it's sum is 439.
