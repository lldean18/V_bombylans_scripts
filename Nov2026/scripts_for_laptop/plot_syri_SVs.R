# Install once if needed:
# install.packages(c("tidyverse"))

library(tidyverse)

# Replace this with the path to your file
syri_file <- "MainBomb_vs_Bomb4_chr1_1-30Mb_alignment_syri.out"
syri_file <- "Bomb4_vs_Plum13_chr1_1-30Mb_alignment_syri.out"


# extract info for the plot name
input_name <- basename(syri_file)
plot_name <- paste(head(strsplit(input_name, "_")[[1]], 3), collapse = "_")

# Read as tab-separated data, without assuming a header row.
# SyRI records can have different numbers of columns, so fill missing fields.
syri <- read_tsv(
  syri_file,
  col_names = FALSE,
  comment = "#",
  na = c("", "NA"),
  show_col_types = FALSE
)

# Keep records with the reference coordinates and annotation type present.
variants <- syri %>%
  transmute(
    contig = as.character(X1),
    start  = as.numeric(X2),
    end    = as.numeric(X3),
    type   = as.character(X11)
  ) %>%
  filter(
    !is.na(contig), !is.na(start), !is.na(end),
    !is.na(type), type != ""
  ) %>%
  # Ensure coordinates are ordered, including for any reverse-spanning records.
  mutate(
    xmin = pmin(start, end),
    xmax = pmax(start, end)
  )

# Choose the reference contig to plot.
# This uses the first contig in the file; set it explicitly if you prefer,
# e.g. target_contig <- "chr1"
target_contig <- unique(variants$contig)[1]

plot_data <- variants %>%
  filter(contig == target_contig) %>%
  mutate(type = factor(type, levels = sort(unique(type))))

# Plot each variant type on its own row.
ggplot(plot_data) +
  geom_rect(
    aes(
      xmin = xmin,
      xmax = xmax,
      ymin = as.numeric(type) - 0.35,
      ymax = as.numeric(type) + 0.35,
      fill = type
    ),
    colour = NA
  ) +
  scale_y_continuous(
    breaks = seq_along(levels(plot_data$type)),
    labels = levels(plot_data$type),
    expand = expansion(add = 0.5)
  ) +
  scale_x_continuous(labels = scales::label_comma()) +
  labs(
    title = paste("SyRI variants on Chr 1 - ", plot_name),
    x = "Reference position (bp)",
    y = "Variant type",
    fill = "Variant type"
  ) +
  theme_minimal() +
  theme(
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank()
  )

# save the plot
ggsave(
  filename = paste0(plot_name, "_syri_SVs.png"),
  plot = last_plot(),
  width = 12,
  height = 6,
  dpi = 300
)
