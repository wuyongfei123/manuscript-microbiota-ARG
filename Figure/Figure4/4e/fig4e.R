rm(list = ls())

# 加载所需的库
library(readr)   
library(dplyr)   
library(tidyr)
library(ggplot2)

arg_breed_ARG_sum <- read_csv("CC_ARG_breed.csv")

# 定义 Breed 的顺序
breed_order <- c(
  "MAL", "CVD", "MSD", "PKD","LAD", "SRD",  "SXD"
)

custom_colors <- c(
  "lnuC" = "#e48fa7", 
  "npmA" = "#efb4ad",
  "tet(44)" = "#547295",
  "ErmF" = "#dae8f8",
  "nimA" = "#82baab",
  "tet(32)" = "#cee4de",
  "poxtA" = "#d9cf99",
  "cfrE" = "#f0ecd7",
  "tet(O)" = "#c35171", 
  "tet(W)" = "#aad5f8",  
  "tet(Q)" = "#5184b3",
  "Other" = "#cfcfcf" 
)

arg_breed_final <- arg_breed_final %>%
  mutate(Breed = factor(Breed, levels = breed_order)) %>% 
  group_by(Breed) %>% 
  arrange(Total_Abundance) %>% 
  ungroup() 


desired_ARG_type_order <- c(
  "Other",
  "cfrE" ,
  "npmA",
  "nimA" ,
  "tet(32)",
  "poxtA" ,
  "lnuC", 
  "tet(O)", 
  "ErmF" ,
  "tet(W)",  
  "tet(Q)",
  "tet(44)"
)

arg_breed_final$ARG_type <- factor(
  arg_breed_final$ARG_type,
  levels = desired_ARG_type_order
)


p2 <- ggplot(data = arg_breed_final, aes(x = Breed, y = Total_Abundance, fill = ARG_type)) +
  geom_bar(stat = "identity", position = "fill") +
  scale_fill_manual(values = custom_colors) +
  scale_y_continuous(labels = scales::percent_format()) + 
  theme_minimal() +
  labs(x = "Breed", y = "Total Abundance of ARGs", fill = "ARG type") +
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

p2
