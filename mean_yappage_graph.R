#average Words per scout 
library(tidyverse)

# Step 1: Mess with the data 

# how to assign a variable: num_scouts <- 34

raw <- read.csv("data/data.csv")

data <- raw |>   #data <- group_by(raw, )
    group_by(scout) |>
    summarize(yapping_average = length(comments))


#Step 2: Make the graph