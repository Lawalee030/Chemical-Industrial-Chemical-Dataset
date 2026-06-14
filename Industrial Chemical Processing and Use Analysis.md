# **Industrial Chemical Processing and Use Analysis (2020–2023)**

## **Project Overview**

This project explores and analyzes industrial chemical processing and use patterns in the United States using the 2024 Chemical Data Reporting (CDR) Industrial Processing. The analysis focuses on understanding industrial sector distribution, chemical production trends, worker exposure categories, geographical distribution of chemical processing sites, and chemical function categories through data cleaning, exploratory data analysis (EDA), and visualization in R.

This project was developed as an environmental analytics portfolio project using RStudio, with emphasis on reproducible workflows, data quality assessment, and visualization for environmental and industrial interpretation.

## **Research Objective**

The main objectives of this project were to:

- Explore industrial chemical processing and use patterns across sectors
- Identify dominant industrial sectors involved in chemical use
- Examine trends in chemical production volume between **2020 and 2023**
- Assess categories of workers reasonably likely to be exposed to chemicals
- Explore geographical distribution of chemical processing facilities in the United States
- Identify commonly reported industrial function categories and chemicals
- Evaluate data completeness and reporting limitations

## **Dataset Information**

**Dataset:** 2024 CDR Industrial Processing and Use Information

The dataset contains:

- ~71,899 observations
- 85 variables

### **Key Variables**

- Chemical name
- CAS Registry Number (CASRN)
- Industrial sector
- Chemical function category
- Worker exposure category
- Site location (state and coordinates)
- Production volume (2020–2023)
- Industrial processing/use information

## **Tools and Technologies**

This project was conducted using:

- **R**
- **RStudio**
- **tidyverse**
- **ggplot2**
- **janitor**
- **skimr**
- **naniar**
- **viridis**
- **sf**

## **Project Workflow**

### **1\. Data Cleaning**

The dataset underwent several cleaning procedures:

- Imported raw CSV data into RStudio
- Cleaned inconsistent column names using janitor::clean_names()
- Checked for missing values and duplicate records
- Converted production volume variables into numeric format
- Replaced blank industrial sector values with **“Not Specified”**
- Standardized text fields for analysis

### **2\. Exploratory Data Analysis (EDA)**

The following analyses were conducted:

- Industrial sector distribution
- Chemical function category analysis
- Worker exposure analysis
- Production volume trend analysis
- Top chemicals reported
- State-level chemical processing site distribution
- Geographic site mapping
- Correlation analysis of production volume

## **Key Findings**

### **1\. Industrial Sector Distribution**

The analysis showed that chemical manufacturing-related industries dominated the dataset.

The most frequently reported sectors included:

- All Other Chemical Product and Preparation Manufacturing
- All Other Basic Organic Chemical Manufacturing
- Paint and Coating Manufacturing
- Plastics Material and Resin Manufacturing
- Soap, Cleaning Compound, and Toilet Preparation Manufacturing

A major finding was that a substantial number of records (**17,380 observations**) lacked industrial sector information and were classified as **“Not Specified.”**

This suggests potential **reporting incompleteness or missing industrial classification information** within the dataset.

### **2\. Chemical Function Categories**

The dataset revealed strong dominance of:

- Intermediate chemicals
- Solvents
- Pigments
- Lubricating agents
- Processing aids

However, many records were classified as **“Not Specified”** or **“Not Known or Reasonably Ascertainable,”** indicating substantial uncertainty in industrial function reporting.

This reflects challenges in fully characterizing chemical industrial applications within national reporting systems.

### **3\. Chemical Production Volume Trend (2020–2023)**

Production volume increased considerably between **2020 and 2022**, reaching a peak in **2022**, before experiencing a decline in **2023**.

This pattern may reflect:

- post-pandemic industrial recovery,
- increased manufacturing demand,
- or shifts in industrial chemical consumption and reporting.

The decline observed in **2023** may indicate reduced production activity or reporting variation.

### **4\. Worker Exposure Analysis**

Worker exposure categories showed that the majority of industrial records involved **small worker exposure groups (<10 workers)**.

Moderate exposure categories (**10–500 workers**) were also commonly reported.

In contrast, very large worker exposure categories (**\>1,000 workers**) were less frequent.

This suggests that chemical handling activities were largely concentrated in facilities with smaller workforce exposure groups rather than extremely large-scale worker exposure scenarios.

Additionally, some observations were reported as **“Not Known or Reasonably Ascertainable,”** indicating uncertainty in exposure estimation.

### **5\. Top Reported Chemicals**

The most frequently reported chemicals included:

- Silica
- Sulfuric acid
- Ethanol
- Sodium hydroxide
- Calcium hydroxide
- Aluminum oxide
- Carbon black
- Copper
- Titanium oxide

Many of these chemicals are widely used in:

- manufacturing,
- coatings,
- industrial processing,
- construction materials,
- and chemical formulation industries.

### **6\. Geographic Distribution of Chemical Sites**

The spatial distribution of chemical processing sites showed strong clustering within major industrial regions of the United States.

States with high concentrations of chemical facilities included:

- New Jersey (NJ)
- Texas (TX)
- Ohio (OH)
- Pennsylvania (PA)
- Illinois (IL)

The geographic pattern suggests that industrial chemical activities remain concentrated in established manufacturing and industrial hubs.

## **Visualizations**

This project includes the following visualizations:

- Top Industrial Sectors
- Worker Exposure Categories
- Industrial Function Categories
- Production Volume Trend (2020–2023)
- Top Chemicals
- Top States with Chemical Processing Sites
- Geographic Distribution Map of Chemical Sites
- Correlation Heatmap

## **Folder Structure**

Industrial-Chemical-Use-Analysis/  
│── data/  
│ └── 2024_CDR_Industrial_Processing_and_Use_Information.csv  
│  
│── scripts/  
│ └── industrial_chemical_analysis.R  
│  
│── figures/  
│ ├── Geographical_site_map.png  
│ ├── heatmap.png  
│ ├── industrial_function_category.png  
│ ├── production_volume_trend.png  
│ ├── top_chemicals.png  
│ ├── top_industrial_sector.png  
│ ├── top_states_by_chemical_processing_sites.png  
│ └── workers_exposure.png  
│  
│── outputs/  
│ └── cleaned_chemical_data.csv  
│  
│── README.md

## **Reproducibility**

To reproduce this project:

1.  Clone this repository

git clone &lt;repository-url&gt;

1.  Open the R project in **RStudio**
2.  Install required packages

install.packages(c(  
"tidyverse",  
"janitor",  
"skimr",  
"naniar",  
"ggthemes",  
"plotly",  
"viridis",  
"sf"  
))

1.  Run the analysis script

source("scripts/industrial_chemical_analysis.R")

## Limitations

Several limitations were identified:

- Missing industrial sector information
- Large number of unspecified industrial function categories
- Uncertainty in worker exposure reporting
- Potential reporting inconsistencies across facilities

These limitations should be considered when interpreting results.

## **Future Improvements**

Future analyses may include:

- Time-series forecasting of production volume
- Spatial hotspot analysis using GIS
- Machine learning clustering of industrial sectors
- Chemical risk ranking and exposure prioritization
- Interactive dashboards using **Shiny** or **Plotly**

## **Author**

**Lawal Ololade Ipadeola**

Marine Scientist | Freelance Researcher | Environmental Data Analyst | GIS Analyst

**Research Interests:**  
Microplastics • Emerging Contaminants • Environmental Toxicology • GIS • Environmental Data Science • Industrial Pollution Analytics