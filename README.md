# HR Employee Attrition Data Cleaning and Analysis using SQL

## Project Overview

This project focuses on cleaning, validating, and analyzing an HR Employee Attrition dataset using SQL. The objective was to improve data quality, identify inconsistencies, and generate meaningful workforce insights through exploratory data analysis.

## Dataset

The dataset contains employee demographic, job-related, and compensation information, along with attrition status. It was used to practice real-world data cleaning techniques and analytical SQL queries.

## Objectives

* Create a clean and analysis-ready dataset
* Identify and handle data quality issues
* Validate employee records
* Remove redundant information
* Perform exploratory data analysis (EDA)
* Generate workforce and attrition insights

## Data Cleaning Process

### 1. Created a Staging Table

* Created a duplicate working table to preserve the original dataset.

### 2. Data Validation

* Examined dataset structure and column data types.
* Verified data consistency across records.

### 3. Duplicate Record Check

* Checked for duplicate employee records using EmployeeNumber.
* Confirmed data uniqueness and integrity.

### 4. Missing Value Analysis

* Inspected columns for NULL and missing values.
* Evaluated data completeness.

### 5. Data Standardization

* Standardized categorical values.
* Removed unwanted spaces and formatting inconsistencies.

### 6. Removed Redundant Columns

* Identified columns containing constant values.
* Removed non-informative fields such as:

  * Over18
  * EmployeeCount
  * StandardHours

### 7. Data Quality Checks

* Validated numerical fields such as Age, MonthlyIncome, and YearsAtCompany.
* Checked for invalid or unrealistic values.

## Exploratory Data Analysis

The following analyses were performed:

* Employee Attrition Distribution
* Department-wise Attrition Analysis
* Average Monthly Income by Job Role
* Average Employee Age by Attrition Status
* Workforce Demographic Insights

## SQL Concepts Used

* SELECT Statements
* WHERE Clause
* GROUP BY
* ORDER BY
* Aggregate Functions (COUNT, AVG)
* Window Functions
* Data Cleaning Techniques
* Data Validation Queries
* Table Alterations

## Tools Used

* MySQL
* MySQL Workbench
* GitHub

## Key Insights

* Identified employee attrition patterns across departments.
* Compared salary distribution among different job roles.
* Analyzed workforce demographics and retention trends.
* Improved dataset quality for accurate analysis.
**Author:** Ananya Prakash
**Role:** Aspiring Data Analyst
