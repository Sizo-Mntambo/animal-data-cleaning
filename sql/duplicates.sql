-- CLEANING COLUMNS & ROWS

-- Remove entries where the animal_type is NULL
DELETE FROM animals_staging
WHERE animals_staging.animal_type IS NULL;

-- Remove the animal_name column
ALTER TABLE animals_staging
DROP COLUMN animal_name;

-- Delete the first row which is a duplication of the headers
DELETE FROM animals_staging
WHERE ctid IN (
    SELECT ctid
    FROM animals_staging
    LIMIT 1
);

-- Add a unique id to the animal_code column
ALTER TABLE animals_staging
DROP COLUMN animal_code;

ALTER TABLE animals_staging
ADD COLUMN animal_code SERIAL;





