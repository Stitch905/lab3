DELETE FROM Tracks
WHERE depo_id = 999;

ALTER TABLE Tracks
ADD CONSTRAINT tracks_depo_id_fkey
FOREIGN KEY (depo_id)
REFERENCES Depo(depo_id)
ON UPDATE CASCADE
ON DELETE CASCADE;

SELECT
    d.depo_id,
    d.name,
    t.depo_id AS track_depo_id,
    t.track_number,
    t.purpose,
    t.track_length,
    t.is_free,
    t.is_electrified
FROM Tracks t
LEFT JOIN Depo d
    ON t.depo_id = d.depo_id
WHERE d.depo_id IS NULL;
