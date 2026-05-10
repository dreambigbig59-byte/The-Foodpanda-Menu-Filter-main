-- 1. Pehle Table banao
CREATE TABLE Menu (
    ItemID INTEGER PRIMARY KEY,
    ItemName TEXT,
    Category TEXT,
    Price INTEGER,
    IsAvailable BOOLEAN
);

-- 2. Kuch data dalo (Sample data)
INSERT INTO Menu (ItemName, Category, Price, IsAvailable) VALUES 
('Zinger Burger', 'Burgers', 550, 1),
('Beef Mighty', 'Burgers', 950, 1), -- Ye mehnga hai (Filter hona chahiye)
('Cheese Burger', 'Burgers', 450, 1),
('Fish Burger', 'Burgers', 700, 0),    -- Ye available nahi hai (Filter hona chahiye)
('Chicken Pizza', 'Pizza', 1200, 1);   -- Ye Burger nahi hai (Filter hona chahiye)

-- 3. Ab apni asli query chalao
SELECT ItemName, Price
FROM Menu
WHERE Category = 'Burgers'
  AND Price < 800
  AND IsAvailable = 1
ORDER BY Price ASC;