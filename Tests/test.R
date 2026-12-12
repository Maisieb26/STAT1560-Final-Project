#DATA CLEANING CHECKS
#These checks should be completed after the data cleaning process

#Checking that each variable is the right class
testthat::expect_equal(class(cleaned_data$pesex), "factor")
testthat::expect_equal(class(cleaned_data$prtage), "integer")
testthat::expect_equal(class(cleaned_data$peeduca), "integer")
testthat::expect_equal(class(cleaned_data$pecyc), "integer")
testthat::expect_equal(class(cleaned_data$prernmin), "factor")
testthat::expect_equal(class(cleaned_data$pelkdur), "integer")
testthat::expect_equal(class(cleaned_data$pelaydur), "integer")
testthat::expect_equal(class(cleaned_data$pruntype), "factor")
testthat::expect_equal(class(cleaned_data$pemjot), "factor")
testthat::expect_equal(class(cleaned_data$pehrusl1), "integer")
testthat::expect_equal(class(cleaned_data$hetelhhd), "factor")
testthat::expect_equal(class(cleaned_data$pternwa), "integer")
testthat::expect_equal(class(cleaned_data$peernwkp), "integer")
testthat::expect_equal(class(cleaned_data$gediv), "factor")
testthat::expect_equal(class(cleaned_data$gestfips), "factor")

#INPUT CHECKS
#We expect errors because the input is invalid, the input must be a character string
nation_gender_plot_function(10)
nation_gender_test_function(10)

state_gender_test_function(10, "NH")
state_gender_test_function("Minumum wage flag", 10)

state_gender_plot_function(10, "NH")
state_gender_test_function("Minimum wage flag", 10)

#We expect error because these indicators are not an option
nation_gender_plot_function("Height")
nation_gender_test_function("Height")

state_gender_plot_function("Height", "NH")
state_gender_test_function("Height", "NH")

#FUNCTION CHECKS - STATISTICAL TEST FUNCTIONS
#State test function
#One known case is the minimum wage flag indicator in California
chi_data <- cleaned_data %>% subset(gestfips == "CA", ) %>% select(pesex, prernmin)
contingency_table <- table(chi_data$pesex, chi_data$prernmin)
minimum_wage_test <- chisq.test(contingency_table)
minimum_wage_test$p.value

#The resulting p-value is 0.6305338, we expect this to be the result of our function
testthat:: expect_equal(state_gender_test_function("Minimum wage flag", "CA"), 
                        minimum_wage_test$p.value)
#This holds, demonstrating that the function is behaving as expected

#Nation test function
#One known case is nationwide level of educational attainment
cleaned_data_female <- cleaned_data %>% subset(pesex=="Female",)
cleaned_data_male <- cleaned_data %>% subset(pesex=="Male",)

educational_test <- t.test(cleaned_data_male$peeduca,
                           cleaned_data_female$peeduca, 
                           alternative = "two.sided", 
                           paired = FALSE)
educational_test$p.value

#The resulting p-value is < 2.2e-16, we expect this to be the result of our function
testthat:: expect_equal(nation_gender_test_function("Level of educational attainment"),
                        educational_test$p.value)
#This holds, demonstrating that the function is behaving as expected

#FUNCTION CHECKS - PLOT FUNCTIONS
#These checks ensure that the output of the plot functions matches expected results

#Expected plot output for California and level of education is below
educational_attainment_data <- cleaned_data %>%
  subset(gestfips == "CA", ) %>%
  group_by(peeduca, pesex) %>%
  summarize(total = n()) %>% 
  na.omit(educational_attainment_data) 

educational_attainment_plot_gender <- ggplot(na.omit(educational_attainment_data)) +
  geom_col(aes(x = peeduca, y = total, fill = pesex), position = "dodge", width = 0.4) +
  labs(title = "Educational Attainment Frequency by Gender", 
       subtitle = "CA",
       x = "Educational Attainment", y = "Total Counts", fill = "Gender") + 
  scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold")) 

educational_attainment_plot_gender
#This is the output we expect when we run the state gender plot function
state_gender_plot_function("Level of educational attainment", "CA")
#The plots match

#Expected plot output for nationwide duration of job seeking
duration_job_seeking <- cleaned_data %>% group_by(pelkdur, pesex) %>% 
  summarize(total = n()) %>% na.omit(duration_job_seeking)

#Plot
duration_job_seeking_plot_gender <- ggplot(na.omit(duration_job_seeking)) + 
  geom_col(aes(x = pelkdur, y = total, fill = pesex), position = "identity", width = 0.8,
           alpha = 0.8) +
  labs(title = "Duration of Job Seeking in Total Sample by Gender", 
       x = "Duration of Job Seeking (Weeks)", y = "Total Counts", fill = "Gender") + 
  scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold")) 
duration_job_seeking_plot_gender
#This is the output we expect when we run the nation gender plot function
nation_gender_plot_function("Duration of job seeking")
#The plots match

#RESULTS CHECK
#It is important to check that the results datasets are correctly reporting the signficance of each comparison 

#For the nationwide results, we can compare an external calculation to an indexed value in the results dataset
#To test this, we can compute the signficance for the level of education attainment indicator individually, and compare it to the result stated in the dataframe 

cleaned_data_female <- cleaned_data %>% subset(pesex=="Female",)
cleaned_data_male <- cleaned_data %>% subset(pesex=="Male",)

educational_test <- t.test(cleaned_data_male$peeduca,
                           cleaned_data_female$peeduca, 
                           alternative = "two.sided", 
                           paired = FALSE)
educational_test$p.value
testthat::expect_equal(nation_results_dataset[1, 3], "Significant")
#This test passes 

#For the statewide results, we can compare an external calculation to an indexed value in the results dataset
#To test this, we can compute the signficance for the reason for unemployment for California individually, and compare it to the result stated in the dataframe 
chi_data <- cleaned_data %>% subset(gestfips == "CA", ) %>% select(pesex, pruntype)
contingency_table <- table(chi_data$pesex, chi_data$pruntype)
unemployment_reason_test <- chisq.test(contingency_table)
unemployment_reason_test$p.value
testthat:: expect_equal(state_results_dataset[5, 7], "Nonsignificant")
#This test passes
