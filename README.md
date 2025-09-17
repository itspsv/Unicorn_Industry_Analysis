# Unicorn Industry Analysis (2019–2021)

## Overview
This project analyzes high-growth companies (“unicorns”) to identify which industries are performing the best. The goal is to help investors understand trends in emerging markets and high-value startups.

We focus on:
- Identifying the **top 3 industries** based on the number of new unicorns created between **2019 and 2021**.
- Calculating the **number of unicorns per year** and their **average valuations in billions of USD** for these industries.

---

## Database
The analysis uses the `unicorns` database, which contains the following tables:

### `dates`
| Column        | Description                                  |
|-------------- |---------------------------------------------|
| `company_id`  | Unique ID for each company                  |
| `date_joined` | Date the company became a unicorn           |
| `year_founded`| Year the company was founded                |

### `funding`
| Column            | Description                                  |
|----------------- |---------------------------------------------|
| `company_id`     | Unique company ID                            |
| `valuation`      | Company value in USD                         |
| `funding`        | Funding amount in USD                        |
| `select_investors` | List of key investors                       |

### `industries`
| Column       | Description                                  |
|------------- |---------------------------------------------|
| `company_id` | Unique company ID                            |
| `industry`   | Industry of the company                      |

### `companies`
| Column       | Description                                  |
|------------- |---------------------------------------------|
| `company_id` | Unique company ID                            |
| `company`    | Company name                                 |
| `city`       | Headquarters city                            |
| `country`    | Headquarters country                         |
| `continent`  | Headquarters continent                       |

---

## Output
The final output table contains:

| industry       | year | num_unicorns | average_valuation_billions |
| -------------- | ---- | -------------| --------------------------|
| Top industry   | 2021 | ---          | ---                        |
| Top industry   | 2020 | ---          | ---                        |
| Top industry   | 2019 | ---          | ---                        |

- Sorted by `year DESC` and `num_unicorns DESC`.
- `average_valuation_billions` is rounded to 2 decimals.

---

## Approach
1. **Identify top 3 industries** by total unicorns in 2019–2021.
2. **Join** `dates`, `industries`, and `funding` to gather yearly stats.
3. **Aggregate** data by industry and year:
   - Count of unicorns
   - Average valuation (converted to billions)
4. **Sort** results by year (descending) and number of unicorns (descending).

---

## Technology
- SQL (PostgreSQL/MySQL compatible)
- Python (pandas for result validation)

---

## Usage
Run the SQL query to generate a pandas DataFrame called `df` containing the final output:

```python
import pandas as pd

df = pd.read_sql_query("<SQL_QUERY>", conn)
print(df.head())
