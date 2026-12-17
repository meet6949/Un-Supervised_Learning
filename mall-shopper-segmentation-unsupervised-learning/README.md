<div align="center">

# 🛍️ Mall Shopper Profiling — Unsupervised Learning

**K-Means • Agglomerative Hierarchical Clustering • DBSCAN**

![Python](https://img.shields.io/badge/Python-3.10+-blue?logo=python&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-clustering-orange?logo=scikit-learn&logoColor=white)
![Status](https://img.shields.io/badge/Notebook-fully%20executed-brightgreen)

*Red & White Skill Education — Practical Exam, Unsupervised Learning (Set B)*

</div>

---

## 📌 Project Overview
A retail-analytics project for an Indian mall chain (Phoenix Marketcity / Nexus Malls style). Using the **Mall Customer Segmentation** data (200 customers), the notebook explores the data, engineers features, applies **all three clustering algorithms** and turns the clusters into **retail personas and strategies** for store layout, promotions and loyalty rewards.

- **Dataset:** [Mall Customer Segmentation Data (Kaggle)](https://www.kaggle.com/datasets/vjchoudhary7/customer-segmentation-tutorial-in-python) — a copy is included as `Mall_Customers.csv`
- **Goal:** cluster shoppers by income and spending behaviour to find distinct personas

## 🏆 Key Results (2D features: Annual Income + Spending Score)

| Algorithm | Hyperparameters | Clusters | Silhouette ↑ | Davies-Bouldin ↓ | Calinski-Harabasz ↑ | Noise |
|---|---|---|---|---|---|---|
| **K-Means** *(deployed)* | k = 5 | 5 | 0.5547 | 0.5722 | 248.6 | 0% |
| Agglomerative | Ward, 5 clusters | 5 | 0.5538 | 0.5779 | 244.4 | 0% |
| DBSCAN | eps = 0.4, min_samples = 10 | 4 | 0.5972* | 0.4734* | 263.6* | 25.5% |

\* DBSCAN metrics are computed on non-noise points only; it labelled 21 of 23 Budget Shoppers as noise and has no `predict()`, so **K-Means** is used for deployment.  
K-Means vs Ward agreement: **98%** · K-Means stability over 5 seeds: **0.5547 ± 0.0000** · 2D vs multi-feature K-Means silhouette: **0.5547 vs 0.3144**.

## 🖼️ Screenshots

| Income vs Spending (raw) | K-Means clusters |
|---|---|
| ![Raw scatter](images/04_income_vs_spending.png) | ![K-Means](images/09_kmeans_2d_clusters.png) |

| Elbow + Silhouette | Dendrogram (cut line) |
|---|---|
| ![Elbow](images/08_elbow_silhouette.png) | ![Dendrogram](images/13_dendrogram_truncated.png) |

| k-NN distance plot | DBSCAN grid heatmap |
|---|---|
| ![kNN](images/15_knn_distance_plot.png) | ![Grid](images/16_dbscan_grid_heatmap.png) |

![DBSCAN clusters](images/17_dbscan_clusters.png)

## 👥 Shopper Personas (K-Means, k = 5)

| Persona | Customers | Profile | Strategy |
|---|---|---|---|
| **Big Spenders** | 39 | Income ≈ 86.5 k$, spending ≈ 82, age ≈ 33 | Premium lounge with luxury pop-ups near the food court |
| **Careful Spenders** | 35 | Income ≈ 88 k$, spending ≈ 17, age ≈ 41 | Personalised spend-and-get vouchers, family events |
| **Mainstream Shoppers** | 81 | Income ≈ 55 k$, spending ≈ 50, age ≈ 43 | Mid-range anchor brands, seasonal sale festivals |
| **Young Aspirers** | 22 | Income ≈ 26 k$, spending ≈ 79, age ≈ 25 | Fast-fashion / cafe zone, student-ID discounts |
| **Budget Shoppers** | 23 | Income ≈ 26 k$, spending ≈ 21, age ≈ 45 | Value stores near entrances, ₹50-off app coupons |

## ⚙️ Setup & How to Run

```bash
# 1. clone the repository
git clone https://github.com/meet6949/mall-shopper-segmentation-unsupervised-learning.git
cd mall-shopper-segmentation-unsupervised-learning

# 2. install dependencies
pip install -r requirements.txt

# 3. open and run the notebook top-to-bottom
jupyter notebook MallShopperSegmentation_UnsupervisedLearning.ipynb
```

**Classify a new shopper** (after running the notebook, or using the saved files):

```python
import joblib, json, pandas as pd
scaler = joblib.load('mall_scaler.pkl')
model = joblib.load('mall_segmentation_model.pkl')
persona_map = {int(k): v for k, v in json.load(open('persona_map.json')).items()}

point = pd.DataFrame([[30, 85]], columns=['AnnualIncome', 'SpendingScore'])
cluster = int(model.predict(scaler.transform(point))[0])
print(cluster, persona_map[cluster])      # -> Young Aspirers
```

## 📁 Repository Structure

```
├── MallShopperSegmentation_UnsupervisedLearning.ipynb   # fully executed notebook
├── Mall_Customers.csv                                   # dataset
├── mall_scaler.pkl                                      # saved StandardScaler
├── mall_segmentation_model.pkl                          # saved K-Means model
├── persona_map.json                                     # cluster id -> persona
├── mall_clusters_interactive.html                       # interactive Plotly chart
├── summary_report.md                                    # ~450-word report
├── requirements.txt
├── images/                                              # screenshots used above
└── README.md
```

## 🎥 Video

https://drive.google.com/file/d/1OLVfU67MXuEH9maN3hwSOmdd91XSoPyp/view?usp=sharing

## 👤 Author
**Meet** — GitHub: [@meet6949](https://github.com/meet6949)
