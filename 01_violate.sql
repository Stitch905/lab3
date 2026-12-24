ALTER TABLE Tracks DROP CONSTRAINT tracks_depo_id_fkey;

INSERT INTO Tracks (depo_id, track_number, purpose, track_length, is_free, is_electrified)
VALUES (999, 1, 'Passenger', 100.00, TRUE, TRUE);

SELECT *
FROM Tracks
WHERE depo_id = 999;
