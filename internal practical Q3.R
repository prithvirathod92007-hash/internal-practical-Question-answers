# Create dataset
data <- data.frame(
  Gender = c("Male","Female","Male","Female","Male","Female"),
  Purchase = c("Yes","No","Yes","Yes","No","Yes"),
  Amount = c(5000,7000,8000,6000,4000,9000)
)

# Show dataset
print(data)


# 1. Mean (Average) of Amount
mean(data$Amount)

# 2. Median (Middle Value) of Amount
median(data$Amount)

# 3. Frequency table of Gender
table(data$Gender)

# 4. Cross table of Gender and Purchase
table(data$Gender, data$Purchase)

# 5. Total purchase amount by Gender
aggregate(Amount ~ Gender, data, sum)

# 6. Count number of "Yes" purchases
sum(data$Purchase == "Yes")