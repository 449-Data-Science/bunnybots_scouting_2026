# Define server logic required to draw a histogram
function(input, output, session) {
    observe({
        teams <- sort(unique(data$team))
        matches <- sort(unique(match_data$match))
        updateVirtualSelect("match_selected", choices = matches)
        updateVirtualSelect("team_selected", choices = teams)
    })
    
    #Displays the individual Carrot Graph
    output$carrots <- renderPlot({
        individual_carrots_graph(data, input$team_selected)
    })
    
    #Displays the match Carrot Graph
    output$match_carrots <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_carrots_graph(data, match_teams, match_teams[1:3], match_teams[4:6], TRUE)
    })
    
    #Displays the individual Cake Graph
    output$cakes <- renderPlot({
        individual_cakes_graph(data, input$team_selected)
    })
    
    #Displays the match Cake Graph
    output$match_cakes <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_cakes_graph(data, match_teams, match_teams[1:3], match_teams[4:6], TRUE)
    })
    
    #Displays the individual Problems Graph
    output$problems <- renderPlot({
    individual_problems_graph(data, input$team_selected)
    })
    
    #Displays the match Problems Graph
    output$match_problems <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_problems_graph(data, match_teams,match_teams[1:3], match_teams[4:6],TRUE)
    })
    
    #Displays the individual Defense Graph
    output$defense <- renderPlot({
        individual_defense_graph(data, input$team_selected)
    })
    
    #Displays the match Defense Graph
    output$match_defense <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_defense_graph(data, match_teams, match_teams[1:3], match_teams[4:6],TRUE)
    })
    
    #Displays the individual Intake Graph
    output$intake <- renderPlot({
        individual_intake_graph(data, input$team_selected)
    })
    
    #Displays the match Intake Graph
    output$match_intake <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_intake_graph(data, match_teams,match_teams[1:3], match_teams[4:6],TRUE)
    })
    
    #Displays the individual Driver Rating Graph
    output$driver_rating <- renderPlot({
        individual_driver_rating_graph(data, input$team_selected, )
    })
    
    #Displays the match Driver Rating Graph
    output$match_driver_rating <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_driver_rating_graph(data, match_teams, match_teams[1:3], match_teams[4:6],TRUE)
    })
    
    #Displays the individual Endgame Pieces Graph
    output$endgame_pieces <- renderPlot({
        individual_endgame_carrots_graph(data, input$team_selected)
    })
    
    #Displays the match Endgame Pieces Graph
    output$match_endgame_pieces <- renderPlot({
        match_teams <- match_data|>
            filter(match == input$match_selected)|>
            pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
            pull(team)
        individual_endgame_carrots_graph(data, match_teams,match_teams[1:3], match_teams[4:6],TRUE)
    })
    
    #Displays the Total Score Graph
    output$tot_score <- renderPlot({
        total_score(data)
    })
    
    #Displays the Data Table
    output$big_df <- renderDT({
        data_table(data)
        })
    
    #Displays the Individual Data Table
    output$big_individual_df <- renderDT({
        individual_data_table(data,input$team_selected)
    })
    
    #Displays the Match Data Table
    output$big_match_df <- renderDT({
        match_teams <- match_data|>
        filter(match == input$match_selected)|>
        pivot_longer(cols = c(R1, R2, R3, B1, B2, B3), names_to = "robot", values_to = "team")|>
        pull(team)
        match_data_table(data,match_teams)
    })
    
    #Displays the Scouting Times Graph
    output$scout_times <- renderPlot({
        scouting_times_graph(data)
    })
    
    #Displays the 
    output$scout_yap <- renderPlot({
        scouting_yap_graph(data)
    })
    
    
    output$oven_carrots_value <- renderText({
        oven_carrots <- data |> 
            filter(team %in% input$team_selected) |>
            group_by(team) |>
            summarise(total_oven = round((mean(tele_carrots_oven) + mean(auto_oven)), digits = 1)) |> 
            pull(total_oven)
        
        return(paste(oven_carrots, collapse = ", "))
    })
    
    output$oven_cakes_value <- renderText({
        oven_cakes <- data |> 
            filter(team %in% input$team_selected) |> 
            group_by(team) |>
            summarise(total_cake_oven = round(mean(tele_cakes_oven), digits = 1)) |>
            pull(total_cake_oven) 
        
        return(paste(oven_cakes, collapse = ", "))
    })
    
    output$points_value <- renderText({
        points <- data |> 
            filter(team %in% input$team_selected) |>
            group_by(team) |>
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
        
        return(paste(as.character(points), collapse = ", "))
    })
    
    
}