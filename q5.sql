-- Write a procedure with a cursor that loops through each subscriber and for each
-- subscriber GetWatchHistoryBySubscriber() to print their watch history.

DROP PROCEDURE IF EXISTS WatchHistoryofall;

DELIMITER //
CREATE PROCEDURE WatchHistoryofall()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE currid INT ; 

    DECLARE curr CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN curr;

    read_loop: LOOP
        FETCH curr INTO currid;
        IF done THEN
            LEAVE read_loop;
        END IF;
        CALL GetWatchHistoryBySubscriber(currid);
    END LOOP;

    CLOSE curr;
    -- DEALLOCATE curr; 
END //
DELIMITER ;

CALL WatchHistoryofall();