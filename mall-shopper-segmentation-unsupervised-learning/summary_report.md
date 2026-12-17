# Summary Report — Mall Shopper Profiling (Unsupervised Learning, Set B)

## Business problem and dataset
The retail operations team of a large Indian mall chain (Phoenix Marketcity / Nexus Malls style) wants to understand visitor spending behaviour so it can redesign store layouts, plan targeted promotions and personalise loyalty rewards. We used the Kaggle *Mall Customer Segmentation* dataset: 200 customers with Gender, Age, Annual Income (k$) and Spending Score (1–100). The data is clean (no missing values; 112 female, 88 male), so the challenge was algorithm tuning and business interpretation rather than data cleaning.

## Features: 2D versus 5D
Two experiments were run on standardised features. **Experiment A (2D)** used Annual Income and Spending Score. **Experiment B** used Age, Annual Income, Spending Score and encoded Gender (the exam calls it "5D" but lists four features). K-Means gave a Silhouette of **0.5547** for 2D versus **0.3144** for the multi-feature set, because Age and Gender do not form natural blobs. We therefore used the 2D set for the final comparison and deployment.

## Algorithm performance
All three algorithms were tuned: K-Means (elbow and silhouette both pointed to k = 5), Ward hierarchical clustering (dendrogram cut at distance 6.9 gave 5 clusters) and DBSCAN (k-NN distance plot, then an eps × min_samples grid). By raw internal metrics DBSCAN (eps 0.4, min_samples 10) ranked first (Silhouette 0.5972, Davies-Bouldin 0.4734, Calinski-Harabasz 263.6), ahead of K-Means (0.5547 / 0.5722 / 248.6) and Ward (0.5538 / 0.5779 / 244.4). However, DBSCAN flagged **25.5% of customers as noise, including 21 of the 23 Budget Shoppers**, so its score reflects the easy points it kept. It also cannot predict new customers. K-Means and Ward agree on 98% of customers, and K-Means was perfectly stable across five seeds. Business intuition matches the five visual groups seen in the scatter plot, so we selected **K-Means (k = 5)** for deployment.

## Shopper segments
- **Big Spenders (39):** high income (≈ 86.5 k$) and high spending (≈ 82); premium-brand customers.
- **Careful Spenders (35):** high income (≈ 88 k$) but low spending (≈ 17); the biggest untapped opportunity.
- **Mainstream Shoppers (81):** middle income and middle spending; the largest group and the core of mall traffic.
- **Young Aspirers (22):** low income (≈ 26 k$) but high spending (≈ 79), average age 25; trend-led, fast-fashion buyers.
- **Budget Shoppers (23):** low income and low spending, oldest group (average age 45); deal seekers.

## Next steps
First, gather richer behavioural data: purchase categories, footfall-sensor visit frequency and loyalty-app activity. Second, use semi-supervised methods once a few customers are labelled through surveys. Third, wrap the saved scaler and K-Means model in a real-time persona-tagging API inside the mall app, so each shopper receives relevant offers instantly.
