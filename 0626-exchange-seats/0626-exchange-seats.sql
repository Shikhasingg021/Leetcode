# Write your MySQL query statement below
SELECT
    id,
    CASE
        WHEN id % 2 = 1 THEN
            COALESCE(
                (SELECT student
                 FROM Seat s2
                 WHERE s2.id = Seat.id + 1),
                student
            )
        ELSE
            (SELECT student
             FROM Seat s2
             WHERE s2.id = Seat.id - 1)
    END AS student
FROM Seat
ORDER BY id;