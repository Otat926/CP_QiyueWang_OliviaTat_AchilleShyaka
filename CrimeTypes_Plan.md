# CrimeType Plan, v1.2

Author: Qiyue Wang

## Part 1: Data Tidy Plan

### Goals

Tidy the Crime Types data using commands in R.

SG1: Obtain the Crime Types data from OpenCrime webpage.
SG2: Examine the data to identify issues for tidying and cleaning.
SG3: Produce a tidy data frame with 378 rows and 4 columns.

### Needs

**Nouns:** the Crime Types data file (crime-types.json); a data frame of the original data; a tidy data frame; the {jsonlite} package; the {tidyverse} meta-package.

**Verbs:** loading, reading, viewing, checking, piping/composition, selecting, extracting, combining, mutating, renaming, counting.

**Functions and Operators:** library, fromJSON, <-, View, str, |>, select, sapply, return, function, bind_rows, mutate, rename, dim, summary, is.na, sum, count, filter, $, [], [[]], :, >, =.

### Steps

1. Obtain the crime-types.json file from OpenCrime.

2. Open and examine the original JSON file.

3. Identify issues with the data.
   a. Historical records are nested in nationalHistory.
   b. The slug and key fields are not needed for the intended analysis.
   c. The latest field repeats the 2024 records.
   d. The name variable needs a more meaningful name.
   e. Data from 2017 to 2020 are missing. Document these missing years without replacing them with estimated values.
   f. Check for missing values, duplicate observations, incorrect data types, and invalid numerical values.
   g. Target tidy data frame: 378 rows and 4 columns.

4. Update or improve the Wrangling Plan as needed.

5. Coding
   a. Load the required packages.
   b. Import the Crime Types data into R.
   c. Check the data import using View, str, and dim. And remove View from the QMD file to avoid rendering issues.
   d. Select name and nationalHistory.
   e. Extract the historical records for each crime type.
   f. Combine the historical records into one data frame while retaining the corresponding crime type.
   g. Rename name to crime_type.
   h. Check the tidied data for missing values, duplicate observations, incorrect data types, and invalid values.
   i. Address any identified data quality issues as needed.
   j. Verify that the tidy data frame has 378 rows and 4 columns.

6. Polish the code and document the wrangling process.


## Part 2: Data Analysis Plan

### Goals

Explore differences in crime rates across different types of crimes in the United States.

SG1: Produce an analysis data frame with 294 rows and 4 columns.
SG2: Produce a descriptive statistics table with 7 rows and 9 columns.
SG3: Produce a boxplot comparing the distributions of crime rates across seven crime types.
SG4: Interpret the results of the exploratory data analysis.

### Needs

**Nouns:** the tidy Crime Types data frame; an analysis data frame; seven specific crime types; crime rates; descriptive statistics; a statistical table; a boxplot; the {tidyverse} meta-package; the {knitr} package.

**Verbs:** filtering, checking, grouping, counting, summarizing, displaying, plotting, labeling, piping/composition.

**Functions and Operators:** library, <-, |>, filter, !=, &, dim, count, group_by, summarize, n, min, quantile, median, max, mean, sd, kable, ggplot, aes, geom_boxplot, labs, nrow, ncol, round, $, [], ==.

### Steps

1. Prepare the analysis data frame.
   a. Use the tidy data frame from Part 1.
   b. Exclude Violent Crime and Property Crime because they are aggregate crime categories.
   c. Check the number of observations for each crime type.
   d. Verify that the analysis data frame has 294 rows and 4 columns.

2. Create a descriptive statistics table.
   a. Group the data by crime type.
   b. Calculate the number of observations, minimum, Q1, median, Q3, maximum, mean, and standard deviation of crime rates.
   c. Display the results in a professional-looking table.
   d. Verify that the table has 7 rows and 9 columns.
   e. Provide an appropriate table caption and clearly indicate the measurement units.

3. Create a boxplot.
   a. Compare crime rate distributions across seven crime types.
   b. Add appropriate axis labels, measurement units, and a figure caption.
   c. Provide appropriate Alt Text.
   d. Check the readability and appearance of the plot.
   e. Ensure that the visualization follows principles of discriminability and inclusive design.
   f. Use horizontal boxplots to avoid overlapping crime type labels.
   g. Use the same scale for all seven crime types to compare their crime rates.

4. Interpret the results.
   a. Compare the center and spread of crime rates across crime types.
   b. Identify notable patterns and potential outliers.
   c. Connect the findings to the research question.
   d. Discuss limitations and possible explanations.
   e. Cross-reference the table and figure in the narrative.
   f. Use the language of EPTs to describe key features of the visualizations.

5. Update or improve the Analysis Plan as needed.

6. Review and Polish.
   a. Have the code and analysis reviewed by a team member.
   b. Address feedback and improve the work.
   c. Polish the code, table, plot, and narrative.
   
## Improvements and Polishing

### Data Tidying and Cleaning

a. Checked the original and tidy data frames using str and dim.
b. Checked for missing values, duplicate observations, and invalid values.
c. Documented the missing years from 2017 to 2020 without replacing them with estimated values.
d. Removed View from the QMD file to avoid rendering issues.
e. Used lintr to check the code style and added return statement.

### Exploratory Data Analysis

a. Excluded the two aggregate crime categories to focus on seven specific crime types.
b. Used horizontal boxplots to make the crime type labels easier to read.
c. Used the same scale for all crime types to compare their crime rates.
d. Used the descriptive statistics table to examine crime types whose boxplots are difficult to see.
e. Added table and figure captions, Alt Text, and cross-references in the QMD file.

### Code Review

Reviewer: Olivia Tat and Achille Shyaka

Olivia reviewed my work and found that everything was organized.

Achille reviewed my individual analysis, dataset, plan, and
Quarto document and provided positive feedback.

Both reviewers approved Pull Request #11, and Achille merged
the changes into the main branch. No additional changes were
requested.
