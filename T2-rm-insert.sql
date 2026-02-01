/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-rm-insert.sql

--Student ID: 33413126
--Student Name: Cheuk Hin Chester Man

/* Comments for your marker:

I acknowledge the use of Grok https://grok.com/chat/b0951576-a64c-4b90-bdef-403c0381525a to generate the test data require for this task. 
I used Grok to create the data (4 iterations).
The output from this tool was modified by correcting the entry_starttime values to match EVENT.event_starttime.

*/

-- Task 2 Load the COMPETITOR, ENTRY and TEAM tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- COMPETITOR
-- =======================================

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 1,
           'James',
           'Wilson',
           'M',
           to_date('15/JAN/1995','DD/MON/YYYY'),
           'james.wilson@email.com',
           'Y',
           '0422100001' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 2,
           'Emma',
           'Thompson',
           'F',
           to_date('22/MAR/1998','DD/MON/YYYY'),
           'emma.thompson@email.com',
           'Y',
           '0422100002' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 3,
           'Liam',
           'Patel',
           'M',
           to_date('10/AUG/1993','DD/MON/YYYY'),
           'liam.patel@email.com',
           'Y',
           '0422100003' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 4,
           'Sophie',
           'Nguyen',
           'F',
           to_date('05/DEC/2000','DD/MON/YYYY'),
           'sophie.nguyen@email.com',
           'Y',
           '0422100004' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 5,
           'Noah',
           'Davis',
           'M',
           to_date('30/APR/1997','DD/MON/YYYY'),
           'noah.davis@email.com',
           'Y',
           '0422100005' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 6,
           'Olivia',
           'Brown',
           'F',
           to_date('12/FEB/1996','DD/MON/YYYY'),
           'olivia.brown@email.com',
           'N',
           '0422100006' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 7,
           'Ethan',
           'Kumar',
           'M',
           to_date('25/JUL/1994','DD/MON/YYYY'),
           'ethan.kumar@email.com',
           'N',
           '0422100007' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 8,
           'Isabella',
           'Clark',
           'F',
           to_date('18/SEP/1999','DD/MON/YYYY'),
           'isabella.clark@email.com',
           'N',
           '0422100008' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 9,
           'Mason',
           'Lee',
           'M',
           to_date('03/NOV/1992','DD/MON/YYYY'),
           'mason.lee@email.com',
           'N',
           '0422100009' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 10,
           'Ava',
           'Harris',
           'F',
           to_date('27/MAY/2001','DD/MON/YYYY'),
           'ava.harris@email.com',
           'N',
           '0422100010' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 11,
           'Lucas',
           'Santos',
           'M',
           to_date('09/JUN/1990','DD/MON/YYYY'),
           'lucas.santos@email.com',
           'Y',
           '0422100011' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 12,
           'Mia',
           'Walker',
           'F',
           to_date('14/OCT/1998','DD/MON/YYYY'),
           'mia.walker@email.com',
           'Y',
           '0422100012' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 13,
           'Alexander',
           'Gupta',
           'M',
           to_date('21/JAN/1995','DD/MON/YYYY'),
           'alexander.gupta@email.com',
           'N',
           '0422100013' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 14,
           'Charlotte',
           'Lopez',
           'F',
           to_date('06/APR/2002','DD/MON/YYYY'),
           'charlotte.lopez@email.com',
           'Y',
           '0422100014' );

insert into competitor (
   comp_no,
   comp_fname,
   comp_lname,
   comp_gender,
   comp_dob,
   comp_email,
   comp_unistatus,
   comp_phone
) values ( 15,
           'Elijah',
           'Taylor',
           'U',
           to_date('29/AUG/1997','DD/MON/YYYY'),
           'elijah.taylor@email.com',
           'Y',
           '0422100015' );

-- =======================================
-- ENTRY
-- =======================================

-- Event 1: 5K Run, Carnival 1 (22/SEP/2024), EVENT_STARTTIME 09:30:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 1,
           1,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('09:55:00','HH24:MI:SS'),
           to_date('00:25:00','HH24:MI:SS'),
           1,
           null,
           1 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 1,
           2,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('09:58:00','HH24:MI:SS'),
           to_date('00:28:00','HH24:MI:SS'),
           2,
           null,
           2 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 1,
           3,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           3,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 1,
           4,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('10:02:00','HH24:MI:SS'),
           to_date('00:32:00','HH24:MI:SS'),
           4,
           null,
           3 );

-- Event 2: 10K Run, Carnival 1 (22/SEP/2024), EVENT_STARTTIME 08:30:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 2,
           1,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:15:00','HH24:MI:SS'),
           to_date('00:45:00','HH24:MI:SS'),
           5,
           null,
           4 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 2,
           2,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:18:00','HH24:MI:SS'),
           to_date('00:48:00','HH24:MI:SS'),
           1,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 2,
           3,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:20:00','HH24:MI:SS'),
           to_date('00:50:00','HH24:MI:SS'),
           2,
           null,
           1 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 2,
           4,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:25:00','HH24:MI:SS'),
           to_date('00:55:00','HH24:MI:SS'),
           6,
           null,
           2 );

-- Event 3: 5K Run, Carnival 2 (05/OCT/2024), EVENT_STARTTIME 09:00:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 3,
           1,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:25:00','HH24:MI:SS'),
           to_date('00:25:00','HH24:MI:SS'),
           3,
           null,
           3 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 3,
           2,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:28:00','HH24:MI:SS'),
           to_date('00:28:00','HH24:MI:SS'),
           4,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 3,
           3,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           7,
           null,
           4 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 3,
           4,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:32:00','HH24:MI:SS'),
           to_date('00:32:00','HH24:MI:SS'),
           1,
           null,
           1 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 3,
           5,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:35:00','HH24:MI:SS'),
           to_date('00:35:00','HH24:MI:SS'),
           8,
           null,
           2 );

-- Event 4: 10K Run, Carnival 2 (05/OCT/2024), EVENT_STARTTIME 08:30:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 4,
           1,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:15:00','HH24:MI:SS'),
           to_date('00:45:00','HH24:MI:SS'),
           2,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 4,
           2,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:18:00','HH24:MI:SS'),
           to_date('00:48:00','HH24:MI:SS'),
           5,
           null,
           3 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 4,
           3,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:20:00','HH24:MI:SS'),
           to_date('00:50:00','HH24:MI:SS'),
           3,
           null,
           4 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 4,
           4,
           to_date('08:30:00','HH24:MI:SS'),
           null,
           null,
           9,
           null,
           null );

-- Event 5: 21K Run, Carnival 2 (05/OCT/2024), EVENT_STARTTIME 08:00:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 5,
           1,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('01:30:00','HH24:MI:SS'),
           1,
           null,
           1 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 5,
           2,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('09:40:00','HH24:MI:SS'),
           to_date('01:40:00','HH24:MI:SS'),
           2,
           null,
           2 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 5,
           3,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('09:45:00','HH24:MI:SS'),
           to_date('01:45:00','HH24:MI:SS'),
           4,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 5,
           4,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('09:50:00','HH24:MI:SS'),
           to_date('01:50:00','HH24:MI:SS'),
           10,
           null,
           3 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 5,
           5,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           5,
           null,
           4 );

-- Event 11: 42K Run, Carnival 4 (15/MAR/2025), EVENT_STARTTIME 07:45:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 11,
           1,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('11:15:00','HH24:MI:SS'),
           to_date('03:30:00','HH24:MI:SS'),
           3,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 11,
           2,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('11:25:00','HH24:MI:SS'),
           to_date('03:40:00','HH24:MI:SS'),
           1,
           null,
           1 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 11,
           3,
           to_date('07:45:00','HH24:MI:SS'),
           null,
           null,
           11,
           null,
           2 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 11,
           4,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('11:35:00','HH24:MI:SS'),
           to_date('03:50:00','HH24:MI:SS'),
           4,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 11,
           5,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('11:45:00','HH24:MI:SS'),
           to_date('04:00:00','HH24:MI:SS'),
           2,
           null,
           3 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 11,
           6,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('11:55:00','HH24:MI:SS'),
           to_date('04:10:00','HH24:MI:SS'),
           12,
           null,
           4 );

-- Event 7: 5K Run, Carnival 3 (02/FEB/2025), EVENT_STARTTIME 08:30:00
insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 7,
           1,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('08:55:00','HH24:MI:SS'),
           to_date('00:25:00','HH24:MI:SS'),
           1,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 7,
           2,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('08:58:00','HH24:MI:SS'),
           to_date('00:28:00','HH24:MI:SS'),
           2,
           null,
           1 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 7,
           3,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:00:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           3,
           null,
           2 );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 7,
           4,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:02:00','HH24:MI:SS'),
           to_date('00:32:00','HH24:MI:SS'),
           4,
           null,
           null );

insert into entry (
   event_id,
   entry_no,
   entry_starttime,
   entry_finishtime,
   entry_elapsedtime,
   comp_no,
   team_id,
   char_id
) values ( 7,
           5,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:05:00','HH24:MI:SS'),
           to_date('00:35:00','HH24:MI:SS'),
           5,
           null,
           3 );

-- =======================================
-- TEAM
-- =======================================

insert into team (
   team_id,
   carn_date,
   team_name
) values ( 1,
           to_date('22/SEP/2024','DD/MON/YYYY'),
           'Speedsters' );

insert into team (
   team_id,
   carn_date,
   team_name
) values ( 2,
           to_date('22/SEP/2024','DD/MON/YYYY'),
           'Trailblazers' );

insert into team (
   team_id,
   carn_date,
   team_name
) values ( 3,
           to_date('05/OCT/2024','DD/MON/YYYY'),
           'Speedsters' );

insert into team (
   team_id,
   carn_date,
   team_name
) values ( 4,
           to_date('05/OCT/2024','DD/MON/YYYY'),
           'Runnin Renegades' );

insert into team (
   team_id,
   carn_date,
   team_name
) values ( 5,
           to_date('02/FEB/2025','DD/MON/YYYY'),
           'FastTrackers' );

-- Assign members to Team 1 (Speedsters, 22/SEP/2024, 3 members)
UPDATE ENTRY
SET team_id = 1
WHERE event_id = 1
  AND entry_no IN (1, 2, 3);

-- Assign members to Team 2 (Trailblazers, 22/SEP/2024, 3 members)
UPDATE ENTRY
SET team_id = 2
WHERE event_id = 2
  AND entry_no IN (1, 2, 3);

-- Assign members to Team 3 (Speedsters, 05/OCT/2024, 2 members)
UPDATE ENTRY
SET team_id = 3
WHERE event_id = 3
  AND entry_no IN (1, 2);

-- Assign members to Team 4 (Runnin Renegades, 05/OCT/2024, 2 members)
UPDATE ENTRY
SET team_id = 4
WHERE event_id = 4
  AND entry_no IN (1, 2);

-- Assign member to Team 5 (FastTrackers, 02/FEB/2025, 1 member)
UPDATE ENTRY
SET team_id = 5
WHERE event_id = 7
  AND entry_no = 1;

COMMIT;