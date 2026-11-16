rm(list = ls())

# 加载所需的库
library(readr)   
library(dplyr)   
library(tidyr)
library(ggplot2)

arg_breed_final <- read_csv("feces_ARG_breed.csv")

# 定义 Breed 的顺序
breed_order <- c(
  "LCW","CHP","LSD","ZSP","JRD","YXP","MWD","TWD","SPD","JYP","SXD","PTB"
)

# 定义 Species 的颜色映射
custom_colors <- c(
  "tet(M)" = "#D9D3E8",
  "fexA" = "#917bbd",
  "tet(O)" = "#c35171", 
  "lnuC" = "#e48fa7",
  "tet(W)" = "#aad5f8",  
  "tet(Q)" = "#5184b3",
  "tet(44)" = "#547295",
  "tetB(P)" = "#ebccb7", 
  "tet(45)" ="#e8b975",
  "tet(O/W/32/O)" = "#db8230", 
  "Other" = "#cfcfcf" 
)

arg_breed_final <- arg_breed_final %>%
  mutate(Breed = factor(Breed, levels = breed_order)) %>% 
  group_by(Breed) %>% # 
  arrange(Total_Abundance) %>% 
  ungroup() 

desired_ARG_type_order <- c(
  "Other",
  "tet(M)",
  "tet(O)",
  "tet(W)" ,
  "fexA",
  "lnuC",
  "tet(Q)",
  "tet(44)" ,
  "tetB(P)" , 
  "tet(45)" ,
  "tet(O/W/32/O)"
)

arg_breed_final$ARG_type <- factor(
  arg_breed_final$ARG_type,
  levels = desired_ARG_type_order
)



# 绘制百分比堆叠柱状图
p1 <- ggplot(data = arg_breed_final, aes(x = Breed, y = Total_Abundance, fill = ARG_type)) +
  geom_bar(stat = "identity", position = "fill") +
  scale_fill_manual(values = custom_colors) +
  theme_minimal() +
  labs(x = "Breed", y = "Total Abundance of ARGs", fill = "ARG type") +
  scale_y_continuous(labels = scales::percent_format()) + 
  theme(
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.text.x = element_text(angle = 45, hjust = 1, family = "Arial", face = "bold", size = 14),
    axis.title.x = element_text(family = "Arial", face = "bold", size = 14),
    axis.title.y = element_text(family = "Arial", face = "bold", size = 14),
    axis.text = element_text(family = "Arial", face = "bold", size = 14),
    legend.title = element_text(family = "Arial", face = "bold", size = 14),
    legend.text = element_text(family = "Arial", face = "bold", size = 12),
    plot.title = element_text(hjust = 0.5)
  ) +
  guides(fill = guide_legend(ncol = 1))

p1
