# Crime Types Data Analysis ----
# Lead code writer: Qiyue Wang
# Reviewer: Pending
# Group Style Guide: Pending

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
    crimeTypesSelected$nationalHistory[[i]] |>
      mutate(name = crimeTypesSelected$name[i])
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
