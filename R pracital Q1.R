# Create dataset
df <- data.frame(
  name = c(" Raj","Amit ","Neha","raj"," Amit "),
  marks = c("80","90", NA,"85","90"),
  city = c("Pune","pune","Mumbai","PUNE","Mumbai"),
  stringsAsFactors = FALSE
)

# Display original data
print("Original Data:")
print(df)

# 1. Remove extra spaces from name column
df$name <- trimws(df$name)

# 2. Convert all names to lowercase
df$name <- tolower(df$name)

# 3. Convert marks to numeric and handle missing values
df$marks <- as.numeric(df$marks)

# Replace NA with mean marks
df$marks[is.na(df$marks)] <- mean(df$marks, na.rm = TRUE)

# 4. Standardize city names to lowercase
df$city <- tolower(df$city)

# 5. Filter students with marks greater than 80
filtered_df <- df[df$marks > 80, ]

# 6. Create grade column
df$grade <- ifelse(df$marks >= 85, "A", "B")

# Final cleaned dataset
print("Cleaned Dataset:")
print(df)

# Filtered dataset
print("Students with marks > 80:")
print(filtered_df)