# Exploratory Data Analysis of U.S. Crime Over the Years

This repo contains our different analysis on data from the open crime webpage. The Crime Types dataset covers 1979–2024, and the National Trends dataset covers 1979–2025 (2017–2020 are missing from both datasets). We will be analyzing crime data specifically in the USA in our unique ways to show the different information we can learn about crime in the US.

## Overview

We each dive into the crimes in the US in various way. We look at various topics such as changes over time or distributions of various crimes, and we explore what we can learn about crimes from our respective tables and graphs. We do not identify causes of crime, we just look at the crime cases and rates over the years. 

## Data Sources and Acknowledgements

The files we used were downloaded from [OpenCrime] (https://www.opencrime.us/) under their download website (https://www.opencrime.us/downloads) in December of 2026. OpenCrime processed it from the FBI Uniform Crime Reporting (UCR) Program data available through the Crime Data Explorer. 
The two datasets used in our analysis are: 

1. `crime-types.json`: National crime counts and rates.
2. `national-trends.json`: National crime counts and population data.

## Current Plan
Please refer to the following plans for the detailed data tidying and analysis steps:

1. [Crime Types Plan (v1.2)](CrimeTypes_Plan.md)
2. [National Trends Plan](NationalTrends_Plan.md)

Main Goal:
To compare U.S. crime rates in R, following a four-part workflow: tidy the raw dataset, filter and summarize the crime types we want to compare, plot a clean comparison graphic, and interpret the story behind the numbers.

1. Tidy the Data in R
Turn raw records into a clean table where every row is one observation and every column is one variable.

2. Filter, Group, and Summarize
Narrowing our data, depending on what we are trying to analyze, to comparable categories and summarize it. This will be dependent on how each of us create our data visualizations and tables. 

3. Build a Clear Comparison Visualization
Choose a chart type that makes comparisons accurate.

4. Interpret and Tell the Story
We will explain contexts and connect patterns back to our research question, noting the changes or missing years.

5. Review & polish:
the plan will be updated if needed, and we will be cleaning up the code, visuals, and writing throughout the project. 

## Repo Structure

- WiP_Presentation (work in progress presentation) 
- .gitignore
- .lintr
- MLA9.csl
- Project_Checklist.md
- Project_Context.pdf
- README.md
- apa7.csl
- crimes_data_analysis.qmd
- linting_script.R
- national-trends.json (National Trends dataset)
- crime-types.json (Crime Types dataset)
- CrimeTypes_Plan.md (Crime Types analysis plan)
- CrimeTypes_Analysis.R (Crime Types analysis code)
- CrimeTypes_References_QW.bib (References)
- NationalTrends_Plan.md (National Trends analysis plan)
- NationalTrends_Analysis.R (National Trends analysis code)
- CrimeTypes_Repo.qmd (Combined EDA report)
- CrimeTypes_Repo.pdf (PDF report)

## Reproducibility

1. Download or clone our repository.
2. Open it in RStudio.
3. Install the packages used in our code if needed.
4. Open CrimeTypes_Repo.qmd and click Render to get the PDF report.

## Authors
Qiyue W: email at qfw5146@psu.edu
Olivia T: email at oct5030@psu.edu
Achille S: email at aks8151@psu.edu
