-- AddSubscriberIfNotExists(IN subName VARCHAR(100)) – Adds a new subscriber into the Subscribers table, checking if the subscriber name already exists.

-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS AddSubscriberIfNotExists;

-- altering the table so that we can ignore the same name
-- NOTE - 2 subscriber can have same name with different id but as this case was not considered on the assignment so i also
-- didn't consider that 
ALTER TABLE Subscribers ADD UNIQUE (SubscriberName);

DELIMITER //

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE lastID INT DEFAULT 0;

    -- Get the last used SubscriberID
    SELECT IFNULL(MAX(SubscriberID), 0) INTO lastID
    FROM Subscribers;


    -- Insert the new subscriber with the new ID, ignore if name already exists
    INSERT IGNORE INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
    VALUES (lastID + 1, subName, CURDATE());
END //

DELIMITER ;



CALL AddSubscriberIfNotExists("Light yagami");
