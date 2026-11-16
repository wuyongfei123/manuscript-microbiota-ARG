# 准备工作环境
rm(list = ls())

# 加载R包
library(ggplot2)   
library(dplyr)     
library(readr)
library(multcompView)


#CC
CC_data <- read_csv("CC_between_within_breed.csv")
letter_df <- read_csv("CC_letter_df.csv")

group_order <- c("within_breed","between_breed")


CC_data$GroupType<- factor(CC_data$GroupType, levels = group_order)
letter_df$GroupType <- factor(letter_df$GroupType, levels = group_order) 

p1 <- ggplot(CC_data, aes(x = GroupType, y = Distance, fill = GroupType)) +
  geom_boxplot(width = 0.6, outlier.shape = 21) +
  scale_fill_manual(values = c("#b7dbe3", "#f5e09b")) +
  labs(y = "Distance (Bray-Curtis)") +
  geom_text(data = letter_df, 
            aes(x = GroupType, 
                y = 1.1, 
                label = letter), 
            size = 6, family = "Arial") + 
  theme_bw(base_size = 16) +  
  scale_y_continuous(
    limits = c(0, 1.2),           
    breaks = c(0, 0.3, 0.6, 0.9,1.2), 
    expand = c(0, 0)              
  ) +
  theme(
    text = element_text(family = "Arial"),
    plot.title = element_text(hjust = 0.5, size = 18),
    axis.title = element_text(size = 16),
    axis.text = element_text(size = 14),
    axis.text.x = element_text(hjust = 1),
    legend.position = "none",
    panel.grid = element_blank()
  )

p1


##Feces
# 准备工作环境
rm(list = ls())

# 加载R包
library(ggplot2)   
library(dplyr)     
library(readr)
library(multcompView)

feces_data <- read_csv("feces_between_within_breed.csv")
letter_df <- read_csv("feces_letter_df.csv")

group_order <- c("within_breed","between_breed")


feces_data$GroupType<- factor(feces_data$GroupType, levels = group_order)
letter_df$GroupType <- factor(letter_df$GroupType, levels = group_order) 

p2 <- ggplot(feces_data, aes(x = GroupType, y = Distance, fill = GroupType)) +
  geom_boxplot(width = 0.6, outlier.shape = 21) +
  scale_fill_manual(values = c("#b7dbe3", "#f5e09b")) +
  labs(y = "Distance (Bray-Curtis)") +
  geom_text(data = letter_df, 
            aes(x = GroupType, 
                y = 1.1,  
                label = letter), 
            size = 6, family = "Arial") + 
  theme_bw(base_size = 16) +  
  scale_y_continuous(
    limits = c(0, 1.2),            
    breaks = c(0, 0.3, 0.6, 0.9,1.2),  
    expand = c(0, 0)              
  ) +
  theme(
    text = element_text(family = "Arial"),
    plot.title = element_text(hjust = 0.5, size = 18),
    axis.title = element_text(size = 16),
    axis.text = element_text(size = 14),
    axis.text.x = element_text(hjust = 1),
    legend.position = "none",
    panel.grid = element_blank()
  )

p2

