/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */
-- Host who organizes car meets
INSERT INTO host (host_id, host_name, host_phone, crew_name) VALUES
(1, 'Leo Vang', '209-555-0141', 'Loyal Boys'),
(2, 'Dom Toretto', '559-555-0182', 'Crispy Agents'),
(3, 'Brian O''Connor', '408-555-0193', 'Ultra Car Care'),
(4, 'Letty Toretto', '916-555-0124', 'The King'),
(5, 'Mia O''Connor', '510-555-0155', 'Static Brothas'),
(6, 'Roman Pearce', '209-555-0166', 'Chrome Spinners'),
(7, 'Tej Parker', '559-555-0177', 'Merced Mafia'),
(8, 'Han Solo', '408-555-0188', 'Tokyo Drift Crew'),
(9, 'Gisele Harabo', '916-555-0119', 'Midnight Click'),
(10,'Luke Hobbs', '510-555-0130', 'Fast and Furious');
-- attendee who registers for meets
INSERT INTO attendee (attendee_id, attendee_name, attendee_email, date_joined) VALUES
(1, 'Takumi Fujiwara', 'takumi.fujiwara@outlook.com', '2026-01-10'),
(2, 'Mika Uehara', 'mika.uehara@outlook.com', '2026-01-14'),
(3, 'Shingo Shoji', 'shingo.shoji@outlook.com', '2026-02-02'),
(4, 'Ryosuke Takahashi', 'ryosuke.takahashi@outlook.com', '2026-02-18'),
(5, 'Bunta Fujiwara', 'bunta.fujiwara@outlook.com', '2026-03-01'),
(6, 'Mako Sato', 'mako.sato@outlook.com', '2026-03-12'),
(7, 'Natsuki Mogi', 'natsuki.mogi@outlook.com', '2026-03-25'),
(8, 'Keisuke Takahashi', 'keisuke.takahashi@outlook.com', '2026-04-04'),
(9, 'Sean Boswell', 'sean.boswell@outlook.com', '2026-04-19'),
(10, 'Grace Chen', 'grace.chen@outlook.com', '2026-05-03');
-- car meet event, linked to its host
INSERT INTO car_meet (meet_id, location, meet_date, entry_fee, host_id) VALUES
(1, 'Merced Fairgrounds Lot B', '2026-05-15', 15.0, 1),
(2, 'Turlock Downtown Garage', '2026-05-22', 10.0, 6),
(3, 'Modesto Riverbank Plaza', '2026-06-05', 20.0, 1),
(4, 'Fresno North Overlook', '2026-06-12', 15.0, 7),
(5, 'San Jose Convention Lot', '2026-06-19', 25.0, 3),
(6, 'Sacramento River', '2026-07-03', 15.0, 4),
(7, 'Oakland Harbor Lot', '2026-07-17', 20.0, 10),
(8, 'Monterey Beach Lot', '2026-07-24', 25.0, 2),
(9, 'Fremont  Park', '2026-08-07', 15.0, 8),
(10, 'Elk Grove  Center', '2026-08-21', 10.0, 9);
-- registration linking an attendee and their vehicle to a car meet
INSERT INTO registration (registration_id, meet_id, attendee_id, vehicle_info, paid, registration_date) VALUES
(1, 1, 1, '2002 Lexus IS300 Solar Yellow', 1, '2026-05-01'),
(2, 1, 2, '2008 Lexus IS250', 1, '2026-05-02'),
(3, 2, 3, '2000 Acura Integra Type R', 1, '2026-05-10'),
(4, 2, 4, '1995 Mazda RX-7', 0, '2026-05-12'),
(5, 3, 5, '1999 Nissan Skyline GT-R', 1, '2026-05-25'),
(6, 4, 6, '1998 Toyota Supra', 1, '2026-06-01'),
(7, 5, 7, '1999 Honda Civic Type R', 1, '2026-06-08'),
(8, 6, 8, '1997 Mitsubishi Lancer Evolution IV', 0, '2026-06-20'),
(9, 7, 9, '2004 Subaru Impreza WRX STI', 1, '2026-07-05'),
(10, 8, 10,'2003 Honda S2000', 1, '2026-07-10');

