# Chemical Industrial Chemical Dataset
# Dataset : 2024 CDR Industrial Processing and Use Information.csv  (~71,899 records)
# Purpose : Data cleaning, KPI computation, and visualisations
# Author  : [Lawal Ololade Ipadeola]
# Date    : Sys.Date()
#Clear previous variables, increase time out and also faster repos 
rm(list=ls())
options(timeout = 2000)
options(repos = "https://cran.rstudio.com/")
#Installing packages necessary for data exploration
install.packages(c(
  "tidyverse",
  "janitor",
  "skimr",
  "naniar",
  "ggthemes",
  "plotly",
  "viridis",
  "sf",
  "maps",
  "lubridate"
))
#Loading packages
library(tidyverse)
library(janitor)
library(skimr)
library(naniar)
library(ggthemes)
library(plotly)
library(viridis)
library(sf)
library(maps)
library(lubridate)

#Reading datafile 
chemical <- read.csv(
  "C:\\Users\\ipadeola\\Desktop\\R Master Class\\Industrial Chemicals\\Data\\2024 CDR Industrial Processing and Use Information.csv", fileEncoding = "latin1", stringsAsFactors = FALSE)
#Inspecting Dataset
head(chemical)
dim(chemical)
names(chemical)
str(chemical)
summary(chemical)
skim(chemical)

#column names consists of symbols which needs to be clean 
chemical <- chemical %>%
  clean_names()
names(chemical)
#checking missing data
colSums(is.na(chemical))
#Removing duplicate 
sum(duplicated(chemical))
chemical <- chemical %>%
  distinct()
sum(duplicated(chemical))
#Standardize some numeric columns
chemical <- chemical %>%
  mutate(
    x2023_pv = as.numeric(gsub(",", "", x2023_pv)),
    x2022_pv = as.numeric(gsub(",", "", x2022_pv)),
    x2021_pv = as.numeric(gsub(",", "", x2021_pv)),
    x2020_pv = as.numeric(gsub(",", "", x2020_pv))
  )
summary(chemical$x2023_pv)

#Exploratory Data Analysis
top_sector <- chemical %>%
  count(industrial_sector, sort = TRUE) %>%
  slice(1:10) 
chemical %>%
  filter(industrial_sector == "")
unique(chemical$industrial_sector)
sum(chemical$industrial_sector == "")
chemical$industrial_sector[
  chemical$industrial_sector == ""
] <- "Not Specified"
#After replacing the blank industrial sector,I then rerun the analysis for Top industrial sector 
top_sector <- chemical %>%
  count(
    industrial_sector,
    sort = TRUE
  ) %>%
  slice(1:10)
#Visualization
ggplot(top_sector,
       aes(x = reorder(industrial_sector, n),
           y = n)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 Industrial Sectors",
    x = "Industrial Sector",
    y = "Frequency"
  ) +
  theme_minimal()
ggsave("figures/top_industrial_sector.png")

#Most Common Chemical Function Categories
function_cat <- chemical %>%
  count(industrial_function_category,
        sort = TRUE) %>%
  slice(1:15)
chemical$industrial_function_category[
  chemical$industrial_function_category == ""
] <- "Not Specified"

function_cat <- chemical %>%
  count(industrial_function_category,
        sort = TRUE) %>%
  slice(1:15)
#Visualization
ggplot(function_cat,
       aes(x = reorder(
         industrial_function_category, n
       ),
       y = n)) +
  geom_col() +
  coord_flip() +
  theme_bw()
ggsave("figures/industrial_function_category.png")

#Top States by Chemical Processing Sites
top_states <- chemical %>%
  count(site_state,
        sort = TRUE)
#Visualization
ggplot(top_states[1:15,],
       aes(x = reorder(site_state, n),
           y = n)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top States with Chemical Sites"
  ) +
  theme_minimal()
ggsave("figures/top_states_by_chemical_processing_sites.png")


#Production Volume Trend (2020–2023)
trend <- chemical %>%
  summarise(
    `2020` = sum(x2020_pv,
                 na.rm = TRUE),
    `2021` = sum(x2021_pv,
                 na.rm = TRUE),
    `2022` = sum(x2022_pv,
                 na.rm = TRUE),
    `2023` = sum(x2023_pv,
                 na.rm = TRUE)
  ) %>%
  pivot_longer(
    cols = everything(),
    names_to = "year",
    values_to = "production_volume"
  )

#Visualization
ggplot(trend,
       aes(x = year,
           y = production_volume,
           group = 1)) +
  geom_line(size = 1.5) +
  geom_point(size = 4) +
  labs(
    title = "Chemical Production Volume Trend"
  ) +
  theme_minimal()
ggsave("figures/production_volume_trend.png")

#Workers_Exposure_Analysis
worker_exp <- chemical %>%
  count(workers_reasonably_likely_exposed,
        sort = TRUE)
#Visualization
ggplot(worker_exp,
       aes(x = reorder(
         workers_reasonably_likely_exposed,
         n),
         y = n)) +
  geom_col() +
  coord_flip() +
  theme_classic()
ggsave("figures/workers_exposure.png")

#Physical Form of Chemicals
names(chemical)
physical_form <- chemical %>%
  count(physical_form_s_list,
        sort = TRUE)

#Visualization
ggplot(physical_form[1:10,],
       aes(x = reorder(
         physical_form_s_list, n),
         y = n)) +
  geom_col() +
  coord_flip()
ggsave("figures/physical_form.png")

#Top chemicals
top_chemicals <- chemical %>%
  count(chemical_name,
        sort = TRUE) %>%
  slice(1:15)

#Visualization
ggplot(top_chemicals,
       aes(x = reorder(
         chemical_name, n),
         y = n)) +
  geom_col() +
  coord_flip()
ggsave("figures/top_chemicals.png")

#Geographic Map of Sites
chemical_geo <- chemical %>%
  filter(!is.na(site_latitude),
         !is.na(site_longitude)) %>%
  mutate(
    site_latitude =
      as.numeric(site_latitude),
    site_longitude =
      as.numeric(site_longitude)
  )
#Visualization Map
usa <- map_data("state")

ggplot() +
  geom_polygon(
    data = usa,
    aes(x = long,
        y = lat,
        group = group),
    fill = "gray90",
    color = "white"
  ) +
  geom_point(
    data = chemical_geo,
    aes(x = site_longitude,
        y = site_latitude),
    alpha = 0.3
  ) +
  coord_fixed(1.3) +
  theme_void()
ggsave("figures/Geographical_site_map.png")

#Correlation Between Production Years
production <- chemical %>%
  select(
    x2020_pv,
    x2021_pv,
    x2022_pv,
    x2023_pv
  )

cor(production,
    use = "complete.obs")
corrplot::corrplot(
  cor(production,
      use = "complete.obs"),
  method = "color"
)
install.packages("corrplot")
library(corrplot)
production <- chemical %>%
  select(
    x2020_pv,
    x2021_pv,
    x2022_pv,
    x2023_pv
  )
ggsave("figures/heatmap.png")

#Export Clean CSV
dir.create(
  "C:/Users/ipadeola/Desktop/R Master Class/Industrial Chemicals/outputs",
  showWarnings = FALSE
)
