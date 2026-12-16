# Final Project - Using R for Data Analysis 
## Analyzing Gender Gaps in the United States by Region
#### Maisie Brown
#### December 15, 2026

### Motivation & Research Question

The research question guiding this project is, where do gender gaps persist in the United States, and in what economic indicators? According to the World Economic Forum, no country has reached gender parity in 2026 and in North America, progress for closing the gap has slowed since 2015. Given the current pace, it is projected that full parity will not be reached for 108 years. Given this, it is crucial to discover the regions that should be targeted for reducing the gap. The economic variables that will be considered are level of educational attainment, years of college credit completed, minimum wage work, duration of job seeking, duration of layoff, reason for unemployment, whether individuals have more than one job, usual hours worked weekly at main job, telephone access, weekly earnings, and total weeks that individuals are paid annually. These variables were selected due to their relevance for understanding gaps between men and women in terms of economic indicators. 

The purpose of this project is to allow economists and politicians to select by region and quickly assess gender gaps and determine which variables to target in policy initiatives. For instance, economists in Rhode Island could determine the variables in which men and women differ significantly, and use these results to inform policy to support their constituents. For instance, if women are completing fewer years of college credit, further research could be conducted to better understand the cause of this difference, and policies that address this disparity could be implemented. 

### Data

The data for this analysis comes from the Current Population Survey, which is conducted monthly in the United States by the Bureau of the Census for the Bureau of Labor Statistics. The goal of this survey is to gather information about employment, unemployment, and other economic indicators. The Current Population Survey is a household survey that is conducted using a stratified approach. The survey is conducted monthly, and each month, approximately 50-60,000 units are surveyed. When a household is selected, an adult member of the household provides information on behalf of all of the residents. The data for this analysis is available on the US Census Bureau website. 

The dataset utilized for this analysis is October 2026 Current Population Survey. This dataset was selected due to its recency. The dataset provides a snapshot of the current economic environment in regards to gender gaps. These outcomes can change significantly over time, especially if policies have been enacted to reduce the gender gap. Therefore, it is valuable to analyze at the most recent data. 

### Data Cleaning Process & Dictionary

The data cleaning process involved removing unnecessary variables, converting categorical variables to factors and specifying their labels, and addressing missingness by converting observations recorded as -1 to be NA. The variables included in the dataset are listed in Data Dictionary.txt

### Programming Design 

<img width="851" height="270" alt="Screenshot 2026-12-09 at 8 32 59 PM" src="https://github.com/user-attachments/assets/de364c9a-03e4-4519-9460-583eeb5f9c20" />

The goal of this analysis was to use Current Population Survey data to identify where gender gaps persist in the United States and in what variables, informing target areas for policy. To implement a top-down approach, the project was broken down into subsections, each subsection was coded individually, and then combined to form the full data analysis pipeline. 

The programming design is visualized above. The analysis takes in raw data, performs a data cleaning process that is outlined in the previous section, and then this data is used by four functions, which are described below. The state gender plot function allows users to input a state and economic indicator, which are listed below, and it generates a visualization of the data. Similarly, the nation gender plot function allows users to input an economic indicator, and it generates a nationwide visualization. These functions can be used to visually assess gender gaps across the United States. The state gender test function allows the user to input a state and economic indicator, and it prints the p-value associated with a statistical test comparing men and women in that location, in terms of the given indicator. The nation gender test function is similar, allowing the user to input an economic indicator, and it prints the p-value associated with a statistical test comparing men and women across the United States. The final step in the pipeline is to apply the test functions to create results dataframes. The national results and state results scripts create dataframes that present a summary of the results of the analysis, stating where statistically significant results were detected. These dataset can be used to quickly assess where gaps persist, and in what variables. 

<img width="724" height="456" alt="Screenshot 2026-12-09 at 8 31 02 PM" src="https://github.com/user-attachments/assets/81672711-fb9b-4a46-8134-f00227cb5e68" />

### Tests & Checks 

The approach to constructing this pipeline ensured that code was behaving as expected. The functions and code chunks were built piece by piece, and built externally to the functions. For instance, the visualizations were first created individually, and then placed into the plotting functions. Similarly, the statistical tests that compute in the tests functions were created externally, then placed into functional form. 

#### Data Cleaning Checks
The data cleaning process involved manipulating the data to be more readable, which involved converting variables to factors. To ensure that this was correctly completed, I checked that each variable was the expected class. This code can be found in the tests.R script. 

#### Function Input Checks
For the functions, I added stops so that if the user inputs invalid input, the function prints an error. Invalid inputs include vectors, integers, and economic indicators that are not relevant or available, such as height. For instance, in the state gender test function, I add a check where if the inputs are not characters, the function stops and prints an error. To ensure that these stops work as expected, I ran each function with invalid input to check that the function does not run, and instead prints an error. 

#### Statistical Test Function Checks
To test the statistical test functions, I checked known cases that were calculated external to the function, and compared them to the function output, to ensure that the test functions were behaving as expected. For instance, I compared the calculated p-value for the minimum wage flag in California to the state test function output with these inputs. Additionally, I compared the calculated p-value for the level of educational attainment nationwide to the nation test function output. These tests ensured that the statistical methods were being calculated as expected within the functions. 

#### Plot Checks
To test the plot functions, I compared plots computed outside of the functions to function outputs to ensure that the function was computing expected output. For instance, to check the state plot function, I computed the plot for California and level of education attainment and compared this result to the plot computed by the function for California and level of education attainment. The output matches, indicating that the function is behaving as expected. To check the nation plot function, I computed the plot for duration of job seeking nationwide and compared this result to the plot computed by the function for duration of job seeking. The output matches, indicating that the nationwide plot function is behaving as expected. 

#### Results Checks 

To ensure that the results datasets were presenting the correct significance conclusions I computed the significance of indicators and locations externally and compared the result to the dataset. To test the nation dataset, I calculated the significance of the level of education nationwide, and compared this result that the nation results dataset computed. To test the statewide dataset, I calculated the significance of the reason for unemployment for California and compared this to the result that the statewide results dataset computed. Both checks passed. 

#### Other Datasets
To test the applicability of this analysis and ensure that it can be applied to future Current Population Survey datasets, I ran the analysis using the data from the September 2026 Current Population Survey report. I imported the new dataset, and followed the steps outlined in the reproducibility section below. The data cleaning process, functions, results dataset computations, and tests all functioned without error. 

### Reproducibility 
To reproduce this analysis, download the October 2026 Current Population Survey dataset from the United States Census Bureau website. Using this data, run the data cleaning script. Then, run the nation gender plot and state gender plot functions to create visualizations based on input. Then, run the state gender test and nation gender test functions to generate test results using the data. Finally, run the national results and state results scripts to create readable results tables.

The goal of this analysis was to allow the program to be applied to new datasets. The Census Bureau releases the Current Population survey each month, therefore, gender gaps can be reassessed with new data using this analysis. To do so, this would require downloading the new data, and following the steps outlined above. This analysis can be applied to any Current Population Survey dataset. 

### Results & Interpretation 

<img width="471" height="346" alt="Screenshot 2026-12-12 at 1 53 29 PM" src="https://github.com/user-attachments/assets/f0fcb966-e7a5-4c8f-bf18-7d8299494fd5" />

This is the dataset result for the nationwide analysis. We can see that there are significant differences between men and women in terms of level of educational attainment, minimum wage flag, duration of job seeking, reason for unemployment, more than one job, usual weekly hours at main job, and weekly earnings. As such, these variables should be investigated in more detail to discover the direction of these differences and to design potential policies that can target these disparities. 

The state results dataset is too large to show in its entirety. There were no significant results in level of educational attainment, college credit completed, minimum wage flag, duration of job seeking, reason for unemployment, usual weekly hours, telephone access, or weekly earnings. Due to substantial data missingness, the analysis is unable to compute significance for duration of layoff and total annual paid weeks indicators. There were significant results for the more than one job indicator in Indiana, Massachusetts, and North Dakota. As such, these states should investigate disparities between men and women in terms of number of jobs worked to inform policies and address differences. 

One significant limitation of this data analysis is the substantial missingness in the dataset. This resulted in underpowered tests that may not be reflective of true differences. To address this, one could append 3-6 months of Current Population Survey data to ensure that sample sizes are sufficiently large. 

### Future Directions
One approach to conveying this program to a broader audience and making the tools more accessible is to convert these functions into an app. I have designed an app layout that could be used to easily convey the results of this analysis. 

<img width="856" height="478" alt="Screenshot 2026-12-13 at 12 14 22 PM" src="https://github.com/user-attachments/assets/547574e7-475b-4fba-837c-a1230b581486" />

### Libraries
Before running this analysis, ensure that you have installed and loaded the following packages.
- Data Manipulation: dplyr
- Data Visualization: ggplot2, ggtext
- Tests and Checks: testthat

### Digital Sources
- https://www.census.gov/data/datasets/time-series/demo/cps/cps-basic.html
- https://www.weforum.org/publications/global-gender-gap-report-2026
- https://www.statista.com/topics/11801/gender-inequality-in-the-united-states/?srsltid=AYCX9vIKiyVzgrA-kD


