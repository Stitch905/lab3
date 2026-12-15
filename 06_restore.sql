DELETE FROM Tracks
WHERE depo_id = 999;

ALTER TABLE Tracks
ADD CONSTRAINT tracks_depo_id_fkey
FOREIGN KEY (depo_id)
REFERENCES Depo(depo_id)
ON UPDATE CASCADE
ON DELETE CASCADE;

SELECT t.*
FROM Tracks t
LEFT JOIN Depo d
    ON t.depo_id = d.depo_id
WHERE d.depo_id IS NULL;
