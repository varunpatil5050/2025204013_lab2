USE ssdlab2;

DROP PROCEDURE IF EXISTS AddSubscriberIfNotExists;

DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE cnt INT;
    DECLARE newID INT;

    -- Check if subscriber already exists
    SELECT COUNT(*) INTO cnt 
    FROM Subscribers 
    WHERE SubscriberName = subName;

    IF cnt = 0 THEN
        -- Find next ID separately
        SELECT IFNULL(MAX(SubscriberID),0)+1 INTO newID FROM Subscribers;

        -- Insert new subscriber
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (newID, subName, CURDATE());
    END IF;
END$$

DELIMITER ;
CALL AddSubscriberIfNotExists('Varun');

CALL AddSubscriberIfNotExists('Emily Clark');

SELECT * FROM Subscribers;

