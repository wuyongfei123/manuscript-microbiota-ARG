rm(list=ls())

# 加载必要的包
library(ggplot2)
library(readr)

gut_ARG_data <- read_csv("gut_ARG_abundance.csv")
letter_df <- read_csv("letter_df.csv")

# 自定义x轴标签顺序
gut_order <- c("GS", "MS", "DC", "JC", "IC", "CC", "CR", "Feces")

# 将Breed列转换为因子并设定顺序
gut_ARG_data$gut_locations<- factor(gut_ARG_data$gut_locations, levels = gut_order)

#绘图
p <- ggplot(gut_ARG_data, aes(x = gut_locations, y = total_abundance)) +
  geom_violin(aes(fill = gut_locations), color = NA, alpha = 0.6, width = 0.5, trim = TRUE, scale = "width") + 
  geom_point(aes(color = gut_locations, fill = gut_locations), show.legend = FALSE, 
             position = position_jitter(seed = 123456, width = 0.2), shape = 21, size = 2) +
  geom_boxplot(aes(fill = gut_locations), width = 0.6, size = 1, fatten = 1, alpha = 0.6, outlier.shape = NA) + 
  scale_y_continuous(
    limits = c(0, max(gut_ARG_data$total_abundance) * 1.5), 
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c( "#EE7424", 
                                "#5E5094",
                                "#E86976",
                                "#EFD19B",
                                "#997942",
                                "#779A4F",
                                "#DC9FC8",
                                "#7fabc4")) +
  scale_color_manual(values = c(  "#EE7424", 
                                  "#5E5094",
                                  "#E86976",
                                  "#EFD19B",
                                  "#997942",
                                  "#779A4F",
                                  "#DC9FC8",
                                  "#7fabc4")) +
  labs(
    #title = "ARGs Abundance of different gut", 
    x = "Gut Location",
    y = "ARGs Abundance (GPM)"
  ) +
  geom_text(
    data = letter_df, 
    aes(
      x = gut_locations, 
      y = max(gut_ARG_data$total_abundance) * 1.3, 
      label = letter
    ), 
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
    axis.text.x = element_text(size = 16, family = "Arial"),  
    axis.text.y = element_text(size = 16, family = "Arial"), 
    axis.title.x = element_text(size = 16, family = "Arial"), 
    axis.title.y = element_text(size = 16, family = "Arial"), 
    plot.title = element_text(size = 16, family = "Arial", hjust = 0.5) 
  )

# 输出图形
p
