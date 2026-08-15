# Movie Rating Prediction — Multilinear Regression & Variable Importance

A data preparation and linear regression modeling project predicting movie ratings, with a focus on identifying which predictor variables matter most.

## Dataset

`simulated_movie_recommendation_dataset_600_records.xlsx` — 600 user movie-rating records with UserID, MovieID, Rating (1–5), Timestamp, Genres, and ReleaseYear.

## Project workflow

**1. Data loading and inspection**
Loaded the dataset and used `summary()` and `str()` to verify data types before any preparation.

**2. Data preparation**
- Converted `UserID`, `MovieID`, and `Genres` to categorical factor variables.
- Checked every column for missing values. Missing ratings were replaced with the column mean rather than dropped — since a rating is a genuinely missing piece of information (not a true absence, like a country having zero Olympic medals), mean imputation preserves the record instead of discarding usable data.
- Visualized ratings with a boxplot, then applied the IQR method (1.5× interquartile range) to identify and filter out outlier ratings.

**3. Train/validation split**
Partitioned the cleaned data into training and validation sets (70/30 in the data-prep stage, 80/20 in the modeling stage) using stratified sampling on the target variable.

**4. Modeling**
Built a linear regression model predicting `Rating` from `ReleaseYear` on the training data only.

**5. Variable importance**
Extracted model coefficients and ranked predictors by absolute t-value to identify which variables had the strongest, most statistically significant relationship with rating.

**6. Prediction and evaluation**
Generated predictions on the held-out validation set and evaluated model performance using MAE, MSE, and RMSE.

## Tools

R, caret, ggplot2, readxl

## Note on missing-value strategy

As with the related nonlinear modeling project on this same dataset, not every missing value should be handled the same way. A missing rating reflects genuinely unknown information and is reasonably imputed with the mean. This is different from a case like a country's Olympic medal count being NA because it genuinely won zero medals — there, replacing with 0 would be the correct choice, not imputing an average.
