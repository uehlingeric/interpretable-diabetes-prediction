# Data Sources

## CDC BRFSS Diabetes Dataset

**Source**: Centers for Disease Control and Prevention (CDC) Behavioral Risk Factor Surveillance System

**Download**: Available from [CDC BRFSS](https://www.cdc.gov/brfss/). The dataset used here contains diabetes health indicator responses.

**Format**: CSV, ~250,000 rows, 21 features (demographics, health behaviors, health status)

**To obtain**:
1. Visit [CDC BRFSS data portal](https://www.cdc.gov/brfss/annual_data/annual_data.htm)
2. Download the SAS XPT file or use `scripts/download_cdc_data.py` to fetch processed CSV format
3. Place `cdc_dataset.csv` in this directory

## Kaggle Diabetes Dataset

**Source**: [Kaggle Diabetes Prediction Dataset](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset)

**Format**: CSV, ~100,000 rows, 8 features (age, gender, HbA1c, blood glucose, BMI, hypertension, heart disease, smoking status)

**License**: CC0 Public Domain

**To obtain**:
1. Register for a Kaggle account if needed
2. Download from [kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset)
3. Place `kaggle_dataset.csv` in this directory

## Processing Note

Both datasets are used as-is without modification. The target variable is `diabetes` (binary: 0 = no diabetes, 1 = diabetes or prediabetes). Both datasets are imbalanced (~20% positive class); SMOTE is applied during model training.

Data files are gitignored; they must be obtained separately to run the analysis.
