library(tidyverse)

url <- "https://blair-robot-449.shinyapps.io/the_bunnybots_alliance/api/matches/qualification?format=csv"
scout_path <- "data/scout_data.csv"
output_path <- "data/data.csv"

tba_raw <- read.csv(url)
scout_data <- read_csv(scout_path)

tba_data <- tba_raw |>
    pivot_longer(
        cols = matches("_(R|B)[1-3]$"),
        names_to = c(".value", "robot"),
        names_pattern = "^(.*)_((?:R|B)[1-3])$"
    ) |>
    select(
        match_number, red1, red2, red3, blue1, blue2, blue3, 
        robot, taxi, park, carrot_haul, cake_haul
    ) |>
    mutate(
        team = case_when(
            robot == "R1" ~ red1,
            robot == "R2" ~ red2,
            robot == "R3" ~ red3,
            robot == "B1" ~ blue1,
            robot == "B2" ~ blue2,
            robot == "B3" ~ blue3
        )
    ) |>
    rename(match = match_number) |>
    select(match, team, robot, taxi, park, carrot_haul, cake_haul)

combined <- scout_data |>
    left_join(tba_data, by = c("match", "robot")) |>
    select(!team.y) |>
    rename(team = team.x)

write_csv(combined, file = output_path)

