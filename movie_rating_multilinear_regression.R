install.packages("caret")
library(readxl)
library(caret)
library(ggplot2)

#question 1

#1a
data <- read_excel("simulated_movie_recommendation_dataset_600_records.xlsx")
head(data)

#1b
summary(data)
str(data)

#1c
#1c(i)
data$UserID <- as.factor(data$UserID)
data$MovieID <- as.factor(data$MovieID)
data$Genres <- as.factor(data$Genres)

#1c(ii)
na_count <- sapply(data, function(x) sum(is.na(x)))
print(na_count)

# Remove rows with NA values
data$Rating[is.na(data$Rating)] <- mean(data$Rating, na.rm = TRUE)

#1c(iii)
boxplot(data$Rating, main = "Boxplot of Ratings")

# Remove outliers using IQR
Q1 <- quantile(data$Rating, 0.25)
Q3 <- quantile(data$Rating, 0.75)
IQR_value <- Q3 - Q1

# Define the bounds for outliers
lower_bound <- Q1 - 1.5 * IQR_value
upper_bound <- Q3 + 1.5 * IQR_value

# Filter out outliers
data_no_outliers <- data[data$Rating >= lower_bound & data$Rating <= upper_bound, ]

#1d
set.seed(123)
trainIndex <- createDataPartition(data_no_outliers$Rating, p = .7, 
                                  list = FALSE, 
                                  times = 1)
training_data <- data_no_outliers[trainIndex, ]
validation_data <- data_no_outliers[-trainIndex, ]
dim(training_data)
dim(validation_data)

# question 2

# Loading the dataset
data <- read_excel("simulated_movie_recommendation_dataset_600_records.xlsx")
View(data)

# Remove rows with missing values (if any)
data <- na.omit(data)

#2a

data$UserID <- as.factor(data$UserID)
data$MovieID <- as.factor(data$MovieID)
data$Genres <- as.factor(data$Genres)

str(data)


#2b

set.seed(123)  # For reproducibility
trainIndex <- createDataPartition(data$Rating, p = 0.8, list = FALSE)
training_data <- data[trainIndex, ]
validation_data <- data[-trainIndex, ]

train_model <- lm(Rating ~ ReleaseYear, data = training_data)

summary(train_model)

#2c

summary(train_model)
coefficients <- summary(train_model)$coefficients
t_values <- abs(coefficients[, "t value"])
variable_importance <- sort(t_values, decreasing = TRUE)
print("Variable Importance (Ranked by t-value):")
print(variable_importance)

#2d
data <- data[sample(nrow(data)), ]

# Split the data (80% training, 20% validation)
split_index <- floor(0.8 * nrow(data))
training_data <- data[1:split_index, ]
validation_data <- data[(split_index + 1):nrow(data), ]

dim(training_data)  
dim(validation_data)  
train_model <- lm(Rating ~ ReleaseYear, data = training_data)
predictions <- predict(train_model, newdata = validation_data)
predictions_df <- data.frame(Actual = validation_data$Rating, Predicted = predictions)
print(predictions_df)

#2e bonus

mae <- mean(abs(predictions_df$Actual - predictions_df$Predicted))
cat("Mean Absolute Error (MAE):", mae, "\n")

# Calculate Mean Squared Error (MSE)
mse <- mean((predictions_df$Actual - predictions_df$Predicted)^2)
cat("Mean Squared Error (MSE):", mse, "\n")

# Calculate Root Mean Squared Error (RMSE)
rmse <- sqrt(mse)
cat("Root Mean Squared Error (RMSE):", rmse, "\n")

