# Zomato Food Delivery Performance Analysis

## Project Overview

This end-to-end Data Analytics project analyzes 45,584 food delivery records to understand delivery performance, identify factors associated with longer delivery times, and generate actionable business insights.

The project combines Python, SQL and Power BI to transform raw data into meaningful insights through data preprocessing, exploratory data analysis, feature engineering and interactive business intelligence reporting.

## Business Objectives

- Analyze overall food delivery performance.
- Identify factors associated with longer delivery times.
- Evaluate delivery performance across traffic, weather and distance categories.
- Identify peak ordering hours.
- Analyze vehicle performance and festival-period deliveries.
- Develop an interactive dashboard for operational decision-making.
- Provide data-driven business recommendations.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data processing and analysis |
| Pandas | Data cleaning and manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SQL | Business queries and analysis |
| SQLite | Database management |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations |
| Jupyter Notebook | Analysis and documentation |
| VS Code | Development environment |

## Dataset Description

The dataset contains historical food delivery records, including delivery personnel information, restaurant and delivery locations, order timings, environmental conditions and delivery performance.

- Total records: 45,584
- Original columns: 20
- Final columns after feature engineering: 41
- Duplicate records identified: 0

Key dataset attributes include:

- Delivery person age and ratings
- Restaurant and delivery coordinates
- Order date and time
- Order pickup time
- Weather conditions
- Road traffic density
- Vehicle type and condition
- Multiple deliveries
- Festival status
- City type
- Delivery time

## Project Workflow

### 1. Data Profiling

- Examined dataset dimensions and data types.
- Identified missing values and inconsistent records.
- Checked duplicate records and order IDs.
- Analyzed numerical and categorical variables.
- Identified invalid ratings, ages and suspicious geographical coordinates.

### 2. Data Cleaning

- Standardized column names.
- Handled missing values.
- Corrected inconsistent categorical values.
- Validated delivery personnel age and ratings.
- Applied median-based imputation.
- Standardized date and time formats.
- Created data quality flags to preserve information about missing and suspicious values.

### 3. Feature Engineering

Created additional analytical features, including:

- Order year, month and day
- Day of week
- Weekend indicator
- Order hour
- Time of day
- Pickup waiting time
- Geographical delivery distance using the Haversine formula
- Distance category
- Delivery performance category
- High delivery time indicator

Standardizing mixed time formats recovered 8,446 additional valid order-time records, improving order-time completeness from approximately 77.67% to 96.20%.

### 4. Exploratory Data Analysis

Performed exploratory data analysis to understand delivery patterns and relationships between operational variables.

The analysis includes:

- Delivery time distribution
- Delivery performance distribution
- Traffic density analysis
- Weather conditions analysis
- Delivery distance analysis
- Peak ordering hours
- Time-of-day analysis
- Vehicle performance
- Festival impact
- City-type analysis
- Correlation analysis

### 5. SQL Business Analysis

Imported the processed dataset into a SQLite database and developed 10 SQL queries to answer business questions.

SQL concepts used include:

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT
- AVG
- SUM
- CASE WHEN
- Aggregate functions
- Conditional aggregation

### 6. Power BI Dashboard

Developed an interactive Power BI dashboard to monitor delivery performance and explore operational patterns.

## Dashboard Preview

![Zomato Delivery Performance Dashboard](reports/figures/dashboard_preview.png)

### Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Orders | 45,584 |
| Average Delivery Time | 26.29 minutes |
| High Delivery Time Percentage | 8.86% |
| Average Delivery Person Rating | 4.64 / 5 |

### Dashboard Features

- Four KPI cards
- Five analytical charts
- Three interactive slicers
- Dynamic filtering by city type, weather conditions and traffic density
- Delivery performance monitoring
- Peak order demand analysis

## Key Business Insights

### 1. Overall Delivery Performance

- Average delivery time was 26.29 minutes.
- Median delivery time was 26 minutes.
- Approximately 70.16% of orders were delivered within 30 minutes.
- 4,037 orders took more than 40 minutes.

| Performance Category | Orders | Percentage |
|---|---:|---:|
| Fast | 14,149 | 31.04% |
| Normal | 17,833 | 39.12% |
| Slow | 9,565 | 20.98% |
| Very Slow | 4,037 | 8.86% |

### 2. Traffic Density

- Traffic jam conditions recorded an average delivery time of 31.18 minutes.
- Low traffic conditions recorded an average delivery time of 21.27 minutes.
- Deliveries under traffic jam conditions took approximately 46.6% longer than those under low traffic conditions.

### 3. Weather Conditions

- Cloudy conditions recorded an average delivery time of 28.92 minutes.
- Foggy conditions recorded an average delivery time of 28.91 minutes.
- Sunny conditions recorded the lowest average delivery time of 21.86 minutes.

### 4. Delivery Distance

| Distance Category | Average Delivery Time |
|---|---:|
| Short | 22.18 minutes |
| Medium | 24.39 minutes |
| Long | 29.84 minutes |
| Very Long | 29.87 minutes |

Very long-distance deliveries took approximately 34.7% longer than short-distance deliveries.

### 5. Peak Ordering Hours

- Order demand was highest during evening hours.
- The peak ordering hour was between 9 PM and 10 PM, with 4,685 orders.
- High order volumes were observed between 5 PM and midnight.

### 6. Festival Impact

- Average delivery time during festivals was 45.52 minutes.
- Average delivery time during non-festival periods was 25.98 minutes.
- Festival periods were associated with substantially longer delivery times.

### 7. Correlation Analysis

| Variable | Correlation with Delivery Time |
|---|---:|
| Multiple Deliveries | 0.39 |
| Delivery Distance | 0.32 |
| Delivery Person Age | 0.29 |
| Vehicle Condition | -0.23 |
| Delivery Person Ratings | -0.33 |

Multiple deliveries showed the strongest positive correlation with delivery time among the numerical variables examined.

## Business Recommendations

- Consider increasing delivery personnel availability during evening peak hours.
- Incorporate traffic conditions into delivery time estimation.
- Adjust estimated delivery times based on weather and geographical distance.
- Optimize multiple-order assignment to reduce excessive delivery times.
- Plan additional operational capacity during festival periods.
- Monitor vehicle condition and delivery performance