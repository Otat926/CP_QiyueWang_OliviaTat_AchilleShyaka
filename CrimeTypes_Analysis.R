# Crime Types Data Analysis ----
# Lead code writer: Qiyue Wang
# Reviewer: Olivia Tat and Achille Shyaka
# Group Style Guide:
# 1. Use meaningful and clear object names in camelCase.
# 2. Always use <- when assigning values to objects.
# 3. Use the |> consistently.
# 4. Use double quotes for strings.
# 5. Keep indentation and spacing consistent to make the code easy to read.
# 6. Do not write more than 80 characters on each line of R code.
# 7. Write out the argument names when needed.
# 8. Use return() to clearly show what a function returns.
# 9. Add comments to explain what the code does and why we use it.
# 10. Use the same coding paradigm within each code chunk.
# 11. Only use R functions that we have learned in class.
# 12. Give each code chunk a clear label and include its author and reviewer.
# 13. Check our code using the rules in the .lintr file.


# Part 1: Data Tidying and Cleaning ----

# Step 1: Load Packages ----
library(tidyverse)
library(jsonlite)
library(knitr)

# Step 2: Import Data ----
# Import the Crime Types data using a relative path.
crimeTypesRaw <- fromJSON(txt = "crime-types.json")

# Step 3: Check the Import ----
# Examine the structure and dimensions of the original data.
View(crimeTypesRaw)
str(crimeTypesRaw)
dim(crimeTypesRaw)

# Step 4: Tidy the Crime Types Data ----
# Retain the crime names and historical records needed for analysis.
crimeTypesSelected <- crimeTypesRaw |>
  select(name, nationalHistory)

# Check the dimensions after selecting the variables.
dim(crimeTypesSelected)

# Examine the historical records for the first crime type.
crimeTypesSelected$nationalHistory[[1]]

# Extract historical records and retain the corresponding crime name.
crimeTypesList <- sapply(
  1:9,
  function(i) {
    return(
      crimeTypesSelected$nationalHistory[[i]] |>
        mutate(name = crimeTypesSelected$name[i])
    )
  },
  simplify = FALSE
)

# Combine the historical records into one tidy data frame.
crimeTypesTidy <- bind_rows(crimeTypesList) |>
  rename(crime_type = name) |>
  select(crime_type, year, count, rate)

# Check the results and structure of the tidied data.
dim(crimeTypesTidy)
str(crimeTypesTidy)

# Step 5: Check Data ----
# Check whether the tidied data contain missing values.
sum(is.na(crimeTypesTidy))

# Check whether each crime type and year has only one record.
crimeTypesTidy |>
  count(crime_type, year) |>
  filter(n > 1)

# Check for invalid years, crime counts, and crime rates.
summary(crimeTypesTidy)

# Check the number of historical records for each crime type.
crimeTypesTidy |>
  count(crime_type)

# Check the number of crime types recorded in each year.
crimeTypesTidy |>
  count(year)

# No missing values or duplicate observations were found.
# Crime counts and rates are non-negative.
# Each crime type contains 42 annual records.
# Records from 2017 to 2020 are unavailable in the dataset.
# No additional cleaning is needed for the available records.


# Part 2: Exploratory Data Analysis ----

# Step 1: Prepare the Analysis Data ----
# Exclude aggregate crime categories to compare specific crime types.
crimeTypesAnalysis <- crimeTypesTidy |>
  filter(crime_type != "Violent Crime" &
           crime_type != "Property Crime")

# Verify the dimensions and the number of records for each crime type.
dim(crimeTypesAnalysis)

crimeTypesAnalysis |>
  count(crime_type)

# Step 2: Create a Descriptive Statistics Table ----
# Calculate descriptive statistics of annual crime rates by crime type.
crimeTypesStats <- crimeTypesAnalysis |>
  group_by(crime_type) |>
  summarize(
    N = n(),
    Min = min(rate),
    Q1 = quantile(rate, probs = 0.25),
    Median = median(rate),
    Q3 = quantile(rate, probs = 0.75),
    Max = max(rate),
    Mean = mean(rate),
    SD = sd(rate)
  )

# Verify the dimensions of the descriptive statistics table.
dim(crimeTypesStats)

# Display the descriptive statistics in a professional table.
crimeTypesStats |>
  kable(
    digits = 2,
    caption = "Descriptive statistics of annual U.S. crime rates
    by crime type (1979-2024)."
  )

# Step 3: Create a Boxplot ----
# Compare the distributions of annual crime rates across crime types.
ggplot(
  data = crimeTypesAnalysis,
  mapping = aes(x = rate, y = crime_type)
) +
  geom_boxplot() +
  labs(
    title = "Distribution of U.S. Crime Rates by Crime Type",
    x = "Crime Rate (per 100,000 people)",
    y = "Crime Type"
  )
# Use a common scale to compare crime rates across crime types.
# Use horizontal boxplots to avoid overlapping crime type labels.
# Smaller distributions can be examined using the statistics table.