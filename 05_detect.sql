SELECT
    d.depo_id AS depo_id_from_depo,
    d.name,
    d.parking_spots,
    d.repair_spots,
    d.adres,
    d.contact_phone,
    t.depo_id AS depo_id_from_tracks,
    t.track_number,
    t.purpose,
    t.track_length,
    t.is_free,
    t.is_electrified
FROM Depo d
RIGHT JOIN Tracks t
    ON d.depo_id = t.depo_id
WHERE d.depo_id IS NULL;
