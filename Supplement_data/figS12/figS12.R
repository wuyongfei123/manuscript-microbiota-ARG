# 清空工作环境
rm(list = ls())


library(ggplot2)
library(ggrepel)
library(readr)

ARG_kw_presence <- read_csv("ARG_kw_presence.csv")

my_shapes <- c(
  "Phocaeicola only" = 16, 
  "Streptococcus only" = 15, 
  "both" = 17
)


my_colors <- c(
  "Phocaeicola only" = "#c2294a", 
  "Streptococcus only" = "#82baab", 
  "both" = "#3d73b2")

  p <- ggplot(ARG_kw_presence, aes(
  x = presence_rate, 
  y = -log10(p), 
  shape = genus_category, 
  color = genus_category
)) +
  geom_point(size = 3, alpha = 0.8) +
  geom_hline(yintercept = -log10(0.05), linetype = "solid", color = "grey50") +
  geom_text_repel(
    data = subset(ARG_kw_presence, -log10(p) > 1.3 & presence_rate > 0.5),
    aes(label = ARG_type), 
    size = 3.5,
    box.padding = 0.5,
    point.padding = 0.3,
    max.overlaps = 20,
    show.legend = FALSE 
  ) +
  scale_shape_manual(values = my_shapes) +
  scale_color_manual(values = my_colors) +
  labs(
    x = "The Presence rate in SRD CC sample",
    y = expression(-log[10](italic(p))),
    shape = "Genus Category",
    color = "Genus Category"
  ) +
  theme_bw() +
  theme(
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.text = element_text(size = 11, color = "black"),
    axis.title = element_text(size = 12, color = "black"),
    legend.position = "right", 
    legend.text = element_text(size = 10)
  )

# 显示图片
p