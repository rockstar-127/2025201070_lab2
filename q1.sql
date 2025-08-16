-- -- the procedure is created at the bottom if you don't have the data base the this script will create one named "MovieData"
-- -- Create database if it doesn't exist
-- CREATE DATABASE IF NOT EXISTS MovieData;
-- USE MovieData;

-- -- Drop tables if exists
-- DROP TABLE IF EXISTS WatchHistory;
-- DROP TABLE IF EXISTS Subscribers;
-- DROP TABLE IF EXISTS Shows;

-- -- Create Tables
-- CREATE TABLE Shows (
--     ShowID INT PRIMARY KEY,
--     Title VARCHAR(100),
--     Genre VARCHAR(50),
--     ReleaseYear INT
-- );

-- CREATE TABLE Subscribers (
--     SubscriberID INT PRIMARY KEY,
--     SubscriberName VARCHAR(100),
--     SubscriptionDate DATE
-- );

-- CREATE TABLE WatchHistory (
--     HistoryID INT PRIMARY KEY,
--     ShowID INT,
--     SubscriberID INT,
--     WatchTime INT, -- Duration in minutes
--     FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
--     FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
-- );

-- -- Insert Sample Data
-- INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES
-- (1, 'Stranger Things', 'Sci-Fi', 2016),
-- (2, 'The Crown', 'Drama', 2016),
-- (3, 'The Witcher', 'Fantasy', 2019);

-- INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES
-- (1, 'Emily Clark', '2023-01-10'),
-- (2, 'Chris Adams', '2023-02-15'),
-- (3, 'Jordan Smith', '2023-03-05');

-- INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID, WatchTime) VALUES
-- (1, 1, 1, 100),
-- (2, 1, 2, 10),
-- (3, 2, 1, 20),
-- (4, 2, 2, 40),
-- (5, 2, 3, 10),
-- (6, 3, 2, 10),
-- (7, 3, 1, 10);

-- ListAllSubscribers() – Stored procedure that uses a cursor to iterate through all
-- Subscribers and prints their names.

-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS ListAllSubscribers;

DELIMITER //
CREATE PROCEDURE ListAllSubscribers()
BEGIN
    -- using curser for iterate through the subscriber 
    -- declaring curser 
    DECLARE done INT DEFAULT FALSE;
    DECLARE nameofsubscriber VARCHAR(100);

    DECLARE curr CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    -- opening the curser
    OPEN curr;

    read_loop: LOOP
        FETCH curr INTO nameofsubscriber;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT nameofsubscriber AS SubscriberName;
    END LOOP;

    CLOSE curr;
   --  DEALLOCATE curr;
END //
DELIMITER ;

-- Call procedure
CALL ListAllSubscribers();
