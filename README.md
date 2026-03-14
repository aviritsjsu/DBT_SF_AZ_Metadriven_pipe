# DBT_SF_AZ_Metadriven_pipe

A Metadata driven pipeline implementing a medallion architecture (Bronze → Silver → Gold) for Airbnb data in Snowflake.

## Project Structure

```
aws_dbt_snowflake_project/
├── models/
│   ├── bronze/          # Raw data ingestion from staging
│   ├── silver/          # Cleaned and transformed data
│   ├── gold/            # Business-ready aggregated data
│   │   └── ephemeral/   # Ephemeral models for snapshots
│   └── sources/         # Source definitions
├── snapshots/           # SCD Type 2 snapshots
├── macros/              # Custom Jinja macros
└── analyses/            # Ad-hoc SQL queries
```

## Setup

### Prerequisites
- Python 3.10+
- Snowflake account
- uv package manager

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd DBT_Snowflake
   ```

2. **Create virtual environment**
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate  # On macOS/Linux
   ```

3. **Install dependencies**
   ```bash
   uv sync
   ```

4. **Configure dbt profile**
   
   Create `~/.dbt/profiles.yml`:
   ```yaml
   aws_dbt_snowflake_project:
     outputs:
       dev:
         account: <your-snowflake-account>
         database: AIRBNB
         password: <your-password>
         role: ACCOUNTADMIN
         schema: dbt_schema
         threads: 1
         type: snowflake
         user: <your-username>
         warehouse: COMPUTE_WH
     target: dev
   ```

5. **Test connection**
   ```bash
   cd aws_dbt_snowflake_project
   dbt debug
   ```

## Usage

### Run all models
```bash
dbt run
```

### Run specific layer
```bash
dbt run --select bronze
dbt run --select silver
dbt run --select gold
```

### Create snapshots
```bash
dbt snapshot
```

### Compile models
```bash
dbt compile
```

## Data Flow

1. **Bronze Layer**: Incremental load from `AIRBNB.STAGING` schema
   - `bronze_bookings`
   - `bronze_hosts`
   - `bronze_listings`

2. **Silver Layer**: Cleaned and enriched data
   - `silver_bookings` - Calculated total booking amounts
   - `silver_hosts` - Response rate quality categorization
   - `silver_listings` - Price categorization tags

3. **Gold Layer**: Business-ready models
   - `obt` - One Big Table joining all dimensions
   - Ephemeral models for snapshot sources
   - SCD Type 2 snapshots: `dim_bookings`, `dim_hosts`, `dim_listings`

## Custom Macros

- `multiply(x, y, precision)` - Multiply and round values
- `tag(col)` - Categorize numeric values into low/medium/high
- `generate_schema_name()` - Custom schema naming logic

## Notes

- All bronze and silver models use incremental materialization
- Gold layer uses table materialization
- Snapshots track historical changes using timestamp strategy
- Credentials are stored in `~/.dbt/profiles.yml` (not in repo)
