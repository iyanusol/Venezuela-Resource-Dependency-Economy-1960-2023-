# 🇻🇪 Venezuela: Resource Dependency & Economic Volatility (1960–2024)

## Project Overview
This project analyzes Venezuela’s long-term economic performance through the lens of **resource dependency**, focusing on the relationship between oil rents, fuel export dependence, and GDP growth from **1960 to 2024**.

Using data from the World Bank World Development Indicators (WDI), the analysis combines **SQL, Excel, Power Query, and Power BI** to uncover how heavy reliance on oil exports has contributed to economic volatility, structural fragility, and prolonged contraction—particularly after 2014.

![Dashboard Main](images/Dashboard%20Main.png)

---

## Key Questions Explored
- How volatile has Venezuela’s GDP growth been over time?
- To what extent do oil rents dominate total natural resource rents?
- Is higher fuel export dependence associated with economic instability?
- What changed structurally after 2014?

---

## Tools & Technologies
- **SQL (MySQL)** – initial data extraction and filtering  
- **Excel** – raw data inspection and early cleaning  
- **Power Query** – advanced data transformation and recovery  
- **Power BI** – data modeling, DAX, and visualization  
- **Adobe Illustrator** – layout and background design  

---

## Data Sources
- World Bank World Development Indicators (WDI)
  - GDP (current USD)
  - GDP growth (%)
  - Oil rents (% of GDP)
  - Fuel exports (% of merchandise exports)
  - Total natural resource rents (% of GDP)

---

## Data Cleaning & Preparation

### 1. Initial SQL Cleaning (and a Critical Issue)
Data was first filtered in **MySQL** to focus on Venezuela (`country_iso3 = 'VEN'`) and key indicators.

However, during this step, an important issue was discovered:

> **SQL filtering removed all rows from 2014–2024 because multiple indicator columns contained NULL values**, causing those years to be excluded unintentionally.

This resulted in a cleaned dataset ending at **2013**, despite the raw source containing values up to **2024**.

![MySQL Cleaning](images/mysql-3.png)
![MySQL Cleaning](images/mysql-5.png)

---

### 2. Excel Validation
Before proceeding, the raw Excel file was reviewed to confirm:
- 2014–2024 data **did exist**
- NULL values were indicator-specific, not year-wide

This step confirmed the issue was not missing data, but **over-aggressive SQL filtering**.

![Excel Cleaning](images/excel_cleaning.png)

---

### 3. Power Query Recovery Strategy
Instead of re-running SQL and risking further data loss, a **Power Query workaround** was implemented:

**Approach:**
- Re-import the original prepped Excel file
- Filter **only by year (2014–2024)** in Power Query
- Keep NULL values intact
- Append recovered rows back into the analytics table

This preserved data continuity while maintaining transparency about missing indicators.

![Power BI – Power Query](images/powerbi-1.png)
![Power BI – Power Query](images/powerbi-2.png)

---

### 4. Data Model & Relationships
A clean star-style structure was maintained in Power BI, with a single fact table and consistent year-based relationships to support time-series analysis and projections.

![Relationships](images/relationships.png)

---

## Dashboard Design & Storytelling

### Page 1: Historical Context (1970–2013)
This page establishes the long-term pattern:
- Highly volatile GDP growth
- Oil rents consistently dominating total resource rents
- Structural dependence long before the 2014 collapse

![Dashboard Page 1](images/Dashboard%20Main.png)

**Key Insight:**  
Venezuela’s economy experienced brief expansions followed by sharp contractions, reflecting deep structural dependence on oil rather than sustainable growth.

---

### Page 2: Crisis & Projection Period (2014–2024)
This page isolates the post-2014 period to highlight:
- Sustained negative average GDP growth
- Continued dominance of oil and fuel exports
- Weak correlation between high export dependence and positive growth

![Dashboard Page 2](images/Dashboard%20Page%202.png)

**Gauge Visual (Projected GDP Growth):**  
The gauge emphasizes prolonged contraction rather than short-term volatility.

---

## Key Insights Uncovered

- **GDP growth is highly volatile**, with rare peaks followed by severe contractions.
- **Oil rents account for the majority of total natural resource rents**, confirming extreme concentration risk.
- **Higher fuel export dependence does not translate to stable growth**; instead, it amplifies volatility.
- **Post-2014 economic collapse is structural**, not cyclical, as dependence persists despite falling output.

---

## Design Process
Dashboard layout and visual hierarchy were planned in Adobe Illustrator before implementation in Power BI to ensure:
- Clear executive flow
- Balanced visuals and narrative text
- Consistent color and emphasis

![Adobe Layout](images/adobe%20layout%20design.png)
![Background Design](images/background_design%20adobe.png)

---

## What This Project Demonstrates
- End-to-end analytics workflow (SQL → Excel → Power Query → Power BI)
- Real-world data issues and recovery strategies
- Strong data storytelling and visual design
- Policy- and economics-oriented analytical thinking

---

## Future Enhancements
- Add comparative analysis with other oil-dependent economies
- Introduce inflation-adjusted GDP
- Integrate IMF or OPEC production data
- Expand projections using scenario modeling

---

## Author
**Iyanu Solomon Adebara**  
Data Analyst | Power BI | SQL | Economic & Policy Analytics  

🔗 GitHub: https://github.com/iyanusol
LinkedIn: https://www.linkedin.com/in/iyanu-adebara-5a62a0103/
Website: https://iyanuadebara.wixsite.com/my-site-1
