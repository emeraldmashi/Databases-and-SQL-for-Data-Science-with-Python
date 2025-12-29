--SELECT STATEMENT EXAMPLES

/* Select all the records from the table 'FilmLocations'. */
SELECT * FROM FilmLocations;

/* Retrieve the film names and director and writer names. */
SELECT Title, Director, Writer FROM FilmLocations;

/* Retrieve film names along with filming locations and release years. 
But we also want to restrict the output resultset to retrieve 
only the film records released in 2001 and onwards. */
SELECT Title, ReleaseYear, Locations FROM FilmLocations 
WHERE ReleaseYear>=2001;

/* Retrieve the fun facts and filming locations of all films. */
SELECT FunFacts, Locations FROM FilmLocations;

/* Retrieve the names of all films released in the 20th century and 
before (release years before 2000 including 2000), along with 
filming locations and release years. */
SELECT ReleaseYear, Title, Locations FROM FilmLocations
WHERE ReleaseYear<=2000;

/* Retrieve the names, production company names, filming locations, 
and release years of the films not written by James Cameron. */
SELECT Title, ProductionCompany, Locations, ReleaseYear FROM FilmLocations
WHERE Writer<>'James Cameron';

--COUNT, DISTINCT AND LIMIT STATEMENT EXAMPLES

/* Suppose we want to count the number of records or rows of the 
"FilmLocations" table. */
SELECT COUNT(*) FROM FilmLocations;

/*We want to count the number of locations of the films. 
But we also want to restrict the output result set so that 
we only retrieve the number of locations of the films 
written by a certain writer.*/
SELECT COUNT(Locations) FROM FilmLocations 
WHERE Writer = 'James Cameron';

/*Assume that we want to retrieve the titles of all films in the table 
so that duplicates will be discarded in the output result set.*/
SELECT DISTINCT Title FROM FilmLocations;

/*We want to retrieve the count of release years of the films produced 
by a specific company so that duplicate release years of those 
films will be discarded in the count.*/
SELECT COUNT(DISTINCT ReleaseYear) FROM FilmLocations 
WHERE ProductionCompany = 'Warner Bros. Pictures';

/*Retrieve only the first 25 rows from the table so that rows 
other than those are not in the output result set.*/
SELECT * FROM FilmLocations LIMIT 25;

/*Now, we want to retrieve 15 rows from the table starting from row 11.*/
SELECT * FROM FilmLocations LIMIT 15 OFFSET 10;

/*Retrieve the number of locations of the films which are directed by 
Woody Allen.*/
SELECT COUNT(Locations) FROM FilmLocations 
WHERE Director = 'Woody Allen';

/*Retrieve the number of films shot at Russian Hill.*/
SELECT COUNT(*) FROM FilmLocations WHERE Locations = 'Russian Hill';

/*Retrieve the number of rows having a release year older than 1950 
from the "FilmLocations" table.*/
SELECT COUNT(*) FROM FilmLocations WHERE ReleaseYear<1950;

/*Retrieve the names of all unique films released in the 21st century 
and onwards, along with their release years.*/
SELECT  DISTINCT Title, ReleaseYear FROM FilmLocations 
WHERE ReleaseYear>=2001;

/*Retrieve the directors' names and their distinct films shot at City Hall.*/
SELECT  DISTINCT Title, Director FROM FilmLocations 
WHERE Locations = 'City Hall';

/*Retrieve the number of distributors who distributed films with the 1st actor, 
Clint Eastwood.*/
SELECT COUNT(DISTINCT Distributor) FROM FilmLocations 
WHERE Actor1 = 'Clint Eastwood';

/*Retrieve the names of the first 50 films.*/
SELECT DISTINCT Title FROM FilmLocations LIMIT 50;

/*Retrieve the first 10 film names released in 2015*/
SELECT DISTINCT Title FROM FilmLocations 
WHERE ReleaseYear = 2015 LIMIT 10;

/*Retrieve the next 3 film names that follow after the first 5 films 
released in 2015.*/
SELECT DISTINCT Title FROM FilmLocations 
WHERE ReleaseYear = 2015 LIMIT 3 OFFSET 5; 

--INSERT, UPDATE AND DELETE STATEMENT EXAMPLES

/*Creating a new table*/
CREATE TABLE Instructor (
    ins_id INT PRIMARY KEY, 
    lastname VARCHAR (50), 
    firstname VARCHAR (50), 
    city VARCHAR(50), 
    country VARCHAR(50));

INSERT INTO Instructor(ins_id, lastname, firstname, city, country)
VALUES 
('1', 'Ahuja', 'Rav', 'Toronto', 'CA'),
('2', 'Chong', 'Raul', 'Toronto', 'CA'),
('3', 'Vasudevan', 'Hima', 'Chicago', 'US');

/*Insert a new instructor record with id 4 for 
Sandip Saha who lives in Edmonton, CA into the “Instructor” table.*/
INSERT INTO Instructor(ins_id, lastname, firstname, city, country)
VALUES('4', 'Saha', 'Sandip', 'Edmonton', 'CA');

/*Insert two new instructor records into the “Instructor” table. 
First record with id 5 for John Doe who lives in Sydney, AU. 
Second record with id 6 for Jane Doe who lives in Dhaka, BD. */
INSERT INTO Instructor(ins_id, lastname, firstname, city, country)
VALUES
('5', 'Doe', 'John', 'Sydney', 'AU'),
('6', 'Doe', 'Jane', 'Dhaka', 'BD');

/*Insert a new instructor record with id 7 for 
Antonio Cangiano who lives in Vancouver, CA into the “Instructor” table.*/
INSERT INTO Instructor(ins_id, lastname, firstname, city, country)
VALUES('7', 'Cangiano', 'Antonio', 'Vancouver', 'CA');

/*Insert two new instructor records into the “Instructor” table. 
First record with id 8 for Steve Ryan who lives in Barlby, GB. 
Second record with id 9 for Ramesh Sannareddy who lives in Hyderabad,IN.*/
INSERT INTO Instructor(ins_id, lastname, firstname, city, country)
VALUES
('8', 'Ryan', 'Steve', 'Barlby', 'GB'),
('9', 'Sannareddy', 'Ramesh', 'Hyderabad', 'IN');

/*Update the city for Sandip to Toronto.*/
UPDATE Instructor
SET city = 'Toronto'
WHERE firstname = 'Sandip';

/*Update the city and country for Doe with 
id 5 to Dubai and AE respectively.*/
UPDATE Instructor
SET city = 'Dubai', country = 'AE'
WHERE ins_id = 5;

/*Update the city of the instructor record to Markham whose id is 1.*/
UPDATE Instructor
SET city = 'Markham'
WHERE ins_id = 1;

/*Update the city and country for Sandip with id 4 to Dhaka and BD 
respectively.*/
UPDATE Instructor
SET city = 'Dhaka', country = 'BD'
WHERE ins_id = 4;

/*Remove the instructor record of Doe whose id is 6.*/
DELETE FROM Instructor
WHERE ins_id=6;

/*Remove the instructor record of Hima.*/
DELETE FROM Instructor
WHERE firstname = 'Hima';