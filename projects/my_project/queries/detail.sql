/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- detail for one car meet, with its host and crew, and the number of registrations
SELECT
    m.meet_id AS id,
    m.location AS "Location",
    m.meet_date AS "Date",
    m.entry_fee AS "Entry Fee",
    h.host_name AS "Host",
    h.host_phone AS "Host Phone",
    h.crew_name AS "Crew",
    (SELECT COUNT(*) FROM registration r WHERE r.meet_id = m.meet_id) AS "Registrations"
FROM car_meet m
JOIN host h ON h.host_id = m.host_id
WHERE m.meet_id = :id;
