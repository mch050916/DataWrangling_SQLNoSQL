--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33413126
--Student Name: Cheuk Hin Chester Man 

/* Comments for your marker:




*/

--(a)

-- add a new column 

alter table competitor add comp_completed_events numeric(3);

comment on column competitor.comp_completed_events is
   'The number of completed events for each competitor.';

-- Populate the column 
update competitor c
   set
   comp_completed_events = (
      select count(*)
        from entry e
       where c.comp_no = e.comp_no
         and e.entry_finishtime is not null
   );

-- show changes 
DESC competitor;

-- Data changes 
select comp_no,
       comp_fname,
       comp_lname,
       comp_completed_events
  from competitor
 order by comp_no;

commit;
--(b)

-- drop the charity id column and create a new table for charity 
drop table entry_charity;

alter table entry drop constraint fk_entry_charity;

alter table entry drop column char_id;

create table entry_charity (
   event_id   numeric(6),
   entry_no   numeric(5),
   char_id    numeric(3),
   percentage numeric(3),
   constraint pk_entry_charity primary key ( event_id,
                                             entry_no,
                                             char_id ),
   constraint fk_entry_charity_entry
      foreign key ( event_id,
                    entry_no )
         references entry ( event_id,
                            entry_no ),
   constraint fk_entry_charity_charity foreign key ( char_id )
      references charity ( char_id ),
   constraint chk_percentage_range check ( percentage between 0 and 100 )
);

comment on column entry_charity.event_id is
   'Event identifier';
comment on column entry_charity.entry_no is
   'Entry number';
comment on column entry_charity.char_id is
   'Charity identifier';
comment on column entry_charity.percentage is
   'Percentage of funds raised for this charity (0 to 100)';

-- add Jackson Bull's charities 
insert into entry_charity (
   event_id,
   entry_no,
   char_id,
   percentage
) values ( 12,
           2,
           1,
           70 );

insert into entry_charity (
   event_id,
   entry_no,
   char_id,
   percentage
) values ( 12,
           2,
           2,
           30 );

-- show changes 
DESC ENTRY;
DESC ENTRY_CHARITY;

-- show data changes 
select event_id,
       entry_no,
       char_id,
       percentage
  from entry_charity
 where event_id = 12
   and entry_no = 2;

commit;