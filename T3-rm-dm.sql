-- T3: register two competitors and a team, change an entry, then withdraw them.
-- Rows are found by natural keys (email, carnival, event type), never by hard-coded ids,
-- so the script still works if the test data changes.

-- (a) sequences for new competitors and teams
BEGIN
  FOR s IN (SELECT sequence_name FROM user_sequences
            WHERE sequence_name IN ('COMPETITOR_SEQ', 'TEAM_SEQ')) LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || s.sequence_name;
  END LOOP;
END;
/
CREATE SEQUENCE competitor_seq START WITH 100 INCREMENT BY 5;
CREATE SEQUENCE team_seq START WITH 100 INCREMENT BY 5;

-- (b) Keith Rose and Jackson Bull enter the 10K at the 29 June 2025 carnival as team Super Runners
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone)
VALUES (competitor_seq.NEXTVAL, 'Keith', 'Rose', 'M', DATE '1999-09-16', 'keith.rose@email.com', 'Y', '0422141112');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone)
VALUES (competitor_seq.NEXTVAL, 'Jackson', 'Bull', 'M', DATE '1999-01-20', 'jackson.bull@email.com', 'Y', '0422412524');

INSERT INTO entry (event_id, entry_no, entry_starttime, comp_no, char_id)
SELECT e.event_id,
       (SELECT NVL(MAX(entry_no), 0) + 1 FROM entry WHERE event_id = e.event_id),
       e.event_starttime,
       (SELECT comp_no FROM competitor WHERE comp_email = 'keith.rose@email.com'),
       (SELECT char_id FROM charity WHERE char_name = 'Salvation Army')
FROM event e
WHERE e.carn_date = DATE '2025-06-29' AND e.eventtype_code = '10K';

INSERT INTO entry (event_id, entry_no, entry_starttime, comp_no, char_id)
SELECT e.event_id,
       (SELECT NVL(MAX(entry_no), 0) + 1 FROM entry WHERE event_id = e.event_id),
       e.event_starttime,
       (SELECT comp_no FROM competitor WHERE comp_email = 'jackson.bull@email.com'),
       (SELECT char_id FROM charity WHERE char_name = 'RSPCA')
FROM event e
WHERE e.carn_date = DATE '2025-06-29' AND e.eventtype_code = '10K';

-- Keith registered first, so he leads the team.
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
SELECT team_seq.NEXTVAL, 'Super Runners', DATE '2025-06-29', en.event_id, en.entry_no
FROM entry en JOIN competitor c ON c.comp_no = en.comp_no
JOIN event e ON e.event_id = en.event_id
WHERE c.comp_email = 'keith.rose@email.com' AND e.carn_date = DATE '2025-06-29';

UPDATE entry
SET team_id = (SELECT team_id FROM team WHERE team_name = 'Super Runners' AND carn_date = DATE '2025-06-29')
WHERE comp_no IN (SELECT comp_no FROM competitor
                  WHERE comp_email IN ('keith.rose@email.com', 'jackson.bull@email.com'))
  AND event_id IN (SELECT event_id FROM event WHERE carn_date = DATE '2025-06-29');
COMMIT;

-- (c) Jackson moves from the 10K to the 5K and switches charity. entry_no is only unique
-- within an event, so he gets the next free number in the 5K.
UPDATE entry
SET (event_id, entry_no, entry_starttime) = (
      SELECT e5.event_id,
             (SELECT NVL(MAX(entry_no), 0) + 1 FROM entry WHERE event_id = e5.event_id),
             e5.event_starttime
      FROM event e5
      WHERE e5.carn_date = DATE '2025-06-29' AND e5.eventtype_code = '5K'),
    char_id = (SELECT char_id FROM charity WHERE char_name = 'Beyond Blue')
WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_email = 'jackson.bull@email.com')
  AND event_id = (SELECT event_id FROM event WHERE carn_date = DATE '2025-06-29' AND eventtype_code = '10K');
COMMIT;

-- (d) Keith withdraws, so the team is disbanded: Jackson stays entered but leaves the team.
UPDATE entry SET team_id = NULL
WHERE team_id = (SELECT team_id FROM team WHERE team_name = 'Super Runners' AND carn_date = DATE '2025-06-29');

DELETE FROM team WHERE team_name = 'Super Runners' AND carn_date = DATE '2025-06-29';

DELETE FROM entry
WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_email = 'keith.rose@email.com')
  AND event_id IN (SELECT event_id FROM event WHERE carn_date = DATE '2025-06-29');
COMMIT;
