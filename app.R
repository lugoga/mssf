library(shiny)
library(bslib)
library(ggplot2)
library(plotly)
library(DT)
library(dplyr)
library(tibble)
library(scales)

# ==========================================
# 1. Dataset Initialization
# ==========================================

# Stakeholders MCDA Dataset (69 entries)
stakeholders_db <- tribble(
  ~Stakeholder, ~LM, ~LL, ~RC, ~OC, ~RI, ~Description,
  "MLF", 5, 3, 4, 4, 5, "Ministry of Livestock and Fisheries - Primary statutory regulator.",
  "MTWARA DC", 5, 3, 4, 4, 5, "Mtwara District Council - Local government authority.",
  "MIKINDANI MC", 5, 3, 4, 4, 5, "Mikindani Municipal Council - Local authority.",
  "MPRU", 5, 3, 4, 4, 5, "Marine Parks and Reserves Unit - Legal manager of MBREMP.",
  "MTWARA RO", 5, 4, 3, 4, 5, "Mtwara Regional Office - Regional coordination and administration.",
  "TPDF", 5, 4, 4, 2, 5, "Tanzania People's Defence Force - Marine wing for border enforcement.",
  "SIDO", 4, 5, 4, 4, 4, "Small Industries Development Organisation - Livelihood capital support.",
  "PURA", 5, 4, 4, 3, 4, "Petroleum Upstream Regulatory Authority - Gas sector oversight.",
  "TFS", 5, 3, 4, 4, 4, "Tanzania Forest Services - Mangrove forest legal custodian.",
  "MBREMP", 5, 3, 3, 4, 5, "Mnazi Bay-Ruvuma Estuary Marine Park - Core local field unit.",
  "Cashew Board (CBT)", 5, 4, 4, 2, 4, "Cashew Board of Tanzania - Main agricultural sector lead.",
  "TARI NALIENDELE", 5, 4, 4, 4, 3, "Tanzania Agricultural Research Institute - Scientific research hub.",
  "NEMC", 5, 3, 3, 4, 5, "National Environment Management Council - Environmental regulator.",
  "RSCBWB", 5, 3, 3, 4, 5, "Ruvuma Southern Coast Basin Water Board - Upstream river basin lead.",
  "TPA", 5, 3, 4, 2, 4, "Tanzania Ports Authority - Operator of Mtwara deepwater port.",
  "DSFA", 4, 3, 4, 4, 4, "Deep Sea Fishing Authority - EEZ offshore regulator.",
  "TPDC", 5, 3, 4, 2, 3, "Tanzania Petroleum Development Corporation - Natural gas developer.",
  "Religious Faith Leaders", 3, 5, 3, 2, 5, "Faith organizations - High legitimacy, key community influencers.",
  "MAMKU", 4, 4, 4, 3, 3, "Mtwara Agricultural Marketing Cooperative Union - Cashew trading.",
  "TANECU", 4, 4, 4, 3, 3, "Tandahimba & Newala Cooperative Union - Agricultural coop.",
  "FETA", 4, 4, 3, 4, 3, "Fisheries Education and Training Agency - Local training college.",
  "Police", 5, 3, 3, 2, 3, "Tanzania Police Force (Marine Division) - Law enforcement.",
  "District & Local Courts", 5, 3, 3, 2, 3, "Judiciary - Core compliance and prosecution pathways.",
  "Influential Fishers", 2, 5, 3, 3, 5, "Traditional fishers - Key local leaders holding community trust.",
  "BEI groups", 3, 5, 2, 2, 5, "Beach Environmental Impact groups - Grassroots conservation.",
  "TASAC", 4, 3, 3, 2, 4, "Tanzania Shipping Agencies Corporation - Maritime shipping regulator.",
  "IUCN", 3, 4, 4, 3, 3, "International Union for Conservation of Nature - Technical advisor.",
  "TALIRI", 5, 3, 3, 3, 2, "Tanzania Livestock Research Institute - Coastal pasture support.",
  "TAFIRI", 5, 3, 1, 4, 3, "Tanzania Fisheries Research Institute - Primary science partner.",
  "Media", 2, 4, 3, 2, 5, "Local radio and journalists - Crucial public awareness channel.",
  "UDSM", 1, 3, 3, 5, 5, "University of Dar es Salaam - Academic and monitoring partner.",
  "DANGOTE", 1, 3, 5, 2, 4, "Dangote Cement - Major industrial employer in Mtwara.",
  "WWF", 1, 4, 4, 4, 3, "World Wide Fund for Nature - Active local conservation NGO.",
  "EU", 1, 4, 5, 3, 2, "European Union - Major development funding partner.",
  "SUA", 1, 3, 3, 4, 4, "Sokoine University of Agriculture - Forestry research partner.",
  "Fish Processors", 1, 5, 1, 2, 5, "Local private processing companies - Market access drivers.",
  "CFMAs", 2, 3, 1, 2, 5, "Collaborative Fisheries Management Areas - Local management block.",
  "TRADE AID", 1, 5, 2, 5, 2, "Trade Aid - Small scale trade and livelihood NGO.",
  "Youth Groups", 1, 5, 1, 1, 5, "Local youth associations - Essential labor for restoration.",
  "Women's Groups", 1, 5, 1, 1, 5, "Women seaweed collectives - Core livelihood anchors.",
  "Pastoralist Groups", 1, 2, 4, 1, 5, "Local livestock headers - Resource users on coastal margins.",
  "BMUs", 2, 3, 1, 1, 5, "Beach Management Units - Local village fisheries committees.",
  "LNG Investors", 1, 3, 3, 2, 4, "Multinational energy consortia - Large financial footprint.",
  "Fishers Cooperatives", 1, 3, 1, 3, 5, "Fishers coops - Economic groups for local gear transition.",
  "VNRCs", 2, 3, 1, 1, 4, "Village Natural Resource Committees - Forestry co-managers.",
  "VLCs", 2, 3, 1, 1, 4, "Village Liaison Committees - Statutory link to MBREMP.",
  "Salt Association", 1, 3, 1, 3, 4, "Local salt pan operators - Estuarine developers.",
  "1 ACRE", 1, 3, 4, 3, 1, "One Acre Fund - Agricultural microfinance support.",
  "MWANI", 1, 3, 3, 3, 2, "Mwani Tanzania - Commercial seaweed buying agent.",
  "CRDB", 1, 4, 4, 1, 1, "CRDB Bank - Leading local provider of micro-credit.",
  "AFO", 1, 3, 3, 4, 1, "Action for Development - Local social welfare NGO.",
  "ASUTA", 1, 3, 3, 4, 1, "ASUTA - Community health and livelihood organization.",
  "WCS", 1, 3, 3, 4, 1, "Wildlife Conservation Society - Benthic science support.",
  "MSOWAPU", 1, 4, 3, 2, 1, "Mtwara Society for Waste Management - Port pollution monitor.",
  "Kilimo Trust", 1, 3, 3, 3, 1, "Kilimo Trust - Agriculture value chain developer.",
  "NMB", 1, 4, 3, 1, 1, "NMB Bank - Major commercial financial provider.",
  "TADB", 1, 4, 3, 1, 1, "Tanzania Agricultural Development Bank - Climate loans provider.",
  "TNC", 1, 1, 4, 4, 1, "The Nature Conservancy - Global technical resource partner.",
  "WFP", 1, 2, 3, 4, 1, "World Food Programme - Livelihood adaptation partner.",
  "Kiwanda cha Korosho", 1, 2, 2, 1, 2, "Cashew Processing Factory - Key local industrial processor.",
  "National Museum", 1, 1, 3, 2, 1, "National Museum of Tanzania - Cultural heritage preservation.",
  "TWCC", 1, 2, 2, 1, 1, "Tanzania Women Chamber of Commerce - Women business network.",
  "TNCC", 1, 2, 2, 1, 1, "Tanzania National Chamber of Commerce - Local trade support.",
  "LANGO", 1, 2, 2, 1, 1, "Lindi & Mtwara NGO network - NGO coordination body.",
  "ECO2", 1, 2, 1, 2, 1, "ECO2 - Small scale environmental monitoring collective.",
  "Chimbende Enterprises", 1, 2, 1, 2, 1, "Chimbende - Smallholder cashew trading merchant.",
  "Ashraf Company", 1, 2, 1, 2, 1, "Ashraf - Local fish export trader.",
  "Alfa Crust", 1, 2, 1, 2, 1, "Alfa Crust - Local marine product processing center.",
  "Kiwanda cha Nondo", 1, 1, 2, 1, 1, "Nondo Steel Factory - Industrial manufacturing footprint."
)

# Benthic Habitats Baseline Dataset
habitats_db <- tibble(
  Class = c("Mangrove Forests", "Sandy Substrate", "Coral and Algal Reefs", 
            "Seagrass Meadows", "Rubble Habitats", "Rocky Reefs", "Microalgal Mats"),
  Area_km2 = c(98.98, 74.96, 45.40, 41.63, 34.61, 28.27, 1.45),
  Area_ha = c(9897.73, 7495.80, 4540.22, 4162.91, 3460.85, 2827.11, 145.22),
  Color = c("#14532d", "#eab308", "#f43f5e", "#10b981", "#b45309", "#64748b", "#84cc16")
)

# Strategic KPIs Dataset
kpi_db <- tibble(
  Level = c(
    rep("Goal", 2),
    rep("Outcome", 3),
    rep("Output", 4)
  ),
  Pillar = c(
    "Overall", "Overall",
    "Pillar I: Governance", "Pillar II: Financing", "Pillar III: Operations",
    "Pillar I: Governance", "Pillar II: Financing", "Pillar III: Operations", "Pillar III: Operations"
  ),
  Indicator = c(
    "Reef Fish Biomass in open-access zones",
    "Proportion of seascape under collaborative co-management",
    "Establishment and active session rate of the Mtwara Multi-Stakeholder Forum (M-SSF)",
    "Percentage of operational budget secured via local self-funding mechanisms",
    "Area of degraded benthic habitats restored (Mangroves and Coral)",
    "Shared monitoring data platform built and utilized by 5 core agencies",
    "Establishment of the Mtwara Seascape Conservation Trust Fund",
    "Beach Management Units (BMUs) with active, democratically elected leadership",
    "Bimonthly transboundary joint patrols run with Mozambique's INAMAR"
  ),
  Target = c(
    "B >= 2.0 individuals / 100 m2 (open-access average)",
    "100% of mapped spatial boundary under active BMU/CFMA regimes",
    "M-SSF holding quarterly plenary and monthly technical coordination meetings",
    "Minimum 60% of annual budget self-funded by Year 5",
    "1,500 Hectares of mangroves restored; 200 Hectares of corals micro-fragmented",
    "All 5 core agencies (MBREMP, TFS, 3 Councils) uploading quarterly data sets",
    "Conservation Trust Fund legally registered and endowed with initial capital",
    "44 out of 44 BMUs with updated, legally certified committee leadership",
    "Minimum 6 joint estuary patrols completed annually"
  ),
  Verification = c(
    "TNC/TAFIRI biennial ecological survey reports",
    "District local government registry logs",
    "M-SSF Secretariat minutes and attendance sheets",
    "Audited financial statements and Trust reports",
    "Satellite imagery analysis and field verify logs",
    "Live portal logs and data upload sheets",
    "Breach of trust registries and bank accounts",
    "Municipal and District Council certificate logs",
    "Joint patrol logs and border compliance certificates"
  )
)

# ==========================================
# 2. UI Layout (Bootstrap 5 via bslib)
# ==========================================
ui <- page_navbar(
  title = "Decision Support Tool",
  theme = bs_theme(
    version = 5,
    primary = "#004763",
    secondary = "#0f766e",
    success = "#10b981",
    warning = "#f59e0b",
    danger = "#ef4444",
    base_font = font_google("Inter"),
    heading_font = font_google("Outfit")
  ),
  bg = "#004763",
  
  # Custom Styling overrides
  header = tags$head(
    tags$style(HTML("
      .value-box {
        border-radius: 10px;
        box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
      }
      .card {
        border-radius: 12px !important;
        box-shadow: 0 4px 12px rgba(0,71,99,0.04) !important;
        border: 1px solid #e2e8f0 !important;
      }
      .btn-primary {
        background-color: #004763 !important;
        border-color: #004763 !important;
      }
      .btn-primary:hover {
        background-color: #0f766e !important;
        border-color: #0f766e !important;
      }
      .nav-tabs .nav-link.active {
        color: #004763 !important;
        font-weight: 700;
      }
      .coordinate-visual-box {
        border: 1px dashed #cbd5e1;
        border-radius: 8px;
        padding: 12px;
        background: #f8fafc;
        font-family: monospace;
      }
      .badge-tier1 { background-color: #fee2e2; color: #991b1b; font-weight: bold; }
      .badge-tier2 { background-color: #ffedd5; color: #9a3412; font-weight: bold; }
      .badge-tier3 { background-color: #dcfce7; color: #166534; font-weight: bold; }
      .badge-tier4 { background-color: #f1f5f9; color: #334155; font-weight: bold; }
      .slider-label {
        font-weight: 600;
        font-size: 0.85em;
        color: #475569;
      }
    "))
  ),
  
  # Module 1: Seascape & Habitat Explorer
  nav_panel(
    title = "🌍 Habitats Explorer",
    icon = icon("globe"),
    layout_sidebar(
      sidebar = sidebar(
        title = "Restoration Controls",
        width = 330,
        helpText("Simulate the ecological benefits of active habitat restoration in the seascape:"),
        tags$hr(),
        sliderInput("target_mangrove", "Mangrove Restoration Target (Ha):", 
                    min = 0, max = 5000, value = 1500, step = 100),
        sliderInput("target_coral", "Coral Reef Restoration (Ha):", 
                    min = 0, max = 1000, value = 200, step = 10),
        sliderInput("target_seagrass", "Seagrass Re-vegetation (Ha):", 
                    min = 0, max = 1000, value = 300, step = 50)
      ),
      layout_column_wrap(
        width = 1/3,
        value_box(
          title = "Est. Carbon Sequestration",
          value = textOutput("sequestration_val"),
          showcase = icon("leaf"),
          theme = "success",
          p("Tonnes CO2e sequestered annually by restored mangroves and seagrass.")
        ),
        value_box(
          title = "Fish Spillover Recruits",
          value = textOutput("recruits_val"),
          showcase = icon("fish"),
          theme = "primary",
          p("Estimated increase index in target fish stock recruitment.")
        ),
        value_box(
          title = "Shoreline Protection Gains",
          value = textOutput("protection_val"),
          showcase = icon("shield-halved"),
          theme = "warning",
          p("Synthesized wave attenuation and shoreline stability gain factor.")
        )
      ),
      tags$br(),
      layout_column_wrap(
        width = 1/2,
        card(
          card_header("Baseline Benthic Habitat Distribution (Spatial km²)"),
          plotlyOutput("habitat_pie_chart")
        ),
        card(
          card_header("Mtwara Seascape Geographical Scope Bounds"),
          p("The Mtwara Seascape boundary spans Litokoto village in the south to Mgao village in the north, enclosing Mnazi Bay and the Ruvuma Estuary."),
          tags$hr(),
          tags$div(
            class = "coordinate-visual-box text-center",
            tags$div(tags$strong("North Bounds:"), "10.04389° S"),
            tags$div(
              style = "display:flex; justify-content:space-between; margin: 10px 0;",
              tags$span(tags$strong("West Bounds:"), "39.97579° E"),
              tags$span(tags$strong("Center:"), "Mnazi Bay MBREMP"),
              tags$span(tags$strong("East Bounds:"), "40.50634° E")
            ),
            tags$div(tags$strong("South Bounds:"), "10.55422° S (Mozambique Border)")
          ),
          tags$br(),
          p(tags$em("Note: Mangroves protect estuarine banks while coral reefs provide thermal refugia zones in deeper waters."))
        )
      )
    )
  ),
  
  # Module 2: MCDA Stakeholder Model
  nav_panel(
    title = "👥 Stakeholder MCDA Model",
    icon = icon("users"),
    layout_sidebar(
      sidebar = sidebar(
        title = "MCDA Weighting Knobs",
        width = 330,
        helpText("Adjust parameters weights to recalculate stakeholder influence score in real-time:"),
        tags$hr(),
        sliderInput("wt_lm", "Legal Mandate Weight (LM):", min = 0, max = 100, value = 30),
        sliderInput("wt_ll", "Local Legitimacy Weight (LL):", min = 0, max = 100, value = 20),
        sliderInput("wt_rc", "Resource Control Weight (RC):", min = 0, max = 100, value = 20),
        sliderInput("wt_oc", "Operational Capacity Weight (OC):", min = 0, max = 100, value = 10),
        sliderInput("wt_ri", "Risk / Impact Weight (RI):", min = 0, max = 100, value = 20),
        uiOutput("normalized_weights_card"),
        tags$hr(),
        actionButton("btn_calc_mcda", "Recalculate MCDA Model", class = "btn-primary w-100 mt-2", icon = icon("calculator"))
      ),
      layout_column_wrap(
        width = 1/2,
        card(
          card_header("MCDA Power-Influence Map"),
          plotlyOutput("stakeholder_scatter")
        ),
        card(
          card_header("Stakeholder Classification Tiers"),
          p("Stakeholders are grouped based on weighted score:"),
          tags$ul(
            tags$li(tags$span(class="badge badge-tier1", "Tier 1: Core Governance"), " (Score >= 4.0) - Enforce and direct decision making."),
            tags$li(tags$span(class="badge badge-tier2", "Tier 2: Strategic Partners"), " (Score 3.0 - 3.9) - Close technical collaboration."),
            tags$li(tags$span(class="badge badge-tier3", "Tier 3: Collaborative Partners"), " (Score 2.0 - 2.9) - Local implementation & credits."),
            tags$li(tags$span(class="badge badge-tier4", "Tier 4: Monitoring Observers"), " (Score < 2.0) - Keep informed & consulted.")
          ),
          tags$hr(),
          p(tags$strong("Active Influence Formula:"), 
            tags$code("Score = (LM*W_lm + LL*W_ll + RC*W_rc + OC*W_oc + RI*W_ri) / sum(Weights)"))
        )
      ),
      tags$br(),
      card(
        card_header("Live Stakeholder Recalculated Rankings & MCDA Matrix"),
        DTOutput("stakeholders_table")
      )
    )
  ),
  
  # Module 3: Financial Simulator
  nav_panel(
    title = "💸 Financial Simulator",
    icon = icon("chart-line"),
    layout_sidebar(
      sidebar = sidebar(
        title = "Transition Controls",
        width = 330,
        helpText("Configure funding streams across the 10-year transition timeline (Annual Cost = $500,000):"),
        tags$hr(),
        sliderInput("alloc_donor", "Initial Donor Funding (%)", min = 0, max = 100, value = 100),
        sliderInput("alloc_district", "Initial District Contribution (%)", min = 0, max = 50, value = 0),
        sliderInput("alloc_private", "Initial Private Partnerships (%)", min = 0, max = 50, value = 0),
        tags$hr(),
        sliderInput("trust_growth", "Conservation Trust Fund Growth Rate:", min = 0, max = 15, value = 8, post = "%"),
        p("Note: The Trust Fund accumulates and expands over time to displace donor grants by Year 6."),
        tags$hr(),
        actionButton("btn_calc_fin", "Run Financial Simulation", class = "btn-primary w-100 mt-2", icon = icon("play"))
      ),
      layout_column_wrap(
        width = 1/2,
        card(
          card_header("10-Year Financial Sustainability Projection"),
          plotlyOutput("funding_projection_plot")
        ),
        card(
          card_header("Strategic Financing Sustainability Indicators"),
          value_box(
            title = "Projected Year to Self-Sustainability",
            value = textOutput("sustain_year_val"),
            showcase = icon("calendar-check"),
            theme = "primary",
            p("The year in which the M-SSF operations are fully covered by local and trust fund revenues.")
          ),
          value_box(
            title = "Peak Budget Gap (Over 10 Years)",
            value = textOutput("peak_gap_val"),
            showcase = icon("circle-exclamation"),
            theme = "danger",
            p("The maximum projected annual funding shortage during the transition phase.")
          )
        )
      )
    )
  ),
  
  # Module 4: KPI Action Matrix
  nav_panel(
    title = "📋 KPI Action Matrix",
    icon = icon("table"),
    card(
      card_header("Mtwara Seascape Strategic KPIs & Verification Checklist"),
      p("Search, sort, and query indicators aligned to the governance framework pillars:"),
      tags$hr(),
      DTOutput("kpi_table")
    )
  ),
  
  # Module 5: Developer Profile
  nav_panel(
    title = "👨‍💻 Expert Profile",
    icon = icon("user-gear"),
    card(
      class = "p-4",
      layout_column_wrap(
        width = 1/3,
        card(
          class = "border-0 shadow-none text-center bg-transparent",
          tags$div(
            style = "margin: 0 auto 15px auto; width: 140px; height: 140px; border-radius: 50%; background: #e2e8f0; display:flex; align-items:center; justify-content:center;",
            icon("user-tie", class = "fa-4x text-secondary")
          ),
          tags$h3("Dr. Masumbuko Semba", style = "color:#004763; font-weight:800; margin-bottom:4px;"),
          tags$p("Data Scientist | Web App Developer | Fisheries Stock Assessment", style = "color:#64748b; font-size:0.9em; font-weight:500;"),
          tags$hr(),
          tags$div(
            style = "display:flex; justify-content:center; gap:16px; font-size:1.25em;",
            tags$a(href = "https://github.com/lugoga", target = "_blank", icon("github"), style = "color:#334155;"),
            tags$a(href = "https://www.linkedin.com/in/masumbuko-semba-20936a4b/", target = "_blank", icon("linkedin"), style = "color:#0a66c2;"),
            tags$a(href = "https://orcid.org/0000-0002-5002-9747", target = "_blank", tags$strong("ORCID", style = "color:#a6ce39; font-size:0.75em; border: 1px solid #a6ce39; padding:1px 3px; border-radius:3px;")),
            tags$a(href = "https://www.youtube.com/channel/UC9uZ1KPyo7zIzI4BnUtHPfA", target = "_blank", icon("youtube"), style = "color:#ff0000;"),
            tags$a(href = "https://lugoga.github.io/kitaa/", target = "_blank", icon("globe"), style = "color:#0f766e;")
          ),
          tags$br(),
          tags$div(
            style = "font-size: 0.85em; text-align: left; color:#475569; background:#f8fafc; border-radius:8px; padding:12px; border:1px solid #e2e8f0;",
            tags$div(tags$strong("Citizenship:"), " Tanzania"),
            tags$div(tags$strong("Address:"), " P.O. Box 447, Tengeru, Arusha"),
            tags$div(tags$strong("Mobile:"), " +255 717 603 703"),
            tags$div(tags$strong("Email:"), tags$a(href = "mailto:lugosemba@gmail.com", "lugosemba@gmail.com"))
          )
        ),
        card(
          card_header("Education & Credentials"),
          tags$ul(
            tags$li(tags$strong("PhD in Physical Oceanography"), " - University of Dar es Salaam (2023)"),
            tags$li(tags$strong("MSc in Marine Sciences and Management"), " - University of Dar es Salaam (2011)"),
            tags$li(tags$strong("BSc in Fisheries and Aquaculture"), " - University of Dar es Salaam (2007)")
          ),
          tags$hr(),
          tags$strong("Professional Affiliations:"),
          tags$ul(
            tags$li("Western Indian Ocean Marine Science Association (WIOMSA)"),
            tags$li("Tanzania Fisheries Teachers and Researchers Association (TAFIRI)")
          ),
          tags$hr(),
          tags$strong("Core Language Proficiency:"),
          tags$p("English (Fluent) | Swahili (Native)")
        ),
        card(
          card_header("Decision-Support Portfolio Apps"),
          p("Explore other interactive web tools developed by Dr. Masumbuko Semba:"),
          tags$div(
            class = "list-group",
            tags$a(href = "https://semba.shinyapps.io/besa/", target = "_blank", class = "list-group-item list-group-item-action",
                   tags$div(class = "d-flex w-100 justify-content-between",
                            tags$h6(class = "mb-1 text-primary", icon("chart-area"), " Benthic Ecological Survey Tool"),
                            tags$small("BESA")),
                   tags$p(class = "mb-1", style = "font-size:0.8em; color:#64748b;", "Visualizing benthic habitats, corals, and substrate data.")),
            
            tags$a(href = "https://semba.shinyapps.io/vizingaApp/", target = "_blank", class = "list-group-item list-group-item-action",
                   tags$div(class = "d-flex w-100 justify-content-between",
                            tags$h6(class = "mb-1 text-primary", icon("fish-fins"), " Cage Aquaculture Suitability Tool"),
                            tags$small("Cages App")),
                   tags$p(class = "mb-1", style = "font-size:0.8em; color:#64748b;", "Spatial suitability modeling for marine/freshwater cage farming.")),
            
            tags$a(href = "https://lugoga.github.io/inventory-digital/", target = "_blank", class = "list-group-item list-group-item-action",
                   tags$div(class = "d-flex w-100 justify-content-between",
                            tags$h6(class = "mb-1 text-primary", icon("location-dot"), " Benthic Inventory Mapper"),
                            tags$small("BIM")),
                   tags$p(class = "mb-1", style = "font-size:0.8em; color:#64748b;", "Mapping coastal benthic inventory across Tanzania & Zanzibar.")),
            
            tags$a(href = "https://semba.shinyapps.io/digital/", target = "_blank", class = "list-group-item list-group-item-action",
                   tags$div(class = "d-flex w-100 justify-content-between",
                            tags$h6(class = "mb-1 text-primary", icon("city"), "KWALA Digital Master Plan"),
                            tags$small("KWALA")),
                   tags$p(class = "mb-1", style = "font-size:0.8em; color:#64748b;", "Urban resilience & investment master planning dashboard.")),
            
            tags$a(href = "https://semba.shinyapps.io/nirT/", target = "_blank", class = "list-group-item list-group-item-action",
                   tags$div(class = "d-flex w-100 justify-content-between",
                            tags$h6(class = "mb-1 text-primary", icon("gauge-high"), " National Carbon Inventory Dashboard"),
                            tags$small("NIR")),
                   tags$p(class = "mb-1", style = "font-size:0.8em; color:#64748b;", "Visualizing greenhouse gas climate emissions data."))
          )
        )
      ),
      tags$br(),
      card(
        card_header("Employment & Core Project History"),
        p(tags$em("Click to explore Dr. Semba's relevant conservation, GIS, and research portfolio history:")),
        tags$div(
          style = "height: 250px; overflow-y: auto; padding-right:10px;",
          tags$div(
            class = "border-start border-primary border-3 ps-3 mb-3",
            tags$h6("Mar 2025 - Present | Reef Restoration in Unguja North & Mtwara", style = "color:#004763; margin-bottom: 2px;"),
            tags$p("The Nature Conservancy (TNC) - Supporting technical implementation of coral reef restoration to strengthen coastal protection, biodiversity recovery, and community resilience.", style = "font-size:0.85em; margin:0;")
          ),
          tags$div(
            class = "border-start border-primary border-3 ps-3 mb-3",
            tags$h6("Aug 2025 - Present | Inventory of Benthic Ecosystems in Tanzania", style = "color:#004763; margin-bottom: 2px;"),
            tags$p("The Nature Conservancy (TNC) - Leading inventory mapping across coastal waters to build evidence bases for marine spatial planning.", style = "font-size:0.85em; margin:0;")
          ),
          tags$div(
            class = "border-start border-primary border-3 ps-3 mb-3",
            tags$h6("Aug 2025 - Feb 2026 | Mtwara Seascape Multistakeholder Forum", style = "color:#004763; margin-bottom: 2px;"),
            tags$p("IUCN - Facilitated forum establishment for improved co-management and participatory governance of Mtwara's marine resources.", style = "font-size:0.85em; margin:0;")
          ),
          tags$div(
            class = "border-start border-primary border-3 ps-3 mb-3",
            tags$h6("Jul 2025 - Present | Marine Spatial Planning Technical Leadership", style = "color:#004763; margin-bottom: 2px;"),
            tags$p("The Nature Conservancy (TNC) - Integrating blue economy priorities with conservation targets using data-driven spatial models.", style = "font-size:0.85em; margin:0;")
          ),
          tags$div(
            class = "border-start border-primary border-3 ps-3 mb-3",
            tags$h6("2014 - Present | Lecturer / Data Science & Oceanography", style = "color:#004763; margin-bottom: 2px;"),
            tags$p("Nelson Mandela African Institution of Science and Technology (NM-AIST) - Mentoring in geospatial analysis and climate resilience systems.", style = "font-size:0.85em; margin:0;")
          )
        )
      )
    )
  )
)

# ==========================================
# 3. Server Logic
# ==========================================
server <- function(input, output, session) {
  
  # ----------------------------------------
  # Module 1 Server: Habitats
  # ----------------------------------------
  output$sequestration_val <- renderText({
    # Assumes: Mangroves sequester 10 tCO2e/ha/year, Seagrass 2 tCO2e/ha/year
    total_carb <- (input$target_mangrove * 10) + (input$target_seagrass * 2)
    paste0(comma(total_carb), " tCO2e")
  })
  
  output$recruits_val <- renderText({
    # Recruitment Index: Coral weight 0.5, Mangrove 0.3, Seagrass 0.2
    idx <- (input$target_coral * 0.5) + (input$target_mangrove * 0.3) + (input$target_seagrass * 0.2)
    paste0(round(idx, 1), " Index Units")
  })
  
  output$protection_val <- renderText({
    # Protection Index: Mangrove 0.6, Coral 0.3, Seagrass 0.1
    idx <- (input$target_mangrove * 0.6) + (input$target_coral * 0.3) + (input$target_seagrass * 0.1)
    paste0("+", round(idx / 100, 2), "% Gain")
  })
  
  output$habitat_pie_chart <- renderPlotly({
    p <- plot_ly(habitats_db, labels = ~Class, values = ~Area_km2, type = 'pie', hole = 0.65,
                 marker = list(colors = ~Color),
                 textinfo = 'label+percent',
                 insidetextorientation = 'radial') %>%
      layout(showlegend = FALSE,
             margin = list(l = 20, r = 20, t = 20, b = 20))
    p
  })
  
  # ----------------------------------------
  # Module 2 Server: MCDA Stakeholder Model
  # ----------------------------------------
  
  # Calculate normalized weights reactive, triggered by click
  weights <- eventReactive(input$btn_calc_mcda, {
    w_sum <- input$wt_lm + input$wt_ll + input$wt_rc + input$wt_oc + input$wt_ri
    if(w_sum == 0) {
      return(list(lm=0.2, ll=0.2, rc=0.2, oc=0.2, ri=0.2, sum=0))
    }
    list(
      lm = input$wt_lm / w_sum,
      ll = input$wt_ll / w_sum,
      rc = input$wt_rc / w_sum,
      oc = input$wt_oc / w_sum,
      ri = input$wt_ri / w_sum,
      sum = w_sum
    )
  }, ignoreNULL = FALSE)
  
  observeEvent(input$btn_calc_mcda, {
    showNotification("Recalculating MCDA influence scores...", 
                     type = "message", 
                     id = "mcda_notification", 
                     duration = 1.5)
  })

  observeEvent(input$btn_calc_fin, {
    showNotification("Running 10-year financial simulation...", 
                     type = "message", 
                     id = "fin_notification", 
                     duration = 1.5)
  })
  
  output$normalized_weights_card <- renderUI({
    w <- weights()
    tags$div(
      class = "alert alert-secondary",
      style = "font-size:0.75em;",
      tags$strong("Normalized Weights Applied:"),
      tags$ul(
        tags$li("Legal Mandate (LM): ", percent(w$lm, accuracy = 1)),
        tags$li("Local Legitimacy (LL): ", percent(w$ll, accuracy = 1)),
        tags$li("Resource Control (RC): ", percent(w$rc, accuracy = 1)),
        tags$li("Operational Capacity (OC): ", percent(w$oc, accuracy = 1)),
        tags$li("Risk / Impact (RI): ", percent(w$ri, accuracy = 1))
      )
    )
  })
  
  # Compute live MCDA scores
  recalculated_stakeholders <- reactive({
    w <- weights()
    stakeholders_db %>%
      mutate(
        Score = (LM * w$lm) + (LL * w$ll) + (RC * w$rc) + (OC * w$oc) + (RI * w$ri),
        Score = round(Score, 2)
      ) %>%
      mutate(
        Tier = case_when(
          Score >= 4.0 ~ "Tier 1",
          Score >= 3.0 ~ "Tier 2",
          Score >= 2.0 ~ "Tier 3",
          TRUE ~ "Tier 4"
        )
      ) %>%
      arrange(desc(Score))
  })
  
  # Recalculated rankings DT
  output$stakeholders_table <- renderDT({
    datatable(
      recalculated_stakeholders(),
      options = list(pageLength = 8, autoWidth = TRUE, scrollX = TRUE),
      rownames = FALSE
    ) %>%
      formatStyle(
        'Score',
        backgroundColor = styleInterval(c(2.0, 3.0, 4.0), c('#fee2e2', '#ffedd5', '#dcfce7', '#bbf7d0')),
        fontWeight = 'bold'
      ) %>%
      formatStyle(
        'Tier',
        color = styleEqual(c('Tier 1', 'Tier 2', 'Tier 3', 'Tier 4'), c('#991b1b', '#9a3412', '#166534', '#334155')),
        fontWeight = 'bold'
      )
  })
  
  # Recalculated scatter plot
  output$stakeholder_scatter <- renderPlotly({
    df <- recalculated_stakeholders()
    
    # Replicate seeded random jittering matching R set.seed(125)
    set.seed(125)
    df$Jitter_X <- df$RI + rnorm(nrow(df), 0, 0.15)
    df$Jitter_Y <- df$Score + rnorm(nrow(df), 0, 0.05)
    
    p <- ggplot(df, aes(x = Jitter_X, y = Jitter_Y, text = paste("Stakeholder:", Stakeholder, "<br>Score:", Score, "<br>Tier:", Tier, "<br>LM:", LM, " | LL:", LL, " | RC:", RC))) +
      geom_point(aes(color = Tier, shape = Tier), size = 3.5, alpha = 0.85) +
      geom_vline(xintercept = 2.5, linetype = "dashed", color = "#cbd5e1") +
      geom_hline(yintercept = 3.0, linetype = "dashed", color = "#cbd5e1") +
      scale_color_manual(values = c("Tier 1" = "#ef4444", "Tier 2" = "#f59e0b", "Tier 3" = "#10b981", "Tier 4" = "#64748b")) +
      scale_shape_manual(values = c("Tier 1" = 16, "Tier 2" = 17, "Tier 3" = 15, "Tier 4" = 18)) +
      labs(x = "Risk / Impact Dimension (Exclusion Cost)", y = "Influence MCDA Score") +
      theme_minimal() +
      theme(legend.position = "none")
    
    ggplotly(p, tooltip = "text") %>%
      layout(margin = list(l = 10, r = 10, t = 10, b = 10))
  })
  
  # ----------------------------------------
  # Module 3 Server: Financial Simulator
  # ----------------------------------------
  
  financial_projection <- eventReactive(input$btn_calc_fin, {
    annual_cost <- 500000
    timeline <- 1:10
    
    # Calculate allocations based on sliders
    donor_pct <- input$alloc_donor / 100
    district_pct <- input$alloc_district / 100
    private_pct <- input$alloc_private / 100
    
    # Trust Fund compounding growth
    trust_growth_factor <- input$trust_growth / 100
    
    # Model variables over 10 years
    proj <- tibble(
      Year = timeline,
      Budget_Cost = annual_cost
    ) %>%
      mutate(
        # Donor drops gradually
        Donor = annual_cost * donor_pct * exp(-0.35 * (Year - 1)),
        # District funding rises
        District = annual_cost * district_pct * (1 + 0.05 * (Year - 1)),
        # Private funding rises
        Private = annual_cost * private_pct * (1 + 0.08 * (Year - 1)),
        # Trust Fund builds up
        Trust_Fund = ifelse(Year < 4, 0, annual_cost * 0.40 * (1 + trust_growth_factor) ^ (Year - 4))
      ) %>%
      mutate(
        Total_Revenue = Donor + District + Private + Trust_Fund
      ) %>%
      mutate(
        # Secure zonation and gap
        Funding_Gap = pmax(0, Budget_Cost - Total_Revenue),
        Surplus = pmax(0, Total_Revenue - Budget_Cost)
      )
    
    proj
  }, ignoreNULL = FALSE)
  
  output$funding_projection_plot <- renderPlotly({
    proj <- financial_projection()
    
    p <- plot_ly(proj, x = ~Year) %>%
      add_trace(y = ~Donor, name = "Donor Grants", type = 'bar', marker = list(color = '#004763')) %>%
      add_trace(y = ~District, name = "District Levies", type = 'bar', marker = list(color = '#0f766e')) %>%
      add_trace(y = ~Private, name = "Private Partnerships", type = 'bar', marker = list(color = '#f59e0b')) %>%
      add_trace(y = ~Trust_Fund, name = "Conservation Trust", type = 'bar', marker = list(color = '#10b981')) %>%
      add_trace(y = ~Funding_Gap, name = "Funding Gap", type = 'scatter', mode = 'lines+markers',
                line = list(color = '#ef4444', width = 3), marker = list(color = '#ef4444', size = 8)) %>%
      layout(
        barmode = 'stack',
        yaxis = list(title = "Annual Funding Allocation ($USD)", tickformat = "$"),
        xaxis = list(title = "Implementation Timeline (Years)", tickmode = 'linear', dtick = 1),
        hovermode = "x unified",
        margin = list(l = 10, r = 10, t = 10, b = 10)
      )
    
    p
  })
  
  output$sustain_year_val <- renderText({
    proj <- financial_projection()
    sustain_years <- proj %>% filter(Total_Revenue >= Budget_Cost)
    if(nrow(sustain_years) == 0) {
      return("Year 10+")
    }
    paste0("Year ", min(sustain_years$Year))
  })
  
  output$peak_gap_val <- renderText({
    proj <- financial_projection()
    max_gap <- max(proj$Funding_Gap)
    if(max_gap == 0) return("$0")
    paste0("$", comma(round(max_gap, 0)))
  })
  
  # ----------------------------------------
  # Module 4 Server: KPI Action Matrix
  # ----------------------------------------
  output$kpi_table <- renderDT({
    datatable(
      kpi_db,
      options = list(pageLength = 10, autoWidth = TRUE, scrollX = TRUE),
      rownames = FALSE
    ) %>%
      formatStyle(
        'Level',
        color = styleEqual(c('Goal', 'Outcome', 'Output'), c('#ef4444', '#0f766e', '#64748b')),
        fontWeight = 'bold'
      )
  })
}

# ==========================================
# 4. App Launch
# ==========================================
shinyApp(ui = ui, server = server)
