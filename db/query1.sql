USE bus_booking;

-- 1. Create Reviews Table (Only if it doesn't exist)
CREATE TABLE IF NOT EXISTS reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    bus_id INT,
    rating INT,
    comment TEXT,
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (bus_id) REFERENCES bus(bus_id)
);

-- 2. Create Admin Table (Only if it doesn't exist)
CREATE TABLE IF NOT EXISTS admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(50)
);

-- 3. Insert Default Admin (Run this only once)
-- This allows you to login to the Admin Panel with User: admin, Pass: 123
INSERT IGNORE INTO admin(admin_id, username, password) VALUES (1, 'admin', '123');

-- 4. Update your existing buses to have a type (so they don't show NULL)
UPDATE bus SET bus_type = 'AC Sleeper' WHERE price >= 1000;
UPDATE bus SET bus_type = 'Non-AC Seater' WHERE price < 1000;

-- 5. Final Check
SELECT * FROM bus;
SELECT * FROM admin;



USE bus_booking;

-- 1. Disable Safe Update Mode
SET SQL_SAFE_UPDATES = 0;

-- 2. Now run your updates (They will work now)
UPDATE bus SET bus_type = 'AC Sleeper' WHERE price >= 1000;
UPDATE bus SET bus_type = 'Non-AC Seater' WHERE price < 1000;

-- 3. Re-enable Safe Update Mode (Good practice)
SET SQL_SAFE_UPDATES = 1;

-- 4. Check if it worked
SELECT * FROM bus;
USE bus_booking;
SELECT * FROM admin;