#' Takes in an economic indicator and state and returns statistical test result for the given
#' indicator and state comparing men and women
#'
#' @description Takes in an economic indicator and state and returns the statistical test for 
#' the given variable comparing men and women in that state. This function can be used to 
#' statistically assess statewide gender gaps for various economic indicators. 
#' 
#' @param indicator character string 
#' @param state character string 
#' @return statistical test result

state_gender_test_function <- function(indicator, state) {

  #Inputs must be characters
  if(class(indicator) != "character" | class(state) != "character") {
    stop ("Input must be a character string")
  }
  
  if (indicator == "Level of educational attainment") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    educational_test <- t.test(cleaned_data_male$peeduca,
                               cleaned_data_female$peeduca, 
                               alternative = "two.sided", 
                               paired = FALSE)
    
    return(educational_test$p.value)
    
  } else if (indicator == "College credit completed") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    college_test <- t.test(cleaned_data_male$pecyc,
                           cleaned_data_female$pecyc, 
                           alternative = "two.sided", 
                           paired = FALSE)
    
    return(college_test$p.value)
    
  } else if (indicator == "Minimum wage flag") {
    
    chi_data <- cleaned_data %>% subset(gestfips == state, ) %>% select(pesex, prernmin)
    contingency_table <- table(chi_data$pesex, chi_data$prernmin)
    minimum_wage_test <- chisq.test(contingency_table)
    
    return(minimum_wage_test$p.value)
    
  } else if (indicator == "Duration of job seeking") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    job_seeking_test <- t.test(cleaned_data_male$peeduca,
                               cleaned_data_female$peeduca, 
                               alternative = "two.sided", 
                               paired = FALSE)
    
    return(job_seeking_test$p.value)
    
  } else if (indicator == "Duration of layoff") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    layoff_test <- t.test(cleaned_data_male$pelaydur,
                          cleaned_data_female$pelaydur, 
                          alternative = "two.sided", 
                          paired = FALSE)
    
    return(layoff_test$p.value)
    
  } else if (indicator == "Reason for unemployment") {
    
    chi_data <- cleaned_data %>% subset(gestfips == state, ) %>% select(pesex, pruntype)
    contingency_table <- table(chi_data$pesex, chi_data$pruntype)
    unemployment_reason_test <- chisq.test(contingency_table)
    
    return(unemployment_reason_test$p.value)
    
  } else if (indicator == "More than one job") {
    
    chi_data <- cleaned_data %>% subset(gestfips == state, ) %>% select(pesex, pemjot)
    contingency_table <- table(chi_data$pesex, chi_data$pemjot)
    more_one_job_test <- chisq.test(contingency_table)
    
    return(more_one_job_test$p.value)
    
  } else if (indicator == "Usual weekly hours at main job") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    weekly_hours_test <- t.test(cleaned_data_male$pehrusl1,
                                cleaned_data_female$pehrusl1, 
                                alternative = "two.sided", 
                                paired = FALSE)
    
    return(weekly_hours_test$p.value)
    
  } else if (indicator == "Telephone access") {
    
    chi_data <- cleaned_data %>% subset(gestfips == state, ) %>% select(pesex, hetelhhd)
    contingency_table <- table(chi_data$pesex, chi_data$hetelhhd)
    telephone_access_test <- chisq.test(contingency_table)
    
    return(telephone_access_test$p.value)
    
  } else if (indicator == "Weekly earnings") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    #Accounting for decimals in male dataset
    for (i in 1:nrow(cleaned_data_male)) {
      cleaned_data_male$pternwa[i] <- (cleaned_data_male$pternwa[i] / 100)
    }
    
    #Accounting for decimals in female dataset
    for (i in 1:nrow(cleaned_data_female)) {
      cleaned_data_female$pternwa[i] <- (cleaned_data_female$pternwa[i] / 100)
    }
    
    weekly_earnings_test <- t.test(cleaned_data_male$pternwa,
                                   cleaned_data_female$pternwa, 
                                   alternative = "two.sided", 
                                   paired = FALSE)
    
    return(weekly_earnings_test$p.value)
    
  } else if (indicator == "Total annual paid weeks") {
    
    cleaned_data_female <- cleaned_data %>% subset(c(gestfips == state, pesex=="Female"), )
    cleaned_data_male <- cleaned_data %>% subset(c(gestfips == state, pesex=="Male"), )
    
    annual_paid_test <- t.test(cleaned_data_male$peernwkp,
                               cleaned_data_female$peernwkp, 
                               alternative = "two.sided", 
                               paired = FALSE)
    return(annual_paid_test$p.value)

    #If the input is not an indicator, print error
  } else {
    stop ("The indicator you have selected is not an option")
  }
  
}
