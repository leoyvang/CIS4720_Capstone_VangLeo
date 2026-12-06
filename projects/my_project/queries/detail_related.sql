/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */

-- every registration for the selected meet and attendee
SELECT
    a.attendee_name AS "Attendee",
    r.vehicle_info AS "Vehicle",
    CASE WHEN r.paid = 1 THEN 'Paid' ELSE 'Unpaid' END AS "Payment Status",
    r.registration_date AS "Registered On"
FROM registration r
JOIN attendee a ON a.attendee_id = r.attendee_id
WHERE r.meet_id = :id
ORDER BY r.registration_date DESC;