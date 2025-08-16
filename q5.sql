USE ssdlab2;

DELIMITER $$

CREATE PROCEDURE PrintAllSubscribersWatchHistory()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE sub_id INT;
    DECLARE sub_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT SubscriberID, SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    loop_all: LOOP
        FETCH cur INTO sub_id, sub_name;
        IF done THEN
            LEAVE loop_all;
        END IF;

        SELECT CONCAT('Watch history for: ', sub_name) AS Subscriber;

        CALL GetWatchHistoryBySubscriber(sub_id);
    END LOOP;
    CLOSE cur;
END$$

DELIMITER ;

CALL PrintAllSubscribersWatchHistory()