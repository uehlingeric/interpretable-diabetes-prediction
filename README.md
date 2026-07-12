# Interpretable Diabetes Prediction

Machine learning models for diabetes risk prediction trained on CDC and Kaggle datasets, with analysis of feature importance across dataset domains.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Python 3.10+](https://img.shields.io/badge/Python-3.10+-blue.svg)](#quickstart)

## Results

![Feature Importance](docs/assets/feature_importance.png)

XGBoost achieved 96% ROC AUC on the Kaggle dataset (100,000 samples, 8 medical features). On the CDC dataset (250,000 samples, 21 survey-based features), accuracy was 85% due to noisier self-reported data. Feature importance differed substantially between datasets: Kaggle relied on HbA1c and blood glucose, while CDC emphasized general health and BMI.

## Overview

Diabetes prevalence in the U.S. has doubled since 1990, now affecting ~14% of adults. This analysis trains decision tree, random forest, and XGBoost models on two datasets to understand how data source (medical records vs. survey responses) affects predictions and feature rankings. Both datasets are imbalanced (~20% positive class); SMOTE addresses this during training.

## Models & Performance

| Model | Kaggle ROC AUC | CDC Accuracy | Kaggle Accuracy |
|-------|---|---|---|
| Decision Tree | 0.88 | 78% | 80% |
| Random Forest | 0.92 | 82% | 87% |
| XGBoost | 0.96 | 85% | 92% |

## How It Works

1. **Data loading & exploration**: Load CDC BRFSS or Kaggle EHR datasets; profile feature distributions and class balance.
2. **Preprocessing**: Impute missing values (median for numeric, mode for categorical); scale numeric features; one-hot encode categoricals. Apply SMOTE to training set.
3. **Training**: Fit decision tree, random forest, and XGBoost classifiers. Evaluate on held-out test set using ROC AUC, precision, and recall.
4. **Analysis**: Rank features by importance; compare rankings across datasets and models to identify domain differences.

## Quickstart

```bash
git clone https://github.com/uehlingeric/interpretable-diabetes-prediction.git
cd interpretable-diabetes-prediction
uv sync
make setup
make test
```

Requires Python 3.10+. Run `uv run jupyter notebook notebooks/kaggle.ipynb` to explore the analysis.

## Usage

Load and preprocess data:
```python
from scripts.utils import load_dataset, build_preprocessing_pipeline
df = load_dataset("data/kaggle_dataset.csv", dataset_type="kaggle")
X, y = df.drop('diabetes', axis=1), df['diabetes']
```

Train a model:
```python
from sklearn.ensemble import RandomForestClassifier
model = RandomForestClassifier(n_estimators=200, random_state=42)
model.fit(X_train, y_train)
predictions = model.predict_proba(X_test)[:, 1]
```

Extract feature importance:
```python
import pandas as pd
importance = pd.DataFrame({
    'feature': X.columns,
    'importance': model.feature_importances_
}).sort_values('importance', ascending=False)
print(importance.head(10))
```

## Project Structure

```
data/               # CDC and Kaggle datasets (CSV)
docs/               # Research papers, presentations, visualizations
models/             # Trained model files (pickle) and metadata
notebooks/          # Jupyter notebooks for analysis
scripts/            # Utility functions and data download script
.gitignore          # Git configuration
LICENSE             # MIT license
Makefile            # Make targets for setup, test, lint
pyproject.toml      # uv project configuration
uv.lock             # Locked dependency versions
```

## Data

Both datasets are imbalanced classification tasks. CDC BRFSS contains ~250,000 survey responses with 21 features (demographics, behaviors, health status); Kaggle contains ~100,000 EHR records with 8 medical measurements. Neither dataset is included in the repo; to reproduce:

1. Download CDC data: `uv run python scripts/download_cdc_data.py`
2. Download Kaggle data from [kaggle.com/datasets](https://www.kaggle.com/) and place in `data/`

See `data/README.md` for detailed acquisition steps.

## Limitations

- SHAP value computation requires separate installation (`pip install shap`; currently incompatible with Python 3.13 due to numba/llvmlite constraints).
- CDC data is self-reported, introducing response bias and measurement error relative to clinical data.
- Models are not validated on external test sets; generalization beyond these datasets is unknown.
- No threshold optimization for specific clinical use cases (e.g., sensitivity vs. specificity trade-offs).

## License & Status

MIT © Eric Uehling. Built as a portfolio project; not accepting contributions.
