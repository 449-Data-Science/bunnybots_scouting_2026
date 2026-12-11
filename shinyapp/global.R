library(shiny)
library(bslib)
library(shinyWidgets)
library(DT)

data <- read.csv("../data/data.csv")

match_data <- read.csv("../data/tba_data.csv") |>
    select(match, red1, red2, red3, blue1, blue2, blue3) |>
    rename(
        match = match, 
        R1 = red1, R2 = red2, R3 = red3, 
        B1 = blue1, B2 = blue2, B3 = blue3
        )

source("../Rookie Code/Helper_functions.R")
