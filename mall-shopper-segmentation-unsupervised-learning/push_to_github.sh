#!/usr/bin/env bash
# Run this inside the project folder AFTER creating an EMPTY public repo on GitHub named:
#   mall-shopper-segmentation-unsupervised-learning
set -e
GITHUB_USER="meet6949"
REPO="mall-shopper-segmentation-unsupervised-learning"

git init
git branch -M main
git add Mall_Customers.csv requirements.txt
git commit -m "Add dataset and requirements"
git add MallShopperSegmentation_UnsupervisedLearning.ipynb
git commit -m "Add fully executed clustering notebook (EDA, K-Means, Hierarchical, DBSCAN)"
git add mall_scaler.pkl mall_segmentation_model.pkl persona_map.json mall_clusters_interactive.html
git commit -m "Add saved scaler, K-Means model, persona map and interactive plot"
git add images summary_report.md README.md .gitignore push_to_github.sh
git commit -m "Add screenshots, summary report and README"
git remote add origin "https://github.com/${GITHUB_USER}/${REPO}.git"
git push -u origin main
echo "Pushed! Open https://github.com/${GITHUB_USER}/${REPO}"
