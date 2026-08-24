# Federal Data Terminations and Modifications Analysis

## Overview

Public data allows researchers, journalists, policymakers, healthcare professionals, analysts, and members of the public to independently examine what is happening in their communities and across the country.

This project analyzes documented changes to federal public data since January 2025 using the **Federal Data Terminations Tracker**.

I originally began this project after hearing reports about federal datasets being removed or altered. Rather than relying only on the headline number, I wanted to examine the underlying data myself and determine what types of changes were actually documented.

The analysis revealed a much more nuanced story.

---

## Research Questions

This project examines:

1. Which subject areas account for the most documented federal data changes?
2. Which federal agencies account for the most documented changes?
3. How many records represent full dataset terminations versus removed data elements or other disruptions?
4. Why does health-related data represent such a large share of the tracker?
5. What patterns appear specifically within health-related federal data?
6. What limitations should be considered when interpreting the tracker?

---

## Data Source

**Federal Data Terminations Tracker**  
Snapshot analyzed: **August 17, 2026**

The raw dataset contained:

- **375 records**
- **18 original fields**

The tracker documents significant changes to federal datasets, data elements, tools, publications, and related information resources.

Source:  
https://dataindex.us/terminations-tracker/

---

## Tools Used

- **MySQL** — data storage, transformation, validation, and SQL exploratory analysis
- **Python** — raw data ingestion
- **pandas** — exploratory data analysis and validation
- **Matplotlib** — data visualization
- **Jupyter Notebook / VS Code** — analytical documentation and Python EDA

---

## ELT Workflow

This project uses an **Extract → Load → Transform (ELT)** workflow.

### Extract

The August 17, 2026 tracker snapshot was downloaded as a CSV file and preserved as the raw source.

### Load

A Python ingestion script was created to load the raw CSV into a local MySQL database.

During initial testing, a MySQL Workbench import produced the correct row count but misaligned several fields. This demonstrated that row-count validation alone was insufficient.

The ingestion process was replaced with a Python-based CSV loader, and individual records were validated before analysis continued.

### Transform

SQL was used to create a cleaned analytical table.

Transformations included:

- standardizing column names
- trimming whitespace
- converting blank strings to SQL NULL values
- preserving the original raw table
- creating a derived `change_category` field
- validating category totals and record counts

---

## Key Findings

### 1. Health represented 42.1% of documented tracker entries

Of the 375 documented records:

- **Health: 158 (42.1%)**
- Education: 32 (8.5%)
- Immigration: 20 (5.3%)
- Veterans: 20 (5.3%)
- Labor: 18 (4.8%)

Health was substantially more represented than any other subject area in this tracker snapshot.

![Documented Federal Data Changes by Subject Area](visuals/01_subject_area_changes.png)

---

### 2. Most documented changes involved removed data elements

Of the 375 records:

- **337 (89.9%) — Data Element Removed**
- **30 (8.0%) — Dataset Terminated**
- 3 — Tool Removed
- 2 — Multiple Tabulations Discontinued
- 1 — Proposed Termination
- 1 — Publication Suspended
- 1 — Reports Discontinued, Data Still Available

This distinction is important because the dominant pattern was not the complete termination of datasets.

Instead, most records involved changes to information contained within existing data resources.

![Types of Documented Federal Data Changes](visuals/02_change_types.png)

---

### 3. CDC had the most documented changes

The agencies with the highest number of documented tracker entries were:

- **CDC — 51**
- **ACF — 42**
- **Department of Education — 31**
- VA — 20
- CMS — 19
- HHS — 16

These counts represent documented tracker entries and should not be interpreted as measures of agency performance or the percentage of each agency's overall data portfolio affected.

![Federal Agencies With the Most Documented Data Changes](visuals/03_top_agencies.png)

---

### 4. Health-related changes were concentrated in several agencies

Among the 158 health-related records:

- CDC — 51
- ACF — 41
- CMS — 19
- HHS — 16
- SAMHSA — 11
- HRSA — 9
- NIH — 5
- FDA — 3

Approximately **97.5% of health-related records represented Data Element Removed**, rather than complete dataset termination.

![Health-Related Federal Data Changes by Agency](visuals/04_health_changes_by_agency.png)

---

### 5. The tracker's "Datasets Terminated" section required additional interpretation

The tracker contains **38 records** within its broad *Datasets Terminated* section.

However, analysis of the detailed status field showed:

- **30 (78.9%) — Dataset Terminated**
- 3 (7.9%) — Tool Removed
- 2 (5.3%) — Multiple Tabulations Discontinued
- 1 (2.6%) — Proposed Termination
- 1 (2.6%) — Publication Suspended
- 1 (2.6%) — Reports Discontinued, Data Still Available

This demonstrates why analysts should examine underlying definitions rather than relying only on headline category labels.

![Breakdown of the Tracker's Datasets Terminated Section](visuals/05_terminated_section_breakdown.png)

---

## Analytical Takeaway

The analysis did not support the simple conclusion that hundreds of federal datasets had been deleted.

Instead, the tracker documents several different forms of change.

The largest pattern was the **removal of data elements**, particularly within health-related resources.

This raises broader questions about longitudinal analysis, reproducibility, population-level research, and whether future analysts will have access to the same information that was previously available.

For me, this project reinforced that data analysis is about more than technical tools.

Analysts also have a responsibility to understand:

- where information comes from
- what has changed
- what is missing
- whether comparisons remain valid
- whether findings are reproducible
- whether conclusions accurately reflect the underlying evidence

**Data integrity is not only about cleaning data correctly. It is about preserving our ability to know.**

---

## Limitations

This project analyzes the **August 17, 2026 snapshot** of the Federal Data Terminations Tracker.

The tracker should not be interpreted as a complete census of every federal dataset or every federal data change since January 2025.

Additional limitations include:

- one tracker record does not represent a standardized amount of impact
- agencies produce different numbers and types of data products
- one removed variable and one complete dataset termination can each appear as a single record
- counts measure documented frequency rather than societal or research impact
- the tracker continues to evolve as additional evidence becomes available

Therefore, findings describe the composition of this tracker snapshot rather than the total universe of federal data changes.

---

## Repository Structure

```text
data/raw/            Original source data
scripts/             Python ingestion pipeline
sql/                 SQL transformations and exploratory queries
notebooks/           Python exploratory data analysis
visuals/             Publication-ready visualizations