library(shiny)
library(bslib)
library(shinyWidgets)
library(DT)

data <- read.csv("../data/data.csv")
match_data <- read.csv("../data/match_data.csv")
source("../Rookie Code/Helper_functions.R")
