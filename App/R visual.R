# 1. Importing ggplot2 and viridis 
if(!require(ggplot2)) install.packages("ggplot2")
if(!require(viridis)) install.packages("viridis")

library(ggplot2)
library(viridis)

# 2. read data from python 
df <- read.csv("gpcr_md_ml_data.csv")

# 3. Transforming numbers into clusters | as.factor - defying numbers as independent categories 
df$ML_Cluster <- as.factor(df$ML_Cluster)

# 4. Draving 
p <- ggplot(df, aes(x = PC1, y = PC2)) +
  
  stat_density_2d(aes(fill = after_stat(density)), geom = "raster", contour = FALSE) +
  geom_density_2d(color = "white", alpha = 0.3) +
  geom_point(aes(color = ML_Cluster), size = 2.5, alpha = 0.8) +
  
  scale_fill_viridis(option = "magma", name = "Density\n(Lower Energy)") +
  scale_color_manual(values = c("#00FF00", "#00BFFF", "#FF1493"), 
                     labels = c("Inactive", "Intermediate", "Active"),
                     name = "ML State") +
  
  labs(
    title = "GPCR Conformational Free Energy Landscape",
    subtitle = "PCA Projection & K-Means Clustering",
    x = "Principal Component 1 (PC1)",
    y = "Principal Component 2 (PC2)"
  ) +
  
  theme_minimal() +
  theme(
    text = element_text(size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5)
  )

# 5. Output and save
print(p)
ggsave("gpcr_landscape_high_res.png", plot = p, width = 10, height = 8, dpi = 300)