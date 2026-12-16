-- Creating the Nobel_win table
CREATE TABLE Nobel_win (
    year INT,
    subject VARCHAR(50),
    winner VARCHAR(100),
    country VARCHAR(50),
    category VARCHAR(50)
);

-- Inserting sample data from the assessment PDF
INSERT INTO Nobel_win (year, subject, winner, country, category) VALUES
(1970, 'Physics', 'Hannes Alfven', 'Sweden', 'Scientist'),
(1970, 'Physics', 'Louis Neel', 'France', 'Scientist'),
(1970, 'Chemistry', 'Luis Federico Leloir', 'France', 'Scientist'),
(1970, 'Physiology', 'Ulf von Euler', 'Sweden', 'Scientist'),
(1970, 'Physiology', 'Bernard Katz', 'Germany', 'Scientist'),
(1970, 'Literature', 'Aleksandr Solzhenitsyn', 'Russia', 'Linguist'),
(1970, 'Economics', 'Paul Samuelson', 'USA', 'Economist'),
(1970, 'Physiology', 'Julius Axelrod', 'USA', 'Scientist'),
(1971, 'Physics', 'Dennis Gabor', 'Hungary', 'Scientist'),
(1971, 'Chemistry', 'Gerhard Herzberg', 'Germany', 'Scientist'),
(1971, 'Peace', 'Willy Brandt', 'Germany', 'Chancellor'),
(1971, 'Literature', 'Pablo Neruda', 'Chile', 'Linguist'),
(1971, 'Economics', 'Simon Kuznets', 'Russia', 'Economist'),
(1978, 'Peace', 'Anwar al-Sadat', 'Egypt', 'President'),
(1978, 'Peace', 'Menachem Begin', 'Israel', 'Prime Minister'),
(1987, 'Chemistry', 'Donald J. Cram', 'USA', 'Scientist'),
(1987, 'Chemistry', 'Jean-Marie Lehn', 'France', 'Scientist'),
(1987, 'Physiology', 'Susumu Tonegawa', 'Japan', 'Scientist'),
(1994, 'Economics', 'Reinhard Selten', 'Germany', 'Economist'),
(1994, 'Peace', 'Yitzhak Rabin', 'Israel', 'Prime Minister'),
(1987, 'Physics', 'Johannes Georg Bednorz', 'Germany', 'Scientist'),
(1987, 'Literature', 'Joseph Brodsky', 'Russia', 'Linguist'),
(1987, 'Economics', 'Robert Solow', 'USA', 'Economist'),
(1994, 'Literature', 'Kenzaburo Oe', 'Japan', 'Linguist');

-- 1. Find the Nobel prize winners of the year 1970. Return year, subject and winner.
SELECT year, subject, winner 
FROM Nobel_win 
WHERE year = 1970;

-- 2. Find the Nobel prize winners in Chemistry between 1965 and 1975 (inclusive). Return year, subject, winner and country.
SELECT year, subject, winner, country 
FROM Nobel_win 
WHERE subject = 'Chemistry' AND year BETWEEN 1965 AND 1975;

-- 3. Retrieve details of winners whose first name matches with the string ‘Louis’. Return year, subject, winner, country.
SELECT year, subject, winner, country 
FROM Nobel_win 
WHERE winner LIKE 'Louis%';

-- 4. Find Nobel prize winners for subjects that do not begin with the letter ‘P’. Order the result by year (descending) and winner (ascending).
SELECT * 
FROM Nobel_win 
WHERE subject NOT LIKE 'P%' 
ORDER BY year DESC, winner ASC;

-- 5. Find details of 1970 Nobel prize winners. Order the result by subject ascending except for ‘Chemistry’ and ‘Economics’ which will come at the end. Return year, subject, winner, country and category.
SELECT year, subject, winner, country, category 
FROM Nobel_win 
WHERE year = 1970 
ORDER BY 
    CASE 
        WHEN subject IN ('Chemistry', 'Economics') THEN 1 
        ELSE 0 
    END ASC, 
    subject ASC;
