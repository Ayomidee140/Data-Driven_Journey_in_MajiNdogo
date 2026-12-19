# showing all the table in the database
SHOW TABLES;

# Showing the location table
SELECT *
FROM location;

# Showing the visits table
SELECT *
FROM visits;

# Showing the water_source table
SELECT *
FROM water_source;

# Showing the data_dictionary for better summary understanding of each column given
SELECT *
FROM data_dictionary;

# Showing the unique type_of_water_source colunm from the water_source_table
SELECT DISTINCT type_of_water_source AS Unique_type_of_water_source
FROM water_source;

# Showing the time_in_queue column where time equal and greater than 500; in the visit table
SELECT * 
FROM visits
WHERE time_in_queue >= 500;
# Showing some specific source_ids affected in visis_table under the water_source_table
SELECT *
FROM water_source
WHERE source_id IN ('SoRu38869224',
				    'SoRu36096224',
                    'SoRu35083224',
                    'SoKo33124224',
                    'KiRu26095224',
					'SoRu38776224',
					'AmRu14089224',
	                'SoRu37635224', 
	               ' AkKi00881224');
# Showing the water_quality table that contain subjective_quality_score for each visit
SELECT *
FROM water_quality;
# Showing records where subjective_quality_score = 10, and the source was visited for the second time
SELECT *
FROM water_quality
WHERE 
	subjective_quality_score = 10
 AND   visit_count = 2;
 
 # Showing the well_pollution table
 SELECT *
 FROM well_pollution;
 # Showing where results column is clean and biological column is greater than 0.01 in well_pollution table
 SELECT *
 FROM well_pollution
 
 WHERE biological > 0.01
 AND   results = 'Clean';
 # Identifying the mistake in the description column with 'clean Bacteria'
 SELECT *
 FROM well_pollution
 WHERE description LIKE 'Clean %';
 
 UPDATE well_pollution
 SET description = 'Bacteria: E. coli'
 WHERE description =  'Clean Bacteria: E. coli';

SELECT *
FROM well_pollution
WHERE description = 'Bacteria: E. coli';
 
 UPDATE well_pollution
 SET description =  'Bacteria: Giardia Lamblia'
 WHERE description =  'Clean Bacteria: Giardia Lamblia';
	
SELECT *
FROM well_pollution
WHERE description = 'Bacteria: Giardia Lamblia';

UPDATE well_pollution
SET results = 'Contaminated: Biological'
WHERE biological > 0.01 AND results = 'Clean';

SELECT *
FROM well_pollution
WHERE results = 'Contaminated: Biological';

UPDATE well_pollution_copy
SET description = 'Bacteria: E. coli'
WHERE description = 'Clean Bacteria: E. coli';

SELECT *
FROM well_pollution_copy
WHERE description LIKE 'Clean %';

SET SQL_SAFE_UPDATES = 0;

UPDATE well_pollution_copy
SET description = 'Bacteria: Giardia Lamblia'
WHERE description = 'Clean Bacteria: Giardia Lamblia';

UPDATE well_pollution_copy
SET results = 'Contaminated: Biological'
WHERE biological > 0.01 AND results = 'Clean';


UPDATE well_pollution
SET description = 'Bacteria: Giardia Lamblia'
WHERE description = 'Clean Bacteria: Giardia Lamblia';

UPDATE well_pollution
SET description = 'Bacteria: E. coli'
WHERE description = 'Clean Bacteria: E. coli';

UPDATE well_pollution
SET results = 'Contaminated: Biological'
WHERE biological > 0.01 AND results = 'Clean';

