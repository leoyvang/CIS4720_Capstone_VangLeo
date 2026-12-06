/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */
-- breakdown of car meets by host along with total and average entry fees
SELECT
    h.host_name AS "Host",
    h.crew_name AS "Crew",
    ROUND(AVG(m.entry_fee), 2) AS "Average Entry Fee",
    COUNT(m.meet_id) AS "Total Meets",
    ROUND(SUM(m.entry_fee), 2) AS "Total Entry Fees"
FROM host h
JOIN car_meet m ON m.host_id = h.host_id
GROUP BY h.host_id, h.host_name, h.crew_name
ORDER BY SUM(m.entry_fee) DESC;
