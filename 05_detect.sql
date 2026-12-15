SELECT t.*
FROM Tracks t
LEFT JOIN Depo d
    ON t.depo_id = d.depo_id
WHERE d.depo_id IS NULL;
