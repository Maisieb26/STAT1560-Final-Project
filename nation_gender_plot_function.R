#' Takes in an economic indicator and returns the plot for the given variable by gender using 
#' nationwide data
#'
#' @description Takes in an economic indicator and returns the plot for the given variable by 
#' gender. This function can be used to visually assess nationwide gender gaps for various 
#' economic indicators. 
#' @param indicator character string 
#' @return plot of economic indicator by gender 

nation_gender_plot_function <- function(indicator) {

  #Ensuring that input is valid
  if(class(indicator) != "character") {
    stop ("Input must be a character string")
  }
  
  else if (indicator == "Level of educational attainment") {
    
    #Data
    educational_attainment_data <- cleaned_data %>% group_by(peeduca, pesex) %>%
      summarize(total = n()) %>% 
      na.omit(educational_attainment_data) 
    
    #Plot
    educational_attainment_plot_gender <- ggplot(na.omit(educational_attainment_data)) +
      geom_col(aes(x = peeduca, y = total, fill = pesex), position = "dodge", width = 0.4) +
      labs(title = "Educational Attainment Frequency in Total Sample by Gender", 
           x = "Educational Attainment", y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold")) 
    
    return(educational_attainment_plot_gender)
    
  } else if (indicator == "College credit completed") {
    
      #Data
      college_credit_data <- cleaned_data %>% 
        group_by(pecyc, pesex) %>%
        summarize(total = n()) %>% 
        na.omit(college_credit_data) 

      #Plot
      college_credit_plot_gender <- ggplot(na.omit(college_credit_data)) + 
        geom_col(aes(x = pecyc, y = total, fill = pesex), position = "dodge", width = 0.4) +
        labs(title = "Years of College Credit in Total Sample by Gender", 
             x = "Years of College Credit", y = "Total Counts", fill = "Gender") + 
        scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
        theme_minimal() +
        theme(plot.title = element_text(face = "bold")) 
      
      return(college_credit_plot_gender)
      
  } else if (indicator == "Minimum wage flag") {
      
    #Data
    minimum_wage_data <- cleaned_data %>% group_by(prernmin, pesex) %>%
      summarize(total = n()) %>% 
      na.omit(minimum_wage_data) 
    
    #Plot
    minimum_wage_plot_gender <- ggplot(minimum_wage_data) + 
      geom_col(aes(x = prernmin, y = total, fill = pesex), position = "dodge", width = 0.4) +
      labs(title = "Minimum Wage Flag by Gender", 
           x = "Minimum Wage Flag", y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold")) 
    
    return(minimum_wage_plot_gender)
    
  } else if (indicator == "Duration of job seeking") {
      
    #Data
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
    
    return(duration_job_seeking_plot_gender)
    
  } else if (indicator == "Duration of layoff") {
      
    #Data
    duration_layoff <- cleaned_data %>% 
      group_by(pelaydur, pesex) %>%
      summarize(total = n()) %>% 
      na.omit(duration_layoff)
    
    #Plot
    duration_layoff_plot_gender <- ggplot(na.omit(duration_layoff)) + 
      geom_col(aes(x = pelaydur, y = total, fill = pesex), position = "identity", width = 0.8,
               alpha = 0.7) +
      labs(title = "Duration of Layoff in Total Sample by Gender", 
           x = "Duration of Layoff (Weeks)", y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold")) 
    
    return(duration_layoff_plot_gender)
    
  } else if (indicator == "Reason for unemployment") {
    
    #Data
    unemployment_reason <- cleaned_data %>%
      group_by(pruntype, pesex) %>%
      summarize(total = n()) %>%
      na.omit(unemployment_reason)
    
    #Plot
    unemployment_reason_plot_gender <- ggplot(na.omit(unemployment_reason)) + 
      geom_col(aes(x = pruntype, y = total, fill = pesex), position = "dodge", width = 0.4) +
      labs(title = "Reason for Unemployment in Total Sample by Gender", 
           x = "Reason", y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold")) +
      theme(axis.text.x = element_text(size = 7))
    
    return(unemployment_reason_plot_gender)
    
  } else if (indicator == "More than one job") {
      
    #Data
    more_one_job <- cleaned_data %>%
      group_by(pemjot, pesex) %>%
      summarize(total = n()) %>%
      na.omit(more_one_job)
    
    #Plot
    more_one_job_plot_gender <- ggplot(na.omit(more_one_job)) + 
      geom_col(aes(x = pemjot, y = total, fill = pesex), position = "dodge", width = 0.4) +
      labs(title = "More than One Job in Total Sample by Gender", 
           x = "", y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold"))
    

    return(more_one_job_plot_gender)
    
  } else if (indicator == "Usual weekly hours at main job") {
      
    #Data
    usual_weekly_hours <- cleaned_data %>%
      group_by(pehrusl1, pesex) %>%
      summarize(total = n()) %>%
      na.omit(usual_weekly_hours)
    
    #Plot
    usual_weekly_hours_plot_gender <- ggplot(na.omit(usual_weekly_hours)) + 
      geom_col(aes(x = pehrusl1, y = total, fill = pesex), position = "dodge", width = 1.2) +
      labs(title = "Usual Hours Worked Weekly at Main Job by Gender", 
           x = "Usual weekly hours worked per week (-1 represents hours varying)", 
           y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold"))
    
    return(usual_weekly_hours_plot_gender)
    
  } else if (indicator == "Telephone access") {
      
    #Data
    telephone_house <- cleaned_data %>%
      group_by(hetelhhd, pesex) %>%
      summarize(total = n()) %>%
      na.omit(telephone_house)
    
    #Plot
    telephone_house_plot_gender <- ggplot(na.omit(telephone_house)) + 
      geom_col(aes(x = hetelhhd, y = total, fill = pesex), position = "dodge", width = 0.4) +
      labs(title = "Telephone in house/apartment by Gender", 
           x = "", 
           y = "Total Counts", fill = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold"))
    
    
    return(telephone_house_plot_gender)
    
  } else if (indicator == "Weekly earnings") {
    
    #Data
    weekly_earnings <- cleaned_data %>%
      group_by(pternwa, pesex) %>%
      summarize(total = n()) %>%
      na.omit(weekly_earnings)
    
    #Accounting for decimals 
    for (i in 1:nrow(weekly_earnings)) {
      weekly_earnings$pternwa[i] <- (weekly_earnings$pternwa[i] / 100)
    }
    
    #Plot
    weekly_earnings_plot_gender <- ggplot(na.omit(weekly_earnings)) + 
      geom_point(aes(x = pternwa, y = total, color = pesex), position = "dodge") +
      labs(title = "Weekly Earnings by Gender", 
           x = "Weekly Earnings (Dollars)", 
           y = "Total Counts", colour = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold"))
    
    return(weekly_earnings_plot_gender)
  
  } else if (indicator == "Total annual paid weeks") {
    
    #Data
    paid_weeks <- cleaned_data %>%
      group_by(peernwkp, pesex) %>%
      summarize(total = n()) %>%
      na.omit(paid_weeks)

    #Plot
    paid_weeks_plot_gender <- ggplot(na.omit(paid_weeks)) + 
      geom_point(aes(x = peernwkp, y = total, color = pesex)) +
      labs(title = "Paid Weeks in Year by Gender", 
           x = "Weeks", 
           y = "Total Counts", colour = "Gender") + 
      scale_fill_discrete(labels = c("Male", "Female"),, type = c("#62c8d3", "#007191" )) +
      theme_minimal() +
      theme(plot.title = element_text(face = "bold"))
    
    return(paid_weeks_plot_gender)

    #If input is not an indictor, print error
  } else {
      stop ("The indicator you have selected is not an option")
    }
  
}
