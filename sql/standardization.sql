-- STANDARDIZATION

-- Change weight into type FLOAT
ALTER TABLE animals_staging
ALTER COLUMN weight TYPE FLOAT
USING weight :: FLOAT;

-- Change body_length to type INTEGER
-- Check for non-digit entries
SELECT body_length FROM animals_staging WHERE body_length !~ '^[0-9.]+$';

-- Change column to INTEGER
ALTER TABLE animals_staging
ALTER COLUMN body_length TYPE INTEGER
USING body_length :: INTEGER;

-- Make negative entries positive
UPDATE animals_staging
SET body_length = body_length * -1
WHERE body_length < 0;

-- Find the genders that are not male or female
SELECT * 
FROM animals_staging
WHERE gender NOT IN ('male', 'female');

-- Turn those entries into NULL
UPDATE animals_staging
SET gender = NULL
WHERE gender NOT IN ('male', 'female');


-- Check the different types of animals observed
SELECT animal_type FROM animals_staging
GROUP BY animal_type;
-- Correct the spelling errors on the animal_type entries
UPDATE animals_staging
SET animal_type = CASE
    WHEN LOWER(animal_type) IN ('red squirrell', 'red squirel') THEN 'red squirrel'
    WHEN LOWER(animal_type) IN ('wedgehod', 'ledgehod') THEN 'hedgehog'
    WHEN LOWER(animal_type) IN ('european bisson', 'european bison™', 'european buster') THEN 'european bison'
    WHEN LOWER(animal_type) LIKE 'lynx%' THEN 'lynx'
    ELSE LOWER(animal_type)
END;

-- Check the different countries where observations were made
SELECT country FROM animals_staging
GROUP BY country;
-- Correct the spelling errors on the country entries
UPDATE animals_staging
SET country = CASE
    WHEN LOWER(country) IN ('cz', 'cc', 'czech') THEN 'czech republic'
    WHEN LOWER(country) IN ('hu', 'hungry') THEN 'hungary'
    WHEN LOWER(country) IN ('pl') THEN 'poland'
    WHEN LOWER(country) IN ('de') THEN 'germany'
    ELSE LOWER(country)
END;


SELECT * FROM animals_staging
WHERE country LIKE 'Australia';



SELECT * FROM animals_staging;