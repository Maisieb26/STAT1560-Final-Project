#Data cleaning tests and checks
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

#Function checks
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
