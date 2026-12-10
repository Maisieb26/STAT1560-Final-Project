#Starts with an empty results dataset, and the loops apply the functions to complete it

nation_results_dataset <- data.frame(
  indicator = c("Level of educational attainment",
                "College credit completed",
                "Minimum wage flag",
                "Duration of job seeking",
                "Duration of layoff",
                "Reason for unemployment",
                "More than one job",
                "Usual weekly hours at main job",
                "Telephone access",
                "Weekly earnings",
                "Total annual paid weeks"),
  result = c(NA)
)

for(i in 1:11) {
  
  nation_results_dataset$result[i] <-
    nation_gender_test_function(nation_results_dataset$indicator[i])
  
}

for(i in 1:11) {
  if (nation_results_dataset$result[i] < 0.05) {
    nation_results_dataset$significance[i] <- "Significant"
  } else {
    nation_results_dataset$significance[i] <- "Nonsignificant"
  }
}
