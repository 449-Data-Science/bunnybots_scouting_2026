#Logo(Make Nyckoe Do This)
#Scouting Streak(Hard to do, procrastinate as long as possible)
#Individual Comments
#Score Boxplots
#make oven/points work(make Nyckoe do this)

library(tidyverse)
library(ggplot2)

individual_carrots_graph <- function(raw, team_selected, r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% r_alliance, "red", "blue")
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            `Level 1 Carrots` = mean(tele_carrots_l1, na.rm = TRUE), 
            `Level 2 Carrots` = mean(tele_carrots_l2, na.rm = TRUE), 
            `Level 3 Carrots` = mean(tele_carrots_l3, na.rm = TRUE)
        ) |> 
        pivot_longer(
            cols = c(`Level 1 Carrots`, `Level 2 Carrots`, `Level 3 Carrots`),
            names_to = "Locations",
            values_to = "Carrots"
            ) |>
        mutate(
            Locations = factor(
                Locations, 
                levels = c(
                    "Level 3 Carrots", 
                    "Level 2 Carrots", 
                    "Level 1 Carrots")
                )
        )
    
    ggplot(
        data = data,
        mapping = aes(x = factor(team, levels = team_levels), y = Carrots, color = Locations, fill = Locations)
    ) +
    geom_bar(stat = "identity") +
    theme_bw() + 
    labs(x = "Team", y = "Carrots") +
    {if(is_match)
          theme(
            axis.text.x = element_text(
                color = label_colors
            )
        )
    else
        theme(
            axis.text.x = element_text(
                color = "#a7000a"
           ),
           axis.text.y = element_text(
               color = "#a7000a"
           )
       )
        
    }
}

individual_cakes_graph <- function(raw,team_selected,r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% r_alliance, "red", "blue")
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            `Level 1 Cakes` = mean(tele_cakes_l1, na.rm = TRUE), 
            `Level 2 Cakes` = mean(tele_cakes_l2, na.rm = TRUE), 
            `Level 3 Cakes` = mean(tele_cakes_l3, na.rm = TRUE)
        ) |> 
        pivot_longer(
            cols = c(
                `Level 1 Cakes`, 
                `Level 2 Cakes`, 
                `Level 3 Cakes`
                ), 
            names_to = "Locations", 
            values_to = "Cakes"
        ) |>
        mutate(
            Locations = factor(
                Locations, 
                levels = c(
                    "Level 3 Cakes", 
                    "Level 2 Cakes", 
                    "Level 1 Cakes")
            )
        )
    ggplot(
        data = data,
        mapping = aes(
            x = factor(team, levels = team_levels),
            y = Cakes,
            color = Locations,
            fill = Locations
        )
    ) +
        geom_bar(stat = "identity") + 
        theme_bw() + 
        labs(x = "Team", y = "Cakes") +
        {if(is_match)
            theme(
                axis.text.x = element_text(
                    color = label_colors
                )
            )
            else
                theme(
                    axis.text.x = element_text(
                        color = "#a7000a"
                    ),
                    axis.text.y = element_text(
                        color = "#a7000a"
                    )
                )
            
        }
}

individual_problems_graph <- function(raw,team_selected,r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% r_alliance, "red", "blue")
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
        mapping = aes(y = Count, x = factor(team, levels = team_levels), color = Problems, fill = Problems),
    ) +
        geom_bar(stat = "identity") +
        theme_bw() + 
        labs(x = "Team" , y = "Count") + 
        {if(is_match)
            theme(
                axis.text.x = element_text(
                    color = label_colors
                )
            )
        else
            theme(
                axis.text.x = element_text(
                    color = "#a7000a"
                ),
                axis.text.y = element_text(
                    color = "#a7000a"
                )
            )
            
        }
}

individual_defense_graph <- function(raw,team_selected,r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% r_alliance, "red", "blue")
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
        mapping = aes(y = Count, x = factor(team, levels = team_levels), color = Defense, fill = Defense),
    ) +
        geom_bar(stat = "identity") +
        theme_bw() + 
        labs(x = "Team", y = "Strategy") +
        {if(is_match)
            theme(
                axis.text.x = element_text(
                    color = label_colors
                )
            )
        else
            theme(
                axis.text.x = element_text(
                    color = "#a7000a"
                ),
                axis.text.y = element_text(
                    color = "#a7000a"
                )
            )
            
        }
}

individual_intake_graph <- function(raw,team_selected,r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% r_alliance, "red", "blue")
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarize(
            `Kitchen Intake` = mean(kitchen_intake, na.rm = TRUE), 
            `Neutral Intake` = mean(neutral_intake, na.rm = TRUE), 
            `Source Intake` = mean(source_intake, na.rm = TRUE)
        ) |> 
        pivot_longer(cols = c(`Kitchen Intake`, `Neutral Intake`, `Source Intake`), names_to = "Intake Locations", values_to = "Carrots/Cakes Intaked")
    ggplot(
        data = data,
        mapping = aes(x = factor(team, levels = team_levels), y = `Carrots/Cakes Intaked`, color = `Intake Locations`, fill = `Intake Locations`),
    ) +
        geom_bar(stat = "identity") +
        theme_bw() + 
        labs(x = "Team", y = "Pieces Intaken") +
        {if(is_match)
            theme(
                axis.text.x = element_text(
                    color = label_colors
                )
            )
        else
            theme(
                axis.text.x = element_text(
                    color = "#a7000a"
                ),
                axis.text.y = element_text(
                    color = "#a7000a"
                )
            )
            
        }

}

individual_driver_rating_graph <- function(raw, team_selected,r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    data <- raw |>
        filter(team %in% team_selected)
    
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% b_alliance, "blue", ifelse(is_match,"red","#a7000a"))
    
    ggplot(data, aes(x = match, y = driver_rating, color = factor(team, levels = team_levels))) +
        geom_line() +
        geom_point() +
        facet_wrap(factor(data$team, levels = team_levels)) + 
        theme_bw() +
        scale_y_continuous(breaks = unique(data$match)) +
        coord_cartesian(xlim = c(0, 20), ylim = c(0, 5)) +
        scale_color_manual(values = label_colors) +
        labs(x = "Match", y = "Driver Rating") +
        theme(legend.position = "none")
}

data_table <- function(raw){
    data <- raw |>
        group_by(team) |>
        summarise(
            `Auto Pantry` = round(mean(auto_pantry, na.rm = TRUE),2),
            `Auto Oven` = round(mean(auto_oven, na.rm = TRUE),2),
            `Auto Cakes` = round(mean(auto_cakes, na.rm = TRUE),2),
            `Kitchen Intake` = round(mean(kitchen_intake, na.rm = TRUE),2),
            `Neutral Intake` = round(mean(neutral_intake, na.rm = TRUE),2),
            `Source Intake` = round(mean(source_intake, na.rm = TRUE),2),
            `Tele Carrots l1` = round(mean(tele_carrots_l1, na.rm = TRUE),2),
            `Tele Carrots l2` = round(mean(tele_carrots_l2, na.rm = TRUE),2),
            `Tele Carrots l3` = round(mean(tele_carrots_l3, na.rm = TRUE),2),
            `Tele Carrots Oven` = round(mean(tele_carrots_oven, na.rm = TRUE),2),
            `Carrot Haul` = round(mean(carrot_haul, na.rm = TRUE),2),
            `Tele Cakes l1` = round(mean(tele_cakes_l1, na.rm = TRUE),2),
            `Tele Cakes l2` = round(mean(tele_cakes_l2, na.rm = TRUE),2),
            `Tele Cakes l3` = round(mean(tele_cakes_l3, na.rm = TRUE),2),
            `Tele Cakes Oven` = round(mean(tele_cakes_oven, na.rm = TRUE),2),
            `Cake Haul` = round(mean(cake_haul, na.rm = TRUE),2),
            `Defensive Rating` = round(mean(defensive_rating, na.rm = TRUE),2),
            `Scoring Effectiveness` = round(mean(scoring_effectiveness, na.rm = TRUE),2),
            `Driver Rating` = round(mean(driver_rating, na.rm = TRUE),2),
            `Taxi` = round(mean(taxi, na.rm = TRUE),2),
            `Park` = round(mean(taxi, na.rm = TRUE),2),
        )
            datatable(
        data,
        options = list(
            #pageLength = 300,
            scrollX = TRUE,
            scrollY = 500,
            pageLength = nrow(data)
            
        ),
        rownames = FALSE,
        caption = tags$caption(
            style = "caption-side: top; text-align: left; color: pink; font-size: 350%; font-weight: bold;",
            "Team Data"
        )
        
        
    )
}

match_data_table <- function(raw, team_selected){
    data <- raw |>
        filter(team %in% team_selected)|> 
        group_by(team) |>
        summarise(
            `Auto Pantry` = round(mean(auto_pantry, na.rm = TRUE),2),
            `Auto Oven` = round(mean(auto_oven, na.rm = TRUE),2),
            `Auto Cakes` = round(mean(auto_cakes, na.rm = TRUE),2),
            `Kitchen Intake` = round(mean(kitchen_intake, na.rm = TRUE),2),
            `Neutral Intake` = round(mean(neutral_intake, na.rm = TRUE),2),
            `Source Intake` = round(mean(source_intake, na.rm = TRUE),2),
            `Tele Carrots l1` = round(mean(tele_carrots_l1, na.rm = TRUE),2),
            `Tele Carrots l2` = round(mean(tele_carrots_l2, na.rm = TRUE),2),
            `Tele Carrots l3` = round(mean(tele_carrots_l3, na.rm = TRUE),2),
            `Tele Carrots Oven` = round(mean(tele_carrots_oven, na.rm = TRUE),2),
            `Carrot Haul` = round(mean(carrot_haul, na.rm = TRUE),2),
            `Tele Cakes l1` = round(mean(tele_cakes_l1, na.rm = TRUE),2),
            `Tele Cakes l2` = round(mean(tele_cakes_l2, na.rm = TRUE),2),
            `Tele Cakes l3` = round(mean(tele_cakes_l3, na.rm = TRUE),2),
            `Tele Cakes Oven` = round(mean(tele_cakes_oven, na.rm = TRUE),2),
            `Cake Haul` = round(mean(cake_haul, na.rm = TRUE),2),
            `Defensive Rating` = round(mean(defensive_rating, na.rm = TRUE),2),
            `Scoring Effectiveness` = round(mean(scoring_effectiveness, na.rm = TRUE),2),
            `Driver Rating` = round(mean(driver_rating, na.rm = TRUE),2),
            `Taxi` = round(mean(taxi, na.rm = TRUE),2),
            `Park` = round(mean(taxi, na.rm = TRUE),2),
        )
    datatable(
        data,
        options = list(
            scrollX = TRUE,
            scrollY = ncol(data)*13.5 ,
            pageLength = nrow(data)
            
        ),
        rownames = FALSE,
        caption = tags$caption(
            style = "caption-side: top; text-align: left; color: pink; font-size
            : 350%; font-weight: bold;","Match Data Table"
        )
            
        
    )
}

individual_data_table <- function(raw, team_selected){
    data <- raw |>
        filter(team %in% team_selected)|> 
        group_by(team) |>
        summarise(
            `Auto Pantry` = round(mean(auto_pantry, na.rm = TRUE),2),
            `Auto Oven` = round(mean(auto_oven, na.rm = TRUE),2),
            `Auto Cakes` = round(mean(auto_cakes, na.rm = TRUE),2),
            `Kitchen Intake` = round(mean(kitchen_intake, na.rm = TRUE),2),
            `Neutral Intake` = round(mean(neutral_intake, na.rm = TRUE),2),
            `Source Intake` = round(mean(source_intake, na.rm = TRUE),2),
            `Tele Carrots l1` = round(mean(tele_carrots_l1, na.rm = TRUE),2),
            `Tele Carrots l2` = round(mean(tele_carrots_l2, na.rm = TRUE),2),
            `Tele Carrots l3` = round(mean(tele_carrots_l3, na.rm = TRUE),2),
            `Tele Carrots Oven` = round(mean(tele_carrots_oven, na.rm = TRUE),2),
            `Carrot Haul` = round(mean(carrot_haul, na.rm = TRUE),2),
            `Tele Cakes l1` = round(mean(tele_cakes_l1, na.rm = TRUE),2),
            `Tele Cakes l2` = round(mean(tele_cakes_l2, na.rm = TRUE),2),
            `Tele Cakes l3` = round(mean(tele_cakes_l3, na.rm = TRUE),2),
            `Tele Cakes Oven` = round(mean(tele_cakes_oven, na.rm = TRUE),2),
            `Cake Haul` = round(mean(cake_haul, na.rm = TRUE),2),
            `Defensive Rating` = round(mean(defensive_rating, na.rm = TRUE),2),
            `Scoring Effectiveness` = round(mean(scoring_effectiveness, na.rm = TRUE),2),
            `Driver Rating` = round(mean(driver_rating, na.rm = TRUE),2),
            `Taxi` = round(mean(taxi, na.rm = TRUE),2),
            `Park` = round(mean(taxi, na.rm = TRUE),2),
        )
    datatable(
        data,
        options = list(
            scrollX = TRUE,
            pageLength = nrow(data)
            
        ),
        rownames = FALSE,
        caption = tags$caption(
            style = "caption-side: top; text-align: left; color: pink; font-size
            : 350%; font-weight: bold;","Individual Data Table"
        )
        
        
    )
}

scouting_times_graph <- function(raw) {
    data <- raw |>
        group_by(scout) |>
        summarise(count = n()) |>
        mutate(scout = factor(scout), 
               scount = fct_reorder(scout, desc(count))
        )
    
    ggplot(data, aes(x = scout, y = count, color = scout, fill = scout)) +
        geom_bar(stat = "identity") +
      #  scale_y_continuous(breaks = seq(0, 1000, by = 5)) +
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
    labs(x = "Team", y = "Score") +
    theme_bw()
}

individual_endgame_carrots_graph <- function(raw,team_selected,r_alliance=c(), b_alliance=c(), is_match=FALSE) {
    team_levels <- if (is_match) c(r_alliance, b_alliance) else unique(data$team)
    label_colors <- ifelse(team_levels %in% r_alliance, "red", "blue")
    data <- raw |>
        filter(team %in% team_selected) |>
        group_by(team) |>
        summarise(
            `Parked Carrots` = mean(carrot_haul),
            `Parked Cakes` = mean(cake_haul)
        ) |>
        pivot_longer(
            cols = c(`Parked Carrots`, `Parked Cakes`),
            names_to = "Parks",
            values_to = "Count"
        )
    
    ggplot(
        data = data,
        mapping = aes(x = factor(team, levels = team_levels),y = Count, color = Parks, fill = Parks),
    ) +
    geom_bar(stat = "identity") +
    theme_bw() + 
    labs(x = "Team", y = "Count") +
        {if(is_match)
            theme(
                axis.text.x = element_text(
                    color = label_colors
                )
            )
        else
            theme(
                axis.text.x = element_text(
                color = "#a7000a"
                ),
                axis.text.y = element_text(
                    color = "#a7000a"
                )
            )
            
        }
}



