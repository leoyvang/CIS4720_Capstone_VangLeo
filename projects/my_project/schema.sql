/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

-- each host who organizes car meets
CREATE TABLE host (
    host_id INTEGER PRIMARY KEY,
    host_name TEXT NOT NULL,
    host_phone TEXT,
    crew_name TEXT
);
-- each attendee who registers for meets
CREATE TABLE attendee (
    attendee_id INTEGER PRIMARY KEY,
    attendee_name TEXT NOT NULL,
    attendee_email TEXT,
    date_joined TEXT
);

-- each car meet event, linked to its host
CREATE TABLE car_meet (
    meet_id INTEGER PRIMARY KEY,
    location TEXT NOT NULL,
    meet_date TEXT NOT NULL,
    entry_fee REAL,
    host_id INTEGER NOT NULL,
    FOREIGN KEY (host_id) REFERENCES host(host_id)
);

-- each registration linking an attendee and their vehicle to a car meet
CREATE TABLE registration (
    registration_id INTEGER PRIMARY KEY,
    meet_id INTEGER NOT NULL,
    attendee_id INTEGER NOT NULL,
    vehicle_info TEXT,
    paid INTEGER,
    registration_date TEXT,
    FOREIGN KEY (meet_id) REFERENCES car_meet(meet_id),
    FOREIGN KEY (attendee_id) REFERENCES attendee(attendee_id)
);

-- each car meet, with its host and crew, and the number of registrations
CREATE VIEW meet_overview AS
SELECT
    m.meet_id,
    m.location,
    m.meet_date,
    m.entry_fee,
    h.host_id,
    h.host_name,
    h.host_phone,
    h.crew_name,
    (SELECT COUNT(*) FROM registration r WHERE r.meet_id = m.meet_id) AS registration_count
FROM car_meet m
JOIN host h ON h.host_id = m.host_id;

-- refuse to insert a car meet with a negative entry fee
CREATE TRIGGER check_entry_fee_non_negative
BEFORE INSERT ON car_meet
FOR EACH ROW
WHEN NEW.entry_fee < 0
BEGIN
    SELECT RAISE(ABORT, 'Entry fee cannot be negative');
END;