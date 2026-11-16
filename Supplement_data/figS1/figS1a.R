#清理环境
rm(list=ls())

#加载R包
library(dplyr)
library(tidyr)
library(ggplot2)
library(tibble)
library(ggtree)
library(ggtreeExtra)
library(ggnewscale)
library(readr)
library(ape)
is.waive <- function(x) inherits(x, "waiver")

#读取数据
genus_phylum          <- read_csv("genus_Phylum.csv")
filter_orf_count      <- read_csv("filter_orf_count.csv")
genus_total_ARG_count <- read_csv("genus_total_ARG_count.csv")
filter_ARG_Drug_class <- read_csv("filter_ARG_Drug_class.csv")
genus_phylum_sorted   <- read_csv("genus_Phylum_sorted.csv")
pull(label)

# 因子顺序 
genus_total_ARG_count$label <- factor(genus_total_ARG_count$label, levels = genus_phylum_sorted)
filter_ARG_Drug_class$genus_without_unknown <- factor(filter_ARG_Drug_class$genus_without_unknown, levels = genus_phylum_sorted)
genus_phylum$label <- factor(genus_phylum$label, levels = genus_phylum_sorted)

# 绘图
star_tree <- stree(n = length(genus_phylum_sorted), tip.label = genus_phylum_sorted, type = "star")

p <- ggtree(star_tree, layout = "fan", open.angle = 5, size = 0) + 
  theme(legend.position = "right",
        text = element_text(family = "Arial"),
        legend.text = element_text(family = "Arial"),
        legend.title = element_text(family = "Arial", face = "bold"))

p1 <- p %<+% genus_phylum +
  geom_tippoint(aes(color = Phylum), size = 5, alpha = 0.8) +
  geom_tiplab(aes(label = label), size = 4, offset = -0.02, hjust = -0.2,
              family = "Arial", face = "bold", color = "black", align = TRUE) +
  scale_color_manual(
    name = "Phylum",
    values = c(
      "p_Actinobacteria" = "#b3c38a",
      "p_Firmicutes" = "#82A6C1",
      "p_Bacteroidetes" = "#ed8687",
      "p_Proteobacteria" = "#efa484",
      "p_Deferribacteres" = "#E8E49F",
      "p_Fusobacteria" = "#85b8bb",
      "p_Verrucomicrobia" = "#b7a8cf",
      "p_Spirochaetes" = "#b6766c",
      "p_Thermodesulfobacteriota" = "#74352c",
      "p_Lentisphaerae" = "#c68dc0"
    ),
    na.value = "gray",
    guide = guide_legend(ncol = 1, keywidth = 0.8, keyheight = 0.8,
                         title.position = "top", title.hjust = 0,
                         title.theme = element_text(family = "Arial", face = "bold", size = 10),
                         label.theme = element_text(family = "Arial", size = 8),
                         order = 4)
  ) +
  new_scale_fill()

p2 <- p1 +
  geom_fruit(data = filter_orf_count, geom = geom_tile,
             mapping = aes(y = genus_without_unknown, fill = count),
             width = 0.08, offset = -0.07, color = "white", size = 0.2) +
  scale_fill_gradientn(
    name = "ARGs Count",
    colours = c("#ffffc1", "#fde18d", "#a8d969", "#19974e", "#f26d43", "#d53127"),
    na.value = "gray",
    guide = guide_colorbar(title.position = "top", title.hjust = 0,
                           barwidth = unit(5, "mm"), barheight = unit(20, "mm"),
                           direction = "vertical",
                           label.theme = element_text(family = "Arial", size = 8, vjust = 0.5),
                           title.theme = element_text(family = "Arial", face = "bold", size = 10))
  ) +
  new_scale_fill()

p3 <- p2 +
  geom_fruit(data = genus_total_ARG_count, geom = geom_tile,
             mapping = aes(y = label, fill = Total_ARGs),
             width = 0.08, offset = -0.07, color = "white", size = 0.2) +
  scale_fill_gradientn(
    name = "ARGs Type Count",
    colours = c("#eaeff6", "#98cadd", "#61aacf", "#e3b3bb", "#c47b91", "#8f476d"),
    values = scales::rescale(c(0, 10, 20, 30, 40, 50)),
    breaks = c(0, 10, 20, 30, 40, 50),
    limits = c(min(genus_total_ARG_count$Total_ARGs), max(genus_total_ARG_count$Total_ARGs)),
    na.value = "gray",
    guide = guide_colorbar(title.position = "top", title.hjust = 0,
                           barwidth = unit(5, "mm"), barheight = unit(20, "mm"),
                           direction = "vertical",
                           label.theme = element_text(family = "Arial", size = 8),
                           title.theme = element_text(family = "Arial", face = "bold", size = 10))
  ) +
  new_scale_fill()

drug_class_order <- c(
  "tetracycline",
  "lincosamide",
  "multidrug",
  "phenicol",
  "aminoglycoside",
  "nitroimidazole",
  "sulfonamide",
  "Other",
  "diaminopyrimidine",
  "macrolide"
)

drug_class_colors <- c(
  "tetracycline" = "#9EC9EB", "lincosamide" = "#89D1CE", "multidrug" = "#D8C4E9",
  "phenicol" = "#dc9fa9", "aminoglycoside" = "#ACD68E", "nitroimidazole" = "#DC9FC8",
  "sulfonamide" = "#C1E7BD", "Other" = "#B0ACAB", "diaminopyrimidine" = "#FCE693",
  "macrolide" = "#8DA0CB"
)

filter_ARG_Drug_class$Drug_Class <- factor(filter_ARG_Drug_class$Drug_Class, levels = drug_class_order)

p4 <- p3 +
  geom_fruit(
    data = filter_ARG_Drug_class, geom = geom_point,
    mapping = aes(y = genus_without_unknown, x = Drug_Class, size = count, fill = Drug_Class),
    shape = 21, color = "black", stroke = 0.2, pwidth = 0.21, offset = -0.14,
    axis.params = list(axis = "x", text.angle = 90, text.size = 0)
  ) +
  scale_fill_manual(
    name = "Drug Class", values = drug_class_colors, breaks = drug_class_order,
    guide = guide_legend(ncol = 2, keywidth = unit(0.4, "cm"), keyheight = unit(0.4, "cm"),
                         override.aes = list(size = 3), order = 1,
                         label.theme = element_text(family = "Arial", size = 8),
                         title.theme = element_text(family = "Arial", face = "bold", size = 10))
  ) +
  scale_size_continuous(
    name = "Drug Class Count", range = c(1, 8),
    breaks = c(1, 100, 500, 1000, 5000, 10000, 15000),
    guide = guide_legend(override.aes = list(fill = "gray70", color = "black"), order = 2,
                         label.theme = element_text(family = "Arial", size = 8),
                         title.theme = element_text(family = "Arial", face = "bold", size = 10))
  ) +
  theme(legend.position = "right", legend.box = "vertical",
        legend.spacing.y = unit(0.1, "cm"),
        legend.title = element_text(family = "Arial", face = "bold", size = 10),
        legend.text = element_text(family = "Arial", size = 8),
        axis.text.x = element_blank(), axis.ticks.x = element_blank(), axis.title.x = element_blank())

p4
