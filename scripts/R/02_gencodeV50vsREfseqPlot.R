#combined visualization of refseq and gencodeV50 transcripts
library(ggplot2)
library(dplyr)
library(readr)
library(ggtranscript)

# GENCODE v50
gencode_tx <- read_tsv("tables/FXN_transcripts.tsv")
gencode_ex <- read_tsv("tables/FXN_exons.tsv")

# NCBI RefSeq
refseq_tx <- read_tsv("tables/FXN_RefSeq_transcripts.tsv")
refseq_ex <- read_tsv("tables/FXN_RefSeq_exons.tsv")

#combine both annotations in R
gencode_tx$annotation <- "GENCODE v50"
refseq_tx$annotation <- "NCBI RefSeq"

gencode_ex$annotation <- "GENCODE v50"
refseq_ex$annotation <- "NCBI RefSeq"

tx_all <- bind_rows(gencode_tx, refseq_tx)
ex_all <- bind_rows(gencode_ex, refseq_ex)

# Create unique labels
tx_all <- tx_all %>%
  mutate(plot_id = paste(annotation, transcript_id, sep = " | "))

ex_all <- ex_all %>%
  mutate(plot_id = paste(annotation, transcript_id, sep = " | "))

# Consistent transcript ordering
tx_all$plot_id <- factor(tx_all$plot_id,
                         levels = rev(tx_all$plot_id))

ex_all$plot_id <- factor(ex_all$plot_id,
                         levels = levels(tx_all$plot_id))


#combine visualization
p_compare <- ggplot() +
  
  # Overall transcript spans
  geom_range(
    data = tx_all,
    aes(
      xstart = start,
      xend = end,
      y = transcript_id 
    ),
    height = 0.15,
    colour = "grey50",
    linewidth = 0.4
  ) +
  
  # Individual exons
  geom_range(
    data = ex_all,
    aes(
      xstart = start,
      xend = end,
      y = transcript_id,
      fill = annotation
    ),
    height = 0.6,
    colour = NA
  ) +
  
  facet_grid(
    annotation ~ .,
    scales = "free_y",
    space = "free_y",
    labeller = label_wrap_gen(width = 10) 
  ) +
  
  scale_fill_manual(
    values = c(
      "GENCODE v50" = "#377EB8",
      "NCBI RefSeq" = "#E68632"
    )
  ) +
  
  labs(
    title = "FXN Transcript Annotation Comparison",
    subtitle = "GENCODE v50 vs NCBI RefSeq (GRCh38)",
    x = "Genomic position",
    y = "Transcript",
    fill = "Annotation"
  ) +
  
  theme_bw() +
  
  theme(
    axis.text.y = element_text(size = 7),
    strip.text.y = element_text(face = "bold"),
    plot.title = element_text(hjust = 0.5)
  )

p_compare

ggsave(
  "plots/FXN_GENCODE50_vs_RefSeq.png",
  p_compare,
  width = 15,
  height = 10,
  dpi = 300
)

