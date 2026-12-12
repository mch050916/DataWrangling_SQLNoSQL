-- Reference data for Run Monash: carnivals, the event types on offer, the events
-- held at each carnival, and the charities competitors can raise money for.
-- Contact names and phone numbers are made up.

BEGIN
  FOR t IN (SELECT table_name FROM user_tables
            WHERE table_name IN ('EVENT', 'EVENTTYPE', 'CARNIVAL', 'CHARITY')) LOOP
    EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS PURGE';
  END LOOP;
END;
/

CREATE TABLE carnival (
  carn_date     DATE         CONSTRAINT carnival_pk PRIMARY KEY,
  carn_name     VARCHAR2(50) NOT NULL CONSTRAINT carnival_name_uq UNIQUE,
  carn_director VARCHAR2(50) NOT NULL,
  carn_location VARCHAR2(50) NOT NULL
);
COMMENT ON TABLE carnival IS 'A day of running events; at most one carnival per day';

CREATE TABLE eventtype (
  eventtype_code VARCHAR2(3)  CONSTRAINT eventtype_pk PRIMARY KEY,
  eventtype_desc VARCHAR2(50) NOT NULL CONSTRAINT eventtype_desc_uq UNIQUE
);

CREATE TABLE event (
  event_id        NUMBER(6)   CONSTRAINT event_pk PRIMARY KEY,
  carn_date       DATE        NOT NULL CONSTRAINT event_carnival_fk REFERENCES carnival,
  eventtype_code  VARCHAR2(3) NOT NULL CONSTRAINT event_eventtype_fk REFERENCES eventtype,
  event_starttime DATE        NOT NULL,
  CONSTRAINT event_once_per_carnival UNIQUE (carn_date, eventtype_code)
);
COMMENT ON COLUMN event.event_starttime IS 'Start time; only the time of day is meaningful';

CREATE TABLE charity (
  char_id      NUMBER(3)    CONSTRAINT charity_pk PRIMARY KEY,
  char_name    VARCHAR2(30) NOT NULL CONSTRAINT charity_name_uq UNIQUE,
  char_contact VARCHAR2(50) NOT NULL,
  char_phone   CHAR(10)     NOT NULL
);

INSERT INTO carnival VALUES (DATE '2024-09-22', 'RM Spring Series Clayton 2024',   'Priya Raman',  'Clayton campus oval, Clayton VIC 3800');
INSERT INTO carnival VALUES (DATE '2024-10-05', 'RM Spring Series Caulfield 2024', 'Tom Hadley',   'Caulfield campus, Caulfield East VIC 3145');
INSERT INTO carnival VALUES (DATE '2025-02-02', 'RM Summer Series Caulfield 2025', 'Grace Okafor', 'Caulfield campus, Caulfield East VIC 3145');
INSERT INTO carnival VALUES (DATE '2025-03-15', 'RM Autumn Series Clayton 2025',   'Priya Raman',  'Clayton campus oval, Clayton VIC 3800');
INSERT INTO carnival VALUES (DATE '2025-06-29', 'RM Winter Series Caulfield 2025', 'Grace Okafor', 'Caulfield campus, Caulfield East VIC 3145');

INSERT INTO eventtype VALUES ('3K',  '3 Km Community Run/Walk');
INSERT INTO eventtype VALUES ('5K',  '5 Km Run');
INSERT INTO eventtype VALUES ('10K', '10 Km Run');
INSERT INTO eventtype VALUES ('21K', '21.1 Km Half Marathon');
INSERT INTO eventtype VALUES ('42K', '42.2 Km Marathon');

-- (event_id, carnival, type, start time)
INSERT INTO event VALUES (1,  DATE '2024-09-22', '5K',  TO_DATE('09:30', 'HH24:MI'));
INSERT INTO event VALUES (2,  DATE '2024-09-22', '10K', TO_DATE('08:30', 'HH24:MI'));
INSERT INTO event VALUES (3,  DATE '2024-10-05', '5K',  TO_DATE('09:00', 'HH24:MI'));
INSERT INTO event VALUES (4,  DATE '2024-10-05', '10K', TO_DATE('08:30', 'HH24:MI'));
INSERT INTO event VALUES (5,  DATE '2024-10-05', '21K', TO_DATE('08:00', 'HH24:MI'));
INSERT INTO event VALUES (6,  DATE '2025-02-02', '3K',  TO_DATE('08:30', 'HH24:MI'));
INSERT INTO event VALUES (7,  DATE '2025-02-02', '5K',  TO_DATE('08:30', 'HH24:MI'));
INSERT INTO event VALUES (8,  DATE '2025-02-02', '10K', TO_DATE('08:00', 'HH24:MI'));
INSERT INTO event VALUES (9,  DATE '2025-02-02', '21K', TO_DATE('08:00', 'HH24:MI'));
INSERT INTO event VALUES (10, DATE '2025-03-15', '3K',  TO_DATE('08:00', 'HH24:MI'));
INSERT INTO event VALUES (11, DATE '2025-03-15', '42K', TO_DATE('07:45', 'HH24:MI'));
INSERT INTO event VALUES (12, DATE '2025-06-29', '5K',  TO_DATE('08:45', 'HH24:MI'));
INSERT INTO event VALUES (13, DATE '2025-06-29', '10K', TO_DATE('08:30', 'HH24:MI'));
INSERT INTO event VALUES (14, DATE '2025-06-29', '21K', TO_DATE('08:00', 'HH24:MI'));

INSERT INTO charity VALUES (1, 'RSPCA',                 'Hannah Lowe',   '0390000101');
INSERT INTO charity VALUES (2, 'Beyond Blue',           'Marcus Reid',   '0390000102');
INSERT INTO charity VALUES (3, 'Salvation Army',        'Leila Haddad',  '0390000103');
INSERT INTO charity VALUES (4, 'Amnesty International', 'Owen Fitzgerald', '0390000104');

COMMIT;
