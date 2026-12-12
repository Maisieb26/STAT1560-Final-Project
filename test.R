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
