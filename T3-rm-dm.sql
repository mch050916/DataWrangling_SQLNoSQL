--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-rm-dm.sql

--Student ID: 33413126
--Student Name: Cheuk Hin Chester Man

/* Comments for your marker:




*/

--(a)

drop sequence competitor_seq;
drop sequence team_seq;

-- Create sequence for COMPETITOR table
create sequence competitor_seq start with 100 increment by 5;

-- Create sequence for TEAM table
create sequence team_seq start with 100 increment by 5;

--(b)

-- Keith Rose 
INSERT INTO COMPETITOR (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone)
VALUES (competitor_seq.NEXTVAL, 'Keith', 'Rose', 'M', TO_DATE('16/Sep/1999', 'DD/MON/YYYY'), 'keith.rose@email.com', 'Y', '0422141112');

-- Jackson Bull
INSERT INTO COMPETITOR (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone)
VALUES (competitor_seq.NEXTVAL, 'Jackson', 'Bull', 'M', TO_DATE('20/Jan/1999', 'DD/MON/YYYY'), 'jackson.bull@email.com', 'Y', '0422412524');

-- Entry for Keith 
INSERT INTO ENTRY (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (13, 1, TO_DATE('08:30:00', 'HH24:MI:SS'), 
        NULL, 
        NULL, 
        100, NULL, 3);

-- Entry for Jackson 
INSERT INTO ENTRY (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (13, 2, TO_DATE('08:30:00', 'HH24:MI:SS'), 
        NULL, 
        NULL, 
        105, NULL, 1);

-- Inserts Super Runners 
INSERT INTO TEAM (team_id, carn_date, team_name)
VALUES (team_seq.NEXTVAL, TO_DATE('29/JUN/2025', 'DD/MON/YYYY'), 'Super Runners');

-- Update entries to assign to Super Runners team
UPDATE ENTRY
SET team_id = 100
WHERE event_id = 13
  AND entry_no IN (1, 2);

COMMIT;

--(c)

-- change 10k to 5k and charity change
UPDATE ENTRY
SET event_id = 12,
    entry_starttime = TO_DATE('08:45:00', 'HH24:MI:SS'),
    char_id = 2
WHERE comp_no = 105
  AND event_id = 13
  AND entry_no = 2;

COMMIT;

--(d)

-- Delete Keith Rose's entry since there is no next 2025 carnival
DELETE FROM ENTRY
WHERE comp_no = 100
  AND event_id = 13
  AND entry_no = 1;

-- Remove Jackson from Super Runners 
UPDATE ENTRY
SET team_id = NULL
WHERE comp_no = 105
  AND event_id = 12
  AND entry_no = 2;

-- Delete Super Runners 
DELETE FROM TEAM
WHERE team_id = 100
  AND carn_date = TO_DATE('29/JUN/2025', 'DD/MON/YYYY');

COMMIT;