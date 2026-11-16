# 清空环境并设置工作目录
rm(list=ls())

# 加载必要的包
library(ggplot2)
library(readr)
library(dplyr)
library(forcats) 

# 加载数据
plot_data <- read_csv("LEfSe_plot_data.csv")

custom_colors <- c(
  "Stomach" = "#5E5094",
  "Small_intestine" = "#EFD19B",
  "Large_intestine" = "#DC9FC8",
  "Feces" = "#7fabc4"
)

# 设因子顺序
group_order <- c("Stomach", "Small_intestine", "Large_intestine", "Feces")
plot_data$Group <- factor(plot_data$Group, levels = group_order)

#排序
plot_data <- plot_data %>%
  arrange(desc(Group), LDA) %>% 
  mutate(Taxa = fct_inorder(Taxa))

#画图
p <- ggplot(plot_data, aes(x = LDA, y = Taxa, fill = Group)) +
  geom_col(color = "white", linewidth = 0.5, width = 0.7) +   
  scale_fill_manual(values = custom_colors) +
  labs(x = "LDA score", y = "ARG Types") +
  theme_bw() +
  theme(
    panel.border = element_blank(),
    axis.line = element_blank(),
    panel.grid.major.y = element_blank(),              
    panel.grid.minor.y = element_blank(),              
    panel.grid.major.x = element_line(color = "grey90"), 
    panel.grid.minor.x = element_blank(),              
    axis.title.x = element_text(size = 12),
    axis.text.x  = element_text(size = 10),
    axis.text.y  = element_text(size = 10)
  )

p
