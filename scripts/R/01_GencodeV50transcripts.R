install.packages(c("ggplot2", "dplyr", "readr"))
install.packages("readr")

renv::install(c("bioc::GenomicRanges", "bioc::GenomeInfoDb", "bioc::S4Vectors"))
renv::install("dzhang32/ggtranscript")


library(readr)
library(magrittr)
library(ggplot2)
library(ggtranscript)


transcripts <- read_tsv("tables/FXN_transcripts.tsv")
exons <- read_tsv("tables/FXN_exons.tsv")


#visualize  transcript information
p <- ggplot() +
  
  geom_range(
    data = transcripts,
    aes(
      xstart = start,
      xend = end,
      y = transcript_id
    ),
    linewidth = 0.5,
    color = "grey50"
  ) +
  
  geom_range(
    data = exons,
    aes(
      xstart = start,
      xend = end,
      y = transcript_id,
      fill = transcript_type
    ),
    height = 0.6,
    colour = NA
  ) +
  
  theme_bw() +
  
  theme(
    axis.text.y = element_text(size = 7),
    plot.title = element_text(hjust = 0.5)
  )

p

ggsave(
  "plots/FXN_GENCODE_v50_transcripts.png",
  plot = p,
  width = 14,
  height = 9,
  dpi = 300
)

