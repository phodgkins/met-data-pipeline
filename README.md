# met-data-pipeline
Repository containing an e2e pipeline for the Metropolitan Museum of Art's collection, creating a tableau dashboard to evaluate the diversity of the departments.  

## Pipeline layout
This pipeline relies on having uploaded a csv file containing the raw Met museum data pulled from Kaggle and put into an S3 bucket. That S3 bucket is connected to Snowflake via Fivetran, and then the dbt pipeline takes the data from the S3 database in Snowflake and creates 3 tables: Art, Artists, and Departments.  

## Commands
To run the dbt portion of the pipeline, activate your dbt environment and run `dbt run`.  

## Tables
Art - having a primary key of object id, contains all the information about the individual pieces of art in the Met collection, including title, medium, potential date of the object.  

Artist - contains first and last name of artist, the date range of their career, and their typical mediums.  

Department - contains department name and count of objects in the department.  
