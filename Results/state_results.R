#This script creates an empty results dataframe and uses loops to run the state test function for each indicator and each state, and then assess the significance of the results 

#Creates an empty results dataframe
state_results_dataset <- data.frame(
  states = c("AL", "AK", "AZ", "AR", "CA", "CO", "CT", "DE", "DC",
             "FL", "GA", "HI", "ID", "IL", "IN", "IA", "KS", "KY",
             "LA", "ME", "MD", "MA", "MI", "MN", "MS", "MO", "MT",
             "NE", "NV", "NH", "NJ", "NM", "NY", "NC", "ND", "OH",
             "OK", "OR", "PA", "RI", "SC", "SD", "TN", "TX", "UT",
             "VT", "VA", "WA", "WV", "WI", "WY"),
  "Level of educational attainment" = c(1:51),
  "College credit completed" = c(1:51),
  "Minimum wage flag" = c(1:51),
  "Duration of job seeking" = c(1:51),
  
  #Dataset is too small too compute
  "Duration of layoff" = rep("Unable to compute", 51),
  
  "Reason for unemployment" = c(1:51),
  "More than one job" = c(1:51),
  "Usual weekly hours at main job" = c(1:51),
  "Telephone access" = c(1:51),
  "Weekly earnings" = c(1:51),
  
  #Dataset is too small to compute
  "Total annual paid weeks" = rep("Unable to compute", 51)
)
state_results_dataset

#Running the tests
for(i in 1:51) {
  state <- state_results_dataset$states[i]
  
  #Education
  state_results_dataset$Level.of.educational.attainment[i] <- 
    state_gender_test_function("Level of educational attainment", state)
  
  #College credit
  state_results_dataset$College.credit.completed[i] <- 
    state_gender_test_function("College credit completed", state)
  
  #Minimum wage
  state_results_dataset$Minimum.wage.flag[i] <- 
    state_gender_test_function("Minimum wage flag", state)
  
  #Job seeking duration
  state_results_dataset$Duration.of.job.seeking[i] <- 
    state_gender_test_function("Duration of job seeking", state)
  
  #Duration of layoff skipped due to there not being enough observations to run test
  
  #Reason for unemployment
  state_results_dataset$Reason.for.unemployment[i] <- 
    state_gender_test_function("Reason for unemployment", state)
  
  #More than one job
  state_results_dataset$More.than.one.job[i] <- 
    state_gender_test_function("More than one job", state)
  
  #Usual weekly hours
  state_results_dataset$Usual.weekly.hours.at.main.job[i] <- 
    state_gender_test_function("Usual weekly hours at main job", state)
  
  #Telephone access
  state_results_dataset$Telephone.access[i] <- 
    state_gender_test_function("Telephone access", state)
  
  #Weekly earnings
  state_results_dataset$Weekly.earnings[i] <- 
    state_gender_test_function("Weekly earnings", state)
  
  #Total paid weeks skipped due to there not being enough observations to run test
  
}

state_results_dataset[state_results_dataset == "NaN"] <- "Unable to compute"
state_results_dataset

for(i in 1:51) {
  if(state_results_dataset$Level.of.educational.attainment[i] == "Unable to compute") {
    state_results_dataset$Level.of.educational.attainment[i] <- "Unable to compute"
  } else if(state_results_dataset$Level.of.educational.attainment[i] > 0.05) {
    state_results_dataset$Level.of.educational.attainment[i] <- "Nonsignificant"
  } else {
    state_results_dataset$Level.of.educational.attainment[i] <- "Significant"
  }
  
  if(state_results_dataset$College.credit.completed[i] == "Unable to compute") {
    state_results_dataset$College.credit.completed[i] <- "Unable to compute"
  } else if(state_results_dataset$College.credit.completed[i] > 0.05) {
    state_results_dataset$College.credit.completed[i] <- "Nonsignificant"
  } else {
    state_results_dataset$College.credit.completed[i] <- "Significant"
  }
  
  if(state_results_dataset$Minimum.wage.flag[i] == "Unable to compute") {
    state_results_dataset$Minimum.wage.flag[i] <- "Unable to compute"
  } else if(state_results_dataset$Minimum.wage.flag[i] > 0.05) {
    state_results_dataset$Minimum.wage.flag[i] <- "Nonsignificant"
  } else {
    state_results_dataset$Minimum.wage.flag[i] <- "Significant"
  }
  
  if(state_results_dataset$Duration.of.job.seeking[i] == "Unable to compute") {
    state_results_dataset$Duration.of.job.seeking[i] <- "Unable to compute"
  } else if(state_results_dataset$Duration.of.job.seeking[i] > 0.05) {
    state_results_dataset$Duration.of.job.seeking[i] <- "Nonsignificant"
  } else {
    state_results_dataset$Duration.of.job.seeking[i] <- "Significant"
  }
  
  #Skipped duration of layoff due to there not being enough observations
  
  if(state_results_dataset$Reason.for.unemployment[i] == "Unable to compute") {
    state_results_dataset$Reason.for.unemployment[i] <- "Unable to compute"
  } else if (state_results_dataset$Reason.for.unemployment[i] < 0.05) {
    state_results_dataset$Reason.for.unemployment[i] <- "Significant"
  } else {
    state_results_dataset$Reason.for.unemployment[i] <- "Nonsignificant"
  }
  
  
  if(state_results_dataset$More.than.one.job[i] == "Unable to compute") {
    state_results_dataset$More.than.one.job[i] <- "Unable to compute"
  }
  else if(state_results_dataset$More.than.one.job[i] > 0.05) {
    state_results_dataset$More.than.one.job[i] <- "Nonsignificant"
  } else {
    state_results_dataset$More.than.one.job[i] <- "Significant"
  }
  
  if(state_results_dataset$Usual.weekly.hours.at.main.job[i] == "Unable to compute") {
    state_results_dataset$Usual.weekly.hours.at.main.job[i] <- "Unable to compute"
  } else if(state_results_dataset$Usual.weekly.hours.at.main.job[i] > 0.05) {
    state_results_dataset$Usual.weekly.hours.at.main.job[i] <- "Nonsignificant"
  } else {
    state_results_dataset$Usual.weekly.hours.at.main.job[i] <- "Significant"
  }
  
  if(state_results_dataset$Telephone.access[i] == "Unable to compute") {
    state_results_dataset$Telephone.access[i] <- "Unable to compute"
  } else if(state_results_dataset$Telephone.access[i] > 0.05) {
    state_results_dataset$Telephone.access[i] <- "Nonsignificant"
  } else {
    state_results_dataset$Telephone.access[i] <- "Significant"
  }
  
  if(state_results_dataset$Weekly.earnings[i] == "Unable to compute") {
    state_results_dataset$Weekly.earnings[i] <- "Unable to compute"
  } else if(state_results_dataset$Weekly.earnings[i] > 0.05) {
    state_results_dataset$Weekly.earnings[i] <- "Nonsignificant"
  } else {
    state_results_dataset$Weakly.earnings[i] <- "Significant"
  } 
  
  #Skipped total annual paid weeks due to there not being enough observations 
  
}

#This is the completed dataset
state_results_dataset

#Convert the dataset result to csv file 
write.csv(state_results_dataset, file = "state_results_dataset.csv", row.names = FALSE)
