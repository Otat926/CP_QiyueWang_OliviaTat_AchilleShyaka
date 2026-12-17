# Nation Crime Trends and Patterns Research
# Lead Author: Achille Shyaka
# Reviewer: Qiyue Wang, Olivia Tat
# Style Guide: Tidyverse

 library(jsonlite)
 library(ggplot2)
 library(dplyr)
 library(tidyr)

# Importing our national trends dataset
 trends <- fromJSON("national-trends.json")

# Inspecting the dataset
 head(trends)
 str(trends)
 summary(trends)
 dim(trends)
 colSums(is.na(trends))
 # Data cleaning and wrangling
 # Lead Author: Achille Shyaka
 # Reviewers: Pending review
 
 # scanning of duplicate
 sum(duplicated(trends))
 
 # Scanning fir years missing
 setdiff(1979:2025, trends$year)
 
 # Reshaping
 crime_long <- pivot_longer(
   trends,
   cols = c(homicide, rape, robbery,
            aggravatedAssault, burglary,
            larceny, motorVehicleTheft),
   names_to = "crime_type",
   values_to = "crime_count"
 )
 

 head(crime_long)
 dim(crime_long)
 
 # Descriptive statistics table
 # Lead Author: Achille Shyaka
 # Reviewers: Pending review
 library(knitr)
 
 crime_summary <- summarise(
   group_by(crime_long, crime_type),
   Observations = n(),
   Minimum = min(crime_count),
   Median = median(crime_count),
   Mean = round(mean(crime_count), 2),
   Maximum = max(crime_count),
   SD = round(sd(crime_count), 2),
   .groups = "drop"
 )
 
 kable(
   crime_summary,
   caption = "Descriptive Statistics of National Crime Counts, 1979–2025",
   col.names = c("Crime Type", "Observations", "Minimum",
                 "Median", "Mean", "Maximum", "SD"),
   format.args = list(big.mark = ",")
 )
 
 # Percentage change in national crime rates
 # Lead Author: Achille Shyaka
 # Reviewers: Pending review
 
 crime_rates <- mutate(
   crime_long,
   rate = (crime_count / population) * 100000
 )
 
 crime_change <- filter(crime_rates, year %in% c(1979, 2025))
 
 crime_change <- pivot_wider(
   select(crime_change, crime_type, year, rate),
   names_from = year,
   values_from = rate,
   names_prefix = "year_"
 )
 
 crime_change <- mutate(
   crime_change,
   percent_change = ((year_2025 - year_1979) / year_1979) * 100
 )
 
 ggplot(crime_change,
        aes(x = reorder(crime_type, percent_change),
            y = percent_change,
            fill = percent_change > 0)) +
   geom_col() +
   geom_hline(yintercept = 0) +
   coord_flip() +
   scale_fill_manual(
     values = c("steelblue", "firebrick"),
     guide = "none"
   ) +
   scale_x_discrete(labels = c(
     "aggravatedAssault" = "Aggravated Assault",
     "motorVehicleTheft" = "Motor Vehicle Theft",
     "homicide" = "Homicide",
     "rape" = "Rape",
     "robbery" = "Robbery",
     "burglary" = "Burglary",
     "larceny" = "Larceny"
   )) +
   labs(
     title = "Change in National Crime Rates",
     subtitle = "Comparison between 1979 and 2025",
     x = "Crime Type",
     y = "Percentage Change (%)",
     caption = "Source: OpenCrime"
   ) +
   
   theme_minimal()

 
 
 
 