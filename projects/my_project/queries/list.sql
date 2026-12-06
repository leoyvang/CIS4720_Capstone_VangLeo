/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- every car meet, with its host and crew, in reverse date order
SELECT
    m.meet_id AS id,
    m.location AS "Location",
    h.host_name AS "Host",
    h.crew_name AS "Crew",
    m.meet_date AS "Date",
    m.entry_fee AS "Entry Fee"
FROM car_meet m
JOIN host h ON h.host_id = m.host_id
ORDER BY m.meet_date DESC;