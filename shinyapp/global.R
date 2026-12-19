library(shiny)
library(bslib)
library(tidyverse)
library(shinyWidgets)
library(DT)

data <- read.csv("../data/data.csv")

match_data <- read.csv("../data/tba_data.csv") |>
     select(match_number, red1, red2, red3, blue1, blue2, blue3) |>
     rename(
         match = match_number, 
         R1 = red1, R2 = red2, R3 = red3, 
         B1 = blue1, B2 = blue2, B3 = blue3
         )
#match_data <- read.csv("../data/REMOVE_THIS_BEFORE_THE_COMPETITION.csv")

source("../Rookie Code/Helper_functions.R")
