# 清空工作环境
rm(list = ls())

library(readr)
library(ggplot2)

gut_ARG_data <- read_csv("ARG_abundance_gut.csv")
letter_df    <- read_csv("letter_df.csv")

gut_order <- c("Stomach", "Small_intestine", "Large_intestine", "Feces")
gut_ARG_data$gut_locations <- factor(gut_ARG_data$gut_locations, levels = gut_order)
letter_df$gut_locations    <- factor(letter_df$gut_locations,    levels = gut_order)

p <- ggplot(gut_ARG_data, aes(x = gut_locations, y = total_abundance)) +
  geom_violin(aes(fill = gut_locations), color = NA, alpha = 0.6, width = 0.5, trim = TRUE, scale = "width") +
  geom_point(aes(color = gut_locations, fill = gut_locations), show.legend = FALSE,
             position = position_jitter(seed = 123456, width = 0.2), shape = 21, size = 2) +
  geom_boxplot(aes(fill = gut_locations), width = 0.6, size = 1, fatten = 1, alpha = 0.6, outlier.shape = NA) +
  scale_y_continuous(
    limits = c(0, max(gut_ARG_data$total_abundance) * 1.5),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c("#5E5094", "#EFD19B", "#DC9FC8", "#7fabc4")) +
  scale_color_manual(values = c("#5E5094", "#EFD19B", "#DC9FC8", "#7fabc4")) +
  labs(x = "Gut Location", y = "Total ARGs Abundance (GPM)") +
  geom_text(
    data = letter_df,
    aes(x = gut_locations, y = max(gut_ARG_data$total_abundance) * 1.3, label = letter),
    size = 6
  ) +
  theme(
    panel.background = element_blank(),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.line.x = element_line(color = "black", size = 1),
    axis.line.y = element_line(color = "black", size = 1),
    plot.background = element_blank(),
    legend.position = "none",
    axis.text.x = element_text(size = 16, family = "Arial", face = "bold"),
    axis.text.y = element_text(size = 16, family = "Arial", face = "bold"),
    axis.title.x = element_text(size = 16, family = "Arial", face = "bold"),
    axis.title.y = element_text(size = 16, family = "Arial", face = "bold"),
    plot.title = element_text(size = 16, family = "Arial", face = "bold", hjust = 0.5)
  )

p
