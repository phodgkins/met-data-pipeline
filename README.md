# met-data-pipeline
Repository containing an e2e pipeline for the Metropolitan Museum of Art's collection, creating a tableau dashboard to evaluate the diversity of the departments.  

## Pipeline layout
This pipeline relies on having uploaded a csv file containing the raw Met museum data pulled from Kaggle and put into an S3 bucket. That S3 bucket is connected to Snowflake via Fivetran, and then the dbt pipeline takes the data from the S3 database in Snowflake and creates 3 tables: dim_Art, dim_Artists, and fct_Departments. The new dbt-created tables in Snowflake can be accessed through Tableau using the Snowflake cloud connection and the private key encryption for login.   

## Commands
To run the dbt portion of the pipeline, activate your dbt environment and run `dbt run`.  
To view the dbt documentation in your browser, run `dbt docs serve`.  

## Tables
dim_Art - having a primary key of object id, contains all the information about the individual pieces of art in the Met collection, including title, medium, potential date of the object.  

dim_Artist - contains first and last name of artist, the date range of their career, and their typical mediums.  

fct_Department - contains department name and count of objects in the department.  
