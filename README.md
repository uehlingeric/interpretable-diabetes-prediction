# Interpretable Diabetes Prediction: A Multi-Dataset Analysis

This repository contains code and resources for interpretable machine learning models that predict diabetes risk based on patient health data. Unlike approaches that focus on testing many models to optimize results, this project focuses on evaluating consistent models across multiple datasets to understand how dataset composition affects model outcomes and key risk factors.

## 📋 Overview

Diabetes is a critical public health concern affecting approximately 14% of U.S. adults as of 2022, with its prevalence having doubled since 1990. This project aims to:

1. Analyze patterns in patient health data using machine learning to identify significant diabetes risk factors
2. Compare model performance across different datasets (CDC and Kaggle)
3. Develop interpretable models that healthcare professionals can understand and trust
4. Provide tools for personalized risk assessment and explanation

## 🔍 Key Features

- **Multi-Dataset Analysis**: Evaluates models on both CDC survey data and Kaggle EHR data
- **Tree-Based Models**: Implements decision tree, random forest, and XGBoost classifiers
- **Interpretability**: Uses SHAP (SHapley Additive exPlanations) values to explain model predictions
- **Healthcare Dashboard**: Patient-specific risk analysis with visualizations
- **What-If Analysis**: Tools to understand how changing specific factors affects diabetes risk

## 📊 Datasets

The project uses two main datasets:

1. **CDC Diabetes Health Indicators** - Responses from the CDC's annual Behavioral Risk Factor Surveillance System (BRFSS) telephone survey, containing 21 features with ~250,000 records
2. **Kaggle Diabetes Dataset** - Collection of Electronic Health Records (EHRs) with 8 features and 100,000 records

Both datasets are imbalanced, with approximately 20% positive diabetes cases. The project uses SMOTE (Synthetic Minority Over-sampling Technique) to address this imbalance.

## 📁 Repository Structure

```
├── data/                      # Dataset files
│   ├── cdc_dataset.csv        # CDC BRFSS survey data
│   └── kaggle_dataset.csv     # Kaggle EHR data
│
├── docs/                      # Documentation
│   ├── final_paper.pdf        # Research paper detailing methodology and results
│   ├── presentation.pdf       # Project presentation
│   └── proposal.pdf           # Initial project proposal
│
├── models/                    # Trained model files
│   ├── cdc_diabetes_*.pkl     # Models trained on CDC dataset
│   └── kaggle_diabetes_*.pkl  # Models trained on Kaggle dataset
│
├── notebooks/                 # Jupyter notebooks for analysis
│   ├── cdc.ipynb              # Analysis of CDC dataset
│   └── kaggle.ipynb           # Analysis of Kaggle dataset
│
├── scripts/                   # Python scripts
│   ├── download_cdc_data.py   # Script to download CDC data
│   └── utils.py               # Utility functions for preprocessing and modeling
│
├── .gitignore                 # Git ignore file
├── LICENSE.txt                # License file
├── README.md                  # Repository documentation
└── requirements.txt           # Python dependencies
```

## 🚀 Getting Started

### Prerequisites

- Python 3.9+
- Required packages: pandas, numpy, scikit-learn, matplotlib, seaborn, joblib, xgboost, imbalanced-learn, shap

### Installation

```bash
git clone https://github.com/uehlingeric/interpretable-diabetes-prediction.git
cd interpretable-diabetes-prediction

pip install -r requirements.txt
```


## 📈 Main Findings

1. **Model Performance**: XGBoost consistently outperformed random forest and decision tree models across both datasets
   - Kaggle dataset: 96% accuracy, 80% precision, 76% recall for diabetes prediction
   - CDC dataset: 85% accuracy, but lower precision and recall for diabetes cases

2. **Key Risk Factors by Dataset**:
   - **Kaggle dataset**: HbA1c level, blood glucose level, and age were the most important features
   - **CDC dataset**: General health, age, and BMI were the most significant predictors

3. **Dataset Impact**: Models performed significantly better on the Kaggle dataset with specific medical measurements compared to the CDC dataset with self-reported survey data

4. **Interpretability**: SHAP values provided clear explanations of model predictions, making the results accessible to healthcare professionals

## 🔧 Tools and Technologies

- **Languages**: Python
- **Libraries**: pandas, numpy, scikit-learn, matplotlib, seaborn, xgboost, shap
- **Machine Learning Models**: Decision Tree, Random Forest, XGBoost
- **Visualization**: matplotlib, seaborn
- **Interpretability**: SHAP (SHapley Additive exPlanations)


## 📄 License

This project is licensed under the terms of the [LICENSE.txt](LICENSE.txt) file.

## 📚 Authors

```
Gatne, V., Danh, N., Mauger, E., & Uehling, E. (2025). Interpretable Machine Learning for Diabetes Prediction: A Multi-Dataset Analysis. Virginia Tech, Blacksburg, United States.
```
