fluidPage(
    theme = bs_theme(
        version = 5,
        preset = "flatly",
    ),
    navbarPage(
        title = "Shiny App",
        tabPanel(
            title = "Main",
            plotOutput("tot_score")
        ),
        tabPanel(
            title = "Individual",
            page_sidebar(
                sidebar = sidebar(
                    virtualSelectInput("team_selected", label = "Select a Team", choices = NULL)
                ),
                
                layout_columns(
                    value_box(title = "Oven Carrots", value = textOutput("oven_carrots_value")),
                    value_box(title = "Oven Cakes", value = textOutput("oven_cakes_value")),
                    value_box(title = "Points", value = textOutput("points_value"))
                ),
                layout_columns(
                    card(
                        card_header("Carrot Plot"),
                        plotOutput("carrots")
                    ),
                    card(
                        card_header("Cake Plot"),
                        plotOutput("cakes"),
                    ),
                ),
                layout_columns(
                card(
                    card_header("Intake Plot"),
                    plotOutput("intake"),
                ),
                card(
                    card_header("Driver Rate Plot"),
                    plotOutput("driver_rating")
                )
                ),
                layout_columns(
                    card(
                        card_header("Problems Plot"),
                        plotOutput("problems"),
                    )
                ),
                layout_columns(
                    card(
                        card_header("Endgame Pieces"),
                        plotOutput("endgame_pieces")
                    )
                )
            )
        ),
        tabPanel(
            title = "Match",
        ),
        tabPanel(
            title = "Compare Teams",
            page_sidebar(
                sidebar = sidebar(
                    virtualSelectInput("team_selected_compare", label = "Select a Team", choices = NULL),
                    
                    #Does nothing, fix later
                    virtualSelectInput("phase_selected", label = "Select a Phase", choices = c("Auto", "Tele", "General"), multiple = TRUE)
                ),
                layout_columns(
                    value_box(title = "Oven Carrots", value = textOutput("oven_carrots_value_compare")),
                    value_box(title = "Oven Cakes", value = textOutput("oven_cakes_value_compare")),
                    value_box(title = "Points", value = textOutput("points_value_compare"))
                ),
                layout_columns(
                    card(
                        card_header("Carrot Plot"),
                        plotOutput("carrots_compare")
                    ),
                    card(
                        card_header("Cake Plot"),
                        plotOutput("cakes_compare"),
                    ),
                ),
                layout_columns(
                    card(
                        card_header("Intake Plot"),
                        plotOutput("intake_compare"),
                    ),
                    card(
                        card_header("Driver Rate Plot"),
                        plotOutput("driver_rating_compare")
                    )
                ),
                layout_columns(
                    card(
                        card_header("Problems Plot"),
                        plotOutput("problems_compare"),
                    )
                )
                
            )
        ),
    
        tabPanel(
            title = "Scouts",
            plotOutput("scout_times")
        )
        
        
    )
)
