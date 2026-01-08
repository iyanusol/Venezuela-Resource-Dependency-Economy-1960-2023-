CREATE DATABASE IF NOT EXISTS venezuela_wdi;
USE venezuela_wdi;

DROP TABLE IF EXISTS wdi_venezuela;

CREATE TABLE wdi_venezuela (
  country_iso3 CHAR(3) NOT NULL,
  year INT NOT NULL,

  oil_rents_pct_gdp DECIMAL(10,6) NULL,
  total_natural_resource_rents_pct_gdp DECIMAL(10,6) NULL,
  fuel_exports_pct_merch_exports DECIMAL(10,6) NULL,
  ores_and_metals_exports_pct_merch_exports DECIMAL(10,6) NULL,

  gdp_current_usd BIGINT NULL,
  gdp_growth_pct DECIMAL(10,6) NULL,

  PRIMARY KEY (year)
);

SELECT COUNT(*) AS row_count
FROM venezuela_wdi_raw_prepped;


SELECT *
FROM venezuela_wdi_raw_prepped
ORDER BY year
LIMIT 10;


CREATE OR REPLACE VIEW vw_venezuela_economy AS
SELECT
    year,
    oil_rents_pct_gdp,
    total_natural_resource_rents_pct_gdp,
    fuel_exports_pct_merch_exports,
    gdp_current_usd,
    gdp_growth_pct
FROM venezuela_wdi_raw_prepped
WHERE year IS NOT NULL;


CREATE TABLE IF NOT EXISTS wdi_venezuela_clean AS
SELECT
    year,
    oil_rents_pct_gdp,
    total_natural_resource_rents_pct_gdp,
    fuel_exports_pct_merch_exports,
    gdp_current_usd,
    gdp_growth_pct
FROM venezuela_wdi_raw_prepped
WHERE year IS NOT NULL
ORDER BY year;

CREATE TABLE IF NOT EXISTS wdi_venezuela_analytics AS
SELECT
    year,

    oil_rents_pct_gdp,
    total_natural_resource_rents_pct_gdp,
    fuel_exports_pct_merch_exports,
    gdp_current_usd,
    gdp_growth_pct,

    /* Growth classification */
    CASE
        WHEN gdp_growth_pct >= 5 THEN 'High Growth'
        WHEN gdp_growth_pct < 0 THEN 'Negative Growth'
        ELSE 'Moderate Growth'
    END AS gdp_growth_category,

    /* Fuel dependency band */
    CASE
        WHEN fuel_exports_pct_merch_exports >= 90 THEN 'Very High Fuel Dependency'
        WHEN fuel_exports_pct_merch_exports >= 70 THEN 'High Fuel Dependency'
        ELSE 'Lower Fuel Dependency'
    END AS fuel_dependency_band,

    /* Year label (helps slicers & visuals) */
    CONCAT('Year ', year) AS year_label

FROM wdi_venezuela_clean
ORDER BY year;
