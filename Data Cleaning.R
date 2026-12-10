census <- read.csv("~/Desktop/STAT 1560/Misc/oct26pub.csv")

#Selecting variables of interest
cleaned_data <- census %>% select(pesex, gereg, gediv, gestfips, gtco, gtmetsta,
                                  prtage, peeduca, pemjot, pehrusl1, pelkdur, prhrusl, 
                                  prernmin, pecyc, hetelhhd, pelaydur, pruntype, 
                                  pternh1c, pternwa, peernwkp)

#Create gender factor (male/female)
cleaned_data$pesex <- factor(cleaned_data$pesex, levels = c(1, 2), labels = c("Male", "Female"))

#Create minimum wage factor (above/below)
cleaned_data$prernmin <- factor(cleaned_data$prernmin, levels = c(-1, 1), 
                                labels = c("Greater than $7.25", "$7.25 or less"))

#Create unemployment reason factor (lists reasons)
cleaned_data$pruntype <- factor(cleaned_data$pruntype, 
                                levels = c(1, 2, 3, 4, 5, 6),
                                labels = c("Job Loser/On Layoff", 
                                           "Other Job Loser",
                                           "Temp. Job Ended", "Job Leaver",
                                           "Re-entrant", "New-entrant"))

#Create more than one job factor (yes/no)
cleaned_data$pemjot <- factor(cleaned_data$pemjot, levels = c(1, 2), 
                              labels = c("Yes", "No"))

#Create telephone factor (yes/no)
cleaned_data$hetelhhd <- factor(cleaned_data$hetelhhd, levels = c(1, 2), 
                                labels = c("Yes", "No"))

#Create region factor
cleaned_data$gediv <- factor(cleaned_data$gediv, levels = c(1, 2, 3, 4, 5, 6,
                                                            7, 8, 9), 
                             labels = c("New England", "Middle Atlantic",
                                        "East North Central", "West North Central",
                                        "South Atlantic", "East South Central",
                                        "West South Central", "Mountain",
                                        "Pacific"))

#Create state factor
cleaned_data$gestfips <- factor(cleaned_data$gestfips, levels = c(1, 2, 4, 5, 6, 8, 9,
                                                                  10, 11, 12, 13, 15, 16, 
                                                                  17, 18, 19, 20, 21, 22, 23, 
                                                                  24, 25, 26, 27, 28, 29, 30,
                                                                  31, 32, 33, 34, 35, 36, 37, 
                                                                  38, 39, 40, 41, 42, 44, 45, 
                                                                  46, 47, 48, 49, 50, 51, 53, 
                                                                  54, 55, 56), 
                                labels = c("AL", "AK", "AZ", "AR", "CA", "CO", "CT", "DE", "DC",
                                           "FL", "GA", "HI", "ID", "IL", "IN", "IA", "KS", "KY",
                                           "LA", "ME", "MD", "MA", "MI", "MN", "MS", "MO", "MT",
                                           "NE", "NV", "NH", "NJ", "NM", "NY", "NC", "ND", "OH",
                                           "OK", "OR", "PA", "RI", "SC", "SD", "TN", "TX", "UT",
                                           "VT", "VA", "WA", "WV", "WI", "WY"))

#Removing -1 values, which indicates missing
cleaned_data[cleaned_data == -1] <- NA
