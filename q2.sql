-- Write a procedure GetWatchHistoryBySubscriber(IN sub_id INT) that returns all shows watched by the subscriber along with watch time.

-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS GetWatchHistoryBySubscriber;

DELIMITER //
CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    -- selecting the required fields
    SELECT s.Title as Shows, w.WatchTime as watch_time
    FROM WatchHistory w
    JOIN Shows s ON w.ShowID = s.ShowID
    WHERE w.SubscriberID = sub_id;
END //
DELIMITER ;

CALL GetWatchHistoryBySubscriber(1);
