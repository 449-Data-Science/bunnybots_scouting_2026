fluidPage(
    theme = bs_theme(
        version = 5,
        preset = "flatly",
    ),
    navbarPage(
        title = "Shiny App",
        tabPanel(
            title = "Main",
            plotOutput("tot_score"),
            DTOutput("big_df")
        ),
        tabPanel(
            title = "Compare Teams",
            page_sidebar(
                sidebar = sidebar(
                    virtualSelectInput("team_selected", label = "Select a Team", choices = NULL, multiple = TRUE)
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
                    ),
                    card(
                        card_header("Defense Plot"),
                        plotOutput("defense"),
                    )
                ),
                layout_columns(
                    card(
                        card_header("Endgame Pieces"),
                        plotOutput("endgame_pieces")
                    )
                ),
                layout_columns(
                    card(
                        card_body(fillable = FALSE),
                        DTOutput("big_individual_df")
                    )
                )
            )
        ),
        tabPanel(
            title = "Match",
            page_sidebar(
                sidebar = sidebar(
                    virtualSelectInput("match_selected", label = "Select a Match", choices = NULL)
                ),
                layout_columns(
                    card(
                        card_header("Carrot Plot"),
                        plotOutput("match_carrots")
                    ),
                    card(
                        card_header("Cake Plot"),
                        plotOutput("match_cakes"),
                    ),
                ),
                layout_columns(
                    card(
                        card_header("Intake Plot"),
                        plotOutput("match_intake"),
                    ),
                    card(
                        card_header("Driver Rate Plot"),
                        plotOutput("match_driver_rating")
                    )
                ),
                layout_columns(
                    card(
                        card_header("Problems Plot"),
                        plotOutput("match_problems"),
                    ),
                    card(
                        card_header("Defense Plot"),
                        plotOutput("match_defense"),
                    )
                ),
                layout_columns(
                    card(
                        card_header("Endgame Pieces"),
                        plotOutput("match_endgame_pieces")
                    )
                ),
                layout_columns(
                    DTOutput("big_match_df")
                )
            )
            
        ),
        
    
        tabPanel(
            title = "Scouts",
            plotOutput("scout_times"),
            plotOutput("scout_yap")
        )
        
        
    )
)
