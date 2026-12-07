rm(list = ls())

# 加载所需包
library(readr)
library(ggplot2)


filtered_genus_KO_prevalence_long <- read_csv("filtered_genus_KO_prevalence_long.csv")
sig_df <- read_csv("sig_df.csv")

# 绘图
# 定义颜色
custom_colors <- c(
  "DAP-type genus from Bacteroidaceae" = "#c9605f",
  "Other DAP-type genus" = "#646e9a",
  "Lys-type genus" = "#eab676"
)

# 定义分组顺序
group_order <- c("DAP-type genus from Bacteroidaceae", 
                 "Other DAP-type genus", 
                 "Lys-type genus")

filtered_genus_KO_prevalence_long$group <- factor(
  filtered_genus_KO_prevalence_long$group, 
  levels = group_order
)

p <- ggplot(filtered_genus_KO_prevalence_long, aes(x = group, y = Prevalence)) +
  
  # 小提琴图
  geom_violin(aes(fill = group), 
              color = NA, alpha = 0.6, width = 0.5, 
              trim = TRUE, scale = "width") + 
  
  # 抖动点
  geom_point(aes(color = group, fill = group), 
             show.legend = FALSE, 
             position = position_jitter(seed = 123456, width = 0.2), 
             shape = 21, size = 1.5) +
  
  # 箱线图
  geom_boxplot(aes(fill = group), 
               width = 0.7, size = 0.6, fatten = 1, 
               alpha = 0.6, outlier.shape = NA) +  
  
  facet_wrap(~ Symbol_KO, scales = "free_y", ncol = 4) +
  
  geom_text(
    data = sig_df,
    aes(x = group1, y = y_position, label = significance),
    size = 6, vjust = 0, hjust = 0.5,
    inherit.aes = FALSE
  ) +
  
  geom_segment(
    data = sig_df,
    aes(x = as.numeric(group1), xend = as.numeric(group2),
        y = y_position - 0.02 * y_max, yend = y_position - 0.02 * y_max,
        group = Symbol_KO),
    inherit.aes = FALSE,
    color = "black",
    size = 0.4
  ) +
  geom_segment(
    data = sig_df,
    aes(x = as.numeric(group1), xend = as.numeric(group1),
        y = y_position - 0.02 * y_max, yend = y_position - 0.04 * y_max,
        group = Symbol_KO),
    inherit.aes = FALSE,
    color = "black",
    size = 0.4
  ) +
  geom_segment(
    data = sig_df,
    aes(x = as.numeric(group2), xend = as.numeric(group2),
        y = y_position - 0.02 * y_max, yend = y_position - 0.04 * y_max,
        group = Symbol_KO),
    inherit.aes = FALSE,
    color = "black",
    size = 0.4
  ) +
  
  scale_fill_manual(values = custom_colors) +
  scale_color_manual(values = custom_colors) +
  
  labs(x = "Genotype", y = "Prevalence of KO") +
  
  theme(
    panel.background = element_blank(),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.line.x = element_line(color = "black", size = 1),
    axis.line.y = element_line(color = "black", size = 1),
    axis.text.x = element_text(size = 10, family = "Arial", angle = 30, hjust = 1),
    axis.text.y = element_text(size = 12, family = "Arial"),
    axis.title.x = element_text(size = 14, family = "Arial", face = "bold"),
    axis.title.y = element_text(size = 14, family = "Arial", face = "bold"),
    strip.background = element_rect(fill = "lightblue", color = "black", size = 0.8),
    strip.text = element_text(size = 11, color = "black", face = "bold"),
    legend.position = "bottom",
    legend.title = element_text(size = 12, family = "Arial", face = "bold"),
    legend.text = element_text(size = 10, family = "Arial"),
    panel.spacing = unit(1.2, "lines"),
    plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm")
  ) +
  expand_limits(y = max(filtered_genus_KO_prevalence_long$Prevalence, na.rm = TRUE) * 1.4)

# 显示图形
print(p)


