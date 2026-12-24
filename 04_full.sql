SELECT
    d.depo_id,
    d.name,
    d.parking_spots,
    d.repair_spots,
    d.adres,
    d.contact_phone,
    t.depo_id AS track_depo_id,
    t.track_number,
    t.purpose,
    t.track_length,
    t.is_free,
    t.is_electrified
FROM Depo d
FULL OUTER JOIN Tracks t
    ON d.depo_id = t.depo_id
ORDER BY d.depo_id, t.depo_id, t.track_number;
