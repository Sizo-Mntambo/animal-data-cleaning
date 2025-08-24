-- CREATE TABLES

CREATE TABLE IF NOT EXISTS animals (
	animal_type TEXT,
	country TEXT,
	weight TEXT,
	body_length TEXT,
	gender TEXT,
	animal_code TEXT,
	latitude TEXT,
	longitude TEXT,
	animal_name TEXT,
	observation_date TEXT,
	data_compiler TEXT	
);

-- Duplicate the animals table to prepare for cleaning
CREATE TABLE IF NOT EXISTS animals_staging
AS TABLE animals;

