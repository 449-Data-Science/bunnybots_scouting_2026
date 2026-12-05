#Logo(Make Nyckoe Do This)
#Scouting Streak(Hard to do, procrastinate as long as possible)
#Individual Comments
#Score Boxplots
#make oven/points work(make Nyckoe do this)

library(tidyverse)
library(ggplot2)

individual_carrots_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            tele_carrots_l1 = mean(tele_carrots_l1, na.rm = TRUE), 
            tele_carrots_l2 = mean(tele_carrots_l2, na.rm = TRUE), 
            tele_carrots_l3 = mean(tele_carrots_l3, na.rm = TRUE)
        ) |> 
        pivot_longer(cols = c(tele_carrots_l1, tele_carrots_l2, tele_carrots_l3), names_to = "Locations", values_to = "Carrots")
    
    ggplot(
        data = data,
        mapping = aes(x = factor(team), y = Carrots, color = Locations, fill = Locations)
    ) +
    geom_bar(stat = "identity") +
    theme_bw() + 
    labs(x = "Team", y = "Carrots")
}

individual_problems_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            `No Show` = sum(grepl(1, as.character(problems)), na.rm = FALSE),
            `No Problems` = sum(grepl(2, as.character(problems)), na.rm = FALSE),
            `Died` = sum(grepl(3, as.character(problems)), na.rm = FALSE),
            `A-Stop` = sum(grepl(4, as.character(problems)), na.rm = FALSE),
            `Browned Out` = sum(grepl(5, as.character(problems)), na.rm = FALSE),
            `E-Stop` = sum(grepl(6, as.character(problems)), na.rm = FALSE),
            `Parts Fell Off` = sum(grepl(7, as.character(problems)), na.rm = FALSE)
        ) |> 
        pivot_longer(
            cols = c(
                `No Show`, `No Problems`, `Died`, `A-Stop`,`E-Stop`,`Browned Out`,`Parts Fell Off`)
                ,names_to = "Problems"
                ,values_to = "Count"
                )
    ggplot(
        data = data,
        mapping = aes(y = Count, x = factor(team), color = Problems, fill = Problems),
    ) +
        geom_bar(stat = "identity") +
        theme_bw() + 
        labs(x = "Team" , y = "Count")
}

individual_defense_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            `Thievery` = sum(grepl(1, as.character(defensive_strategy)), na.rm = FALSE),
            `Depot Defense` = sum(grepl(2, as.character(defensive_strategy)), na.rm = FALSE),
            `Neutral Zone Defense` = sum(grepl(3, as.character(defensive_strategy)), na.rm = FALSE),
            `Ramp Defense` = sum(grepl(4, as.character(defensive_strategy)), na.rm = FALSE),
            `Robot-Robot Defense` = sum(grepl(5, as.character(defensive_strategy)), na.rm = FALSE),
        ) |> 
        pivot_longer(
            cols = c(
                `Thievery`, `Depot Defense`, `Neutral Zone Defense`, `Ramp Defense`,`Robot-Robot Defense`)
            ,names_to = "Defense"
            ,values_to = "Count"
        )
    ggplot(
        data = data,
        mapping = aes(y = Count, x = factor(team), color = Defense, fill = Defense),
    ) +
        geom_bar(stat = "identity") +
        theme_bw() + 
        labs(x = "Team", y = "Strategy")
}

individual_cakes_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            tele_cakes_l1 = mean(tele_cakes_l1, na.rm = TRUE), 
            tele_cakes_l2 = mean(tele_cakes_l2, na.rm = TRUE), 
            tele_cakes_l3 = mean(tele_cakes_l3, na.rm = TRUE)
        ) |> 
        pivot_longer(cols = c(tele_cakes_l1, tele_cakes_l2, tele_cakes_l3), names_to = "Locations", values_to = "Cakes")
    ggplot(
        data = data,
        mapping = aes(x = factor(team), y = Cakes, color = Locations, fill = Locations)
    ) +
        geom_bar(stat = "identity") + 
        theme_bw() + 
        labs(x = "Team", y = "Cakes")
}

individual_intake_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            kitchen_intake = mean(kitchen_intake, na.rm = TRUE), 
            neutral_intake = mean(neutral_intake, na.rm = TRUE), 
            source_intake = mean(source_intake, na.rm = TRUE)
        ) |> 
        pivot_longer(cols = c(kitchen_intake, neutral_intake, source_intake), names_to = "Intake Locations", values_to = "Carrots/Cakes Intaked")
    ggplot(
        data = data,
        mapping = aes(x = factor(team), y = `Carrots/Cakes Intaked`, color = `Intake Locations`, fill = `Intake Locations`),
    ) +
        geom_bar(stat = "identity") +
        theme_bw() + 
        labs(x = "Team", y = "Pieces Intaken")

}

individual_driver_rating_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected)
    
    ggplot(data, aes(x = match, y = driver_rating)) +
        geom_line() +
        geom_point() +
        facet_wrap(data$team) + 
        theme_bw() +
        scale_y_continuous(breaks = unique(match)) +
        coord_cartesian(xlim = c(0, 20), ylim = c(0, 5)) +
        labs(x = "Match", y = "Driver Rating")
}

scouting_times_graph <- function(raw) {
    data <- raw |>
        group_by(scout) |>
        summarise(count = n()) |>
        mutate(scout = factor(scout), 
               scout = fct_reorder(scout, desc(count))
        )
    
    ggplot(data, aes(x = scout, y = count, color = scout, fill = scout)) +
        geom_bar(stat = "identity") +
        scale_y_continuous(breaks = seq(0, 1000, by = 5)) +
        theme_bw() +
        labs(y = "Count", x = "Scouter Initials")
    
}

scouting_yap_graph <- function(raw) {
    
    data <- raw |>
        group_by(scout) |> 
        summarize(yapping_average = mean(nchar(comments))) |>
        mutate(scout = factor(scout), 
               scout = fct_reorder(scout, desc(yapping_average))
        )
        
        ggplot(data, aes(x = scout, y = yapping_average, color = scout, fill = scout)) +
            geom_bar(stat = "identity") +
            scale_y_continuous(breaks = seq(0, 1000, by = 5)) +
            theme_bw() +
            labs(y = "Count", x = "Scouter Yap Count")
    
}

total_score <- function(raw){
data <- raw |>
    group_by(team) |> 
    summarise(
        taxi = mean(taxi),
        auto_pantry = mean(auto_pantry),
        auto_oven = mean(auto_oven),
        tele_cakes_l1 = mean(tele_cakes_l1),
        tele_cakes_l2 = mean(tele_cakes_l2),
        tele_cakes_l3 = mean(tele_cakes_l3),
        tele_cakes_oven = mean(tele_cakes_oven),
        tele_carrots_l1 = mean(tele_carrots_l1),
        tele_carrots_l2 = mean(tele_carrots_l2),
        tele_carrots_l3 = mean(tele_carrots_l3),
        tele_carrots_oven = mean(tele_carrots_oven),
        park = mean(park),
        parked_cakes = mean(parked_cakes),
        parked_carrots = mean(parked_carrots)
    ) |> 
    mutate(
        tot_auto = auto_pantry * 4 + auto_oven * 2,
        tot_endgame = park * 2 + parked_carrots + parked_cakes * 3,
        tot_tele_pantry = tele_cakes_l1 * 8 + 
            tele_cakes_l2 * 10 + tele_cakes_l3 * 12 + tele_carrots_l1 * 3 + 
            tele_carrots_l2 * 4 + tele_carrots_l3 * 5,
        tot_tele_oven = tele_carrots_oven * 2 + tele_cakes_oven,
        tot_tele = tot_tele_pantry + tot_tele_oven,
        tot_score = tot_auto + tot_endgame + tot_tele,
        team = factor(team),
        team = fct_reorder(team, desc(tot_score))
    ) |>
    select(c("team", "tot_auto", "tot_tele_pantry", "tot_tele_oven", "tot_endgame", "tot_score")) |>
    pivot_longer(cols = c("tot_auto", "tot_tele_pantry", "tot_tele_oven", "tot_endgame"), 
                 names_to = "Phase",
                 values_to = "Score"
                 )
ggplot(data, aes(fill = Phase, x = team, y = Score)) +
    geom_bar(position = "stack", stat = "identity") + 
    coord_flip() + 
    labs(x = "Team", y = "Score")
}

individual_endgame_carrots_graph <- function(raw,team_selected) {
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarise(
            parked_carrots = mean(carrot_haul),
            parked_cakes = mean(cake_haul)
        ) |>
        pivot_longer(
            cols = c(parked_carrots, parked_cakes),
            names_to = "Parks",
            values_to = "Count"
        )
    
    ggplot(
        data = data,
        mapping = aes(factor(team), Count, color = Parks, fill = Parks),
    ) +
    geom_bar(stat = "identity") +
    theme_bw() + 
    labs(x = "Team", y = "Count")
}



