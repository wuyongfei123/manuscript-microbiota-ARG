rm(list = ls())

library(ggplot2)
library(dplyr)
library(readr)
library(ggh4x)

results <- read_csv("peptidoglycan_significant_KO_abundance.csv")

# 定义组顺序
group_order <- c("A/A", "G/A", "G/G")

# 定义颜色
custom_colors <- c(
  "G/G" = "#c9605f",  
  "G/A" = "#646e9a", 
  "A/A" = "#eab676"  
)

peptidoglycan_significant_KO_abundance$group <- factor(
  peptidoglycan_significant_KO_abundance$group, levels = group_order
)

# 绘图
p <- ggplot(peptidoglycan_significant_KO_abundance, aes(x = group, y = abundance)) +
  geom_violin(aes(fill = group), color = NA, alpha = 0.6, width = 0.5, trim = TRUE, scale = "width") + 
  geom_point(aes(color = group, fill = group), show.legend = FALSE, 
             position = position_jitter(seed = 123456, width = 0.2), 
             shape = 21, size = 1) +
  geom_boxplot(aes(fill = group), width = 0.7, size = 0.6, fatten = 1, 
               alpha = 0.6, outlier.shape = NA) +  
  facet_wrap(~ KEGG_info, scales = "free_y", ncol = 2) +
  
  scale_fill_manual(values = custom_colors) +
  scale_color_manual(values = custom_colors) +
  
  facetted_pos_scales(
    y = list(
      KEGG_info == "K02563|murG" ~ scale_y_continuous(limits = c(0, 400), expand = expansion(mult = c(0.05, 0.15))),
      KEGG_info == "K03814|mtgA" ~ scale_y_continuous(limits = c(0, 90), expand = expansion(mult = c(0.05, 0.15))),
      KEGG_info == "K06153|bacA" ~ scale_y_continuous(limits = c(0, 500), expand = expansion(mult = c(0.05, 0.15))),
      KEGG_info == "K07259|dacB" ~ scale_y_continuous(limits = c(0, 180), expand = expansion(mult = c(0.05, 0.15)))
    )
  ) +
  
  labs(x = "genotype", y = "Abundance of KO") +
  
  theme(
    panel.background = element_blank(),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.line.x = element_line(color = "black", size = 1),
    axis.line.y = element_line(color = "black", size = 1),
    plot.background = element_blank(),
    legend.position = "none",
    axis.text.x = element_text(size = 14, family = "Arial"),
    axis.text.y = element_text(size = 14, family = "Arial"),
    axis.title.x = element_text(size = 14, family = "Arial"),
    axis.title.y = element_text(size = 14, family = "Arial"),
    strip.background = element_rect(fill = "lightblue", color = "black", size = 0.8),
    strip.text = element_text(size = 12, color = "black"),
    panel.spacing = unit(1.5, "lines")
  )

p