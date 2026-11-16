# 清空环境并设置工作目录
rm(list=ls())

# 加载必要的包
library(ggplot2)
library(readr)
library(forcats)

# 加载数据
plot_data <- read_csv("CC-application-ARG-LEFSE-Result.csv")

custom_colors <- c(
  "MAL" = "#58ae9a",
  "meat_type" = "#c9605f",  
  "dual_type" = "#646e9a", 
  "egg_type" = "#eab676" 
)


# 设因子顺序
group_order <- c("MAL", "meat_type", "dual_type", "egg_type")
plot_data$Group <- factor(plot_data$Group, levels = group_order)

plot_data <- plot_data %>%
  arrange(Group, desc(LDA)) %>%
  mutate(Taxa = fct_inorder(Taxa))

#画图
p <- ggplot(plot_data, aes(x = LDA, y = Taxa, fill = Group)) +
  geom_col(color = "white", linewidth = 0.5, width = 0.7) +
  scale_fill_manual(values = custom_colors) +
  scale_y_discrete(limits = rev(levels(plot_data$Taxa))) +  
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