-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH CTE AS(
  SELECT user_name, DATE(sent_at) AS msg, COUNT(*) AS messages, 
        RANK() OVER(PARTITION BY DATE(sent_at) ORDER BY COUNT(*) DESC) AS RNK
  FROM npn_users AS U
  JOIN npn_messages AS M ON U.user_id = M.sender_id
  GROUP BY 1, 2
)

SELECT * FROM CTE WHERE RNK = 1
