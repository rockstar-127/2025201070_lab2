-- Make a procedure SendWatchTimeReport() which internally calls
-- GetWatchHistoryBySubscriber() for all subscribers, but only if they have watched
-- something.

-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS SendWatchTimeReport;

DELIMITER //

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE id INT;

    -- Cursor for subscribers who have watched something
    DECLARE curr CURSOR FOR
        SELECT DISTINCT s.SubscriberID
        FROM WatchHistory w
        JOIN Subscribers s ON w.SubscriberID = s.SubscriberID
        WHERE w.WatchTime > 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN curr;

    read_loop: LOOP
        FETCH curr INTO id;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Call your existing procedure for this subscriber id
        CALL GetWatchHistoryBySubscriber(id);

    END LOOP;

    CLOSE curr;
    -- DEALLOCATE curr; 
END //

DELIMITER ;

CALL SendWatchTimeReport();
