rm(list = ls())

library(readr)
library(ggplot2)
library(dplyr)
library(scales)  # 用于百分比格式
library(ggforce)

Drug_class_abundance <- read_csv("Drug_ARGs_abundance.csv")
Drug_class_count <- read_csv("Drug_ARGs_number.csv")

#丰度
# 计算百分比
Drug_class_abundance$percentage <- Drug_class_abundance$total_abundance / sum(Drug_class_abundance$total_abundance) * 100

# 设置 Drug_ARGs 为因子并排序
Drug_class_abundance$Drug_Class <- factor(Drug_class_abundance$Drug_Class, levels = unique(Drug_class_abundance$Drug_Class))

# 定义固定颜色
colors <- c(
  "tetracycline" = "#9EC9EB",
  "lincosamide" = "#89D1CE" ,
  "multidrug" = "#D8C4E9", 
  "phenicol" =  "#dc9fa9",
  "aminoglycoside" ="#ACD68E",
  "nitroimidazole" = "#DC9FC8",
  "sulfonamide" = "#C1E7BD",
  "Others" = "#B0ACAB",
  "diaminopyrimidine" = "#FCE693",
  "macrolide" =  "#8DA0CB"
)



p1 <- ggplot() + 
  theme(
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.ticks = element_blank(),
    axis.text = element_blank(),
    panel.border = element_blank(),
    panel.background = element_blank(),
    legend.position = "right",  
    legend.title = element_text(
      family = "Arial", 
      face = "bold", 
      size = 12
    ),
    legend.text = element_text(
      family = "Arial", 
      size = 10
    )
  ) +
  labs(fill = "ARG Drug Class") +
  xlab("") + ylab('') +
  scale_fill_manual(values = colors) +
  geom_arc_bar(
    data = Drug_class_abundance,
    stat = "pie",
    aes(
      x0 = 0, y0 = 0, 
      r0 = 1, r = 2, 
      amount = percentage,
      fill = Drug_Class
    )
  ) +
  guides(fill = guide_legend(ncol = 1, byrow = TRUE))  # 分两行显示

p1




#数目
# 计算百分比
Drug_class_count$percentage <- Drug_class_count$Count / sum(Drug_class_count$Count) * 100

# 设置 Drug_ARGs 为因子并排序
Drug_class_count$Drug_Class <- factor(Drug_class_count$Drug_Class, levels = unique(Drug_class_count$Drug_Class))

# 定义固定颜色
colors <- c(
  "tetracycline" = "#9EC9EB",
  "lincosamide" = "#89D1CE" ,
  "multidrug" = "#D8C4E9", 
  "phenicol" =  "#dc9fa9",
  "aminoglycoside" ="#ACD68E",
  "nitroimidazole" = "#DC9FC8",
  "sulfonamide" = "#C1E7BD",
  "Others" = "#B0ACAB",
  "diaminopyrimidine" = "#FCE693",
  "macrolide" =  "#8DA0CB"
)

p2 <- ggplot() + 
  theme(
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.ticks = element_blank(),
    axis.text = element_blank(),
    panel.border = element_blank(),
    panel.background = element_blank(),
    legend.position = "right",  
    legend.title = element_text(
      family = "Arial", 
      face = "bold", 
      size = 12
    ),
    legend.text = element_text(
      family = "Arial", 
      size = 10
    )
  ) +
  labs(fill = "ARG Drug Class") +
  xlab("") + ylab('') +
  scale_fill_manual(values = colors) +
  geom_arc_bar(
    data = Drug_class_count,
    stat = "pie",
    aes(
      x0 = 0, y0 = 0, 
      r0 = 1, r = 2, 
      amount = percentage,
      fill = Drug_Class
    )
  ) +
  guides(fill = guide_legend(ncol = 1, byrow = TRUE))  

p2

