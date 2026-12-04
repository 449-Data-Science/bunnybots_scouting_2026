

# Define server logic required to draw a histogram
function(input, output, session) {
    observe({
        teams <- sort(unique(data$team))
        matches <- sort(unique(match_data$match))
        updateVirtualSelect("match_selected", choices = matches)
        updateVirtualSelect("team_selected", choices = teams)
    })
    
    output$carrots <- renderPlot({
        individual_carrots_graph(data, input$team_selected)
    })
    
    output$match_carrots <- renderPlot({
        match_teams <- match_data|>
            filter(match = input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_carrots_graph(data, match_teams)
    })
    
    output$cakes <- renderPlot({
        individual_cakes_graph(data, input$team_selected)
    })
    
    output$problems <- renderPlot({
    individual_problems_graph(data, input$team_selected)
    })
    
    output$defense <- renderPlot({
        individual_defense_graph(data, input$team_selected)
    })
    
    output$intake <- renderPlot({
        individual_intake_graph(data, input$team_selected)
    })
    
    output$driver_rating <- renderPlot({
        individual_driver_rating_graph(data, input$team_selected)
    })
    
    output$tot_score <- renderPlot({
        total_score(data)
    })
    
    output$scout_times <- renderPlot({
        scouting_times_graph(data)
    })
    
    output$scout_yap <- renderPlot({
        scouting_yap_graph(data)
    })
    
    output$oven_carrots_value <- renderText({
        oven_carrots <- data |> 
            filter(team == input$team_selected) |> 
            summarise(total_oven = round((mean(tele_carrots_oven) + mean(auto_oven)), digits = 1)) |>
            pull(total_oven)
        
        return(oven_carrots)
    })
    
    output$oven_cakes_value <- renderText({
        oven_cakes <- data |> 
            filter(team == input$team_selected) |> 
            summarise(total_cake_oven = round(mean(tele_cakes_oven), digits = 1)) |>
            pull(total_cake_oven)
        
        return(oven_cakes)
    })
    
    output$points_value <- renderText({
        points <- data |> 
            filter(team == input$team_selected) |>
            summarise(total_points = round(mean(
                    auto_pantry * 4 +
                    auto_oven * 2 + 
                    park * 2 + 
                    parked_carrots + 
                    parked_cakes * 3 + 
                    tele_cakes_l1 * 8 + 
                    tele_cakes_l2 * 10 + 
                    tele_cakes_l3 * 12 + 
                    tele_carrots_l1 * 3 + 
                    tele_carrots_l2 * 4 + 
                    tele_carrots_l3 * 5 + 
                    tele_carrots_oven * 2), digits = 1), 
                    na.rm = TRUE
            ) |>
            pull(total_points)
        
        return(as.character(points))
    })
    
    output$endgame_pieces <- renderPlot({
        individual_endgame_carrots_graph(data, input$team_selected)
    })
}
