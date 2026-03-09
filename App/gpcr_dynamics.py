import numpy as np
import pandas as pd
from sklearn.cluster import KMeans

def generate_gpcr_landscape():
    print("🧬 1. Math simulation of GPCR conformational landscape...")
    
    # Generate data for three states of GPCR 
    # Inactive state 
    inactive = np.random.multivariate_normal([2.0, -2.0], [[0.5, 0.1], [0.1, 0.5]], 300)
    
    # Active state (G-protein bound)
    active = np.random.multivariate_normal([-3.0, 3.0], [[0.8, -0.2], [-0.2, 0.6]], 200)
    
    # Intermediate state (Transition state)
    intermediate = np.random.multivariate_normal([-0.5, 0.5], [[1.5, 0.5], [0.5, 1.0]], 150)
    
    #  1 trajectory (650 frames)
    trajectory_pca = np.vstack((inactive, active, intermediate))  # Connecting all states into one trajectory
    
    print("State distribution:")
    kmeans = KMeans(n_clusters=3, random_state=42, n_init=10)
    clusters = kmeans.fit_predict(trajectory_pca) #fit_predict - machine learning clustering algorithm to identify clusters in data 
    
    print("Saving data for R...")
    # Collecting DataFrame
    df = pd.DataFrame({
        'PC1': trajectory_pca[:, 0],
        'PC2': trajectory_pca[:, 1],
        'ML_Cluster': clusters
    })
    
    df.to_csv("gpcr_md_ml_data.csv", index=False)
    print("Done")

if __name__ == "__main__":    #Run the code only if this file is executed as the main program, not when imported as a module
    # Seeds
    np.random.seed(42)
    generate_gpcr_landscape()