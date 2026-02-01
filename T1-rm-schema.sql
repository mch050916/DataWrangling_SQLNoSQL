/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T1-rm-schema.sql

--Student ID: 33413126
--Student Name: Cheuk Hin Chester Man

/* Comments for your marker:




*/

/* drop table statements - do not remove*/

DROP TABLE competitor CASCADE CONSTRAINTS PURGE;

DROP TABLE entry CASCADE CONSTRAINTS PURGE;

DROP TABLE team CASCADE CONSTRAINTS PURGE;

/* end of drop table statements*/

-- Task 1 Add Create table statements for the Missing TABLES below.
-- Ensure all column comments, and constraints (other than FK's)are included.
-- FK constraints are to be added at the end of this script

-- COMPETITOR

create table competitor (
   comp_no        numeric(5),
   comp_fname     varchar(30),
   comp_lname     varchar(30),
   comp_gender    char(1),
   comp_dob       date,
   comp_email     varchar(50),
   comp_unistatus char(1),
   comp_phone     char(10),
   constraint pk_competitor primary key ( comp_no ),
   constraint uk_comp_email unique ( comp_email ),
   constraint uk_comp_phone unique ( comp_phone ),
   constraint chk_comp_gender
      check ( comp_gender in ( 'M',
                               'F',
                               'U' ) ),
   constraint chk_comp_unistatus check ( comp_unistatus in ( 'Y',
                                                             'N' ) )
);

comment on column competitor.comp_no is
   'Unique identifier for a competitor';
comment on column competitor.comp_fname is
   'Competitor first name';
comment on column competitor.comp_lname is
   'Competitor last name';
comment on column competitor.comp_gender is
   'Competitor gender (M for male, F for female, or U for
Undisclosed)';
comment on column competitor.comp_dob is
   'Competitor date of birth';
comment on column competitor.comp_email is
   'Competitor email - unique for each competitor';
comment on column competitor.comp_unistatus is
   'Competitor is a university student or staff (Y for Yes or N
for No)';
comment on column competitor.comp_phone is
   'Competitor phone number - unique for each competitor';


--ENTRY

create table entry (
   event_id          numeric(6),
   entry_no          numeric(5),
   entry_starttime   date,
   entry_finishtime  date,
   entry_elapsedtime date,
   comp_no           numeric(5) not null,
   team_id           numeric(3),
   char_id           numeric(3),
   constraint pk_entry primary key ( event_id,
                                     entry_no )
);

comment on column entry.event_id is
   'Event identifier';
comment on column entry.entry_no is
   'Entry number (unique only within an event)';
comment on column entry.entry_starttime is
   'The entrants start time (time only), stored using the format
of hh24:mi:ss';
comment on column entry.entry_finishtime is
   'The entrants finish time (time only), stored using the format
of hh24:mi:ss';
comment on column entry.entry_elapsedtime is
   'The time the entrant took to complete the event, stored
using the format of hh24:mi:ss';
comment on column entry.comp_no is
   'Competitor identifier';
comment on column entry.team_id is
   'Team identifier';
comment on column entry.char_id is
   'Charity identifier';

--TEAM

create table team (
   team_id   numeric(3),
   team_name varchar(30),
   carn_date date,
   event_id  numeric(6),
   entry_no  numeric(5),
   CONSTRAINT pk_team PRIMARY KEY (team_id),
   CONSTRAINT uk_team_name_carn UNIQUE (team_name, carn_date)
);

comment on column team.team_id is
   'Team identifier';
comment on column team.team_name is
   'Team name';
comment on column team.carn_date is
   'Date of carnival';
comment on column team.event_id is
   'Event identifier';
comment on column team.entry_no is
   'Entry number (unique only within an event)';

-- Add all missing FK Constraints below here

alter table entry
   add constraint fk_entry_event foreign key ( event_id )
      references event ( event_id );

alter table entry
   add constraint fk_entry_competitor foreign key ( comp_no )
      references competitor ( comp_no );

alter table entry
   add constraint fk_entry_charity foreign key ( char_id )
      references charity ( char_id );

alter table entry
   add constraint fk_entry_team foreign key ( team_id )
      references team ( team_id );

alter table team
   add constraint fk_team_carnival foreign key ( carn_date )
      references carnival ( carn_date );

alter table team
   add constraint fk_team_entry
      foreign key ( event_id,
                    entry_no )
         references entry ( event_id,
                            entry_no );