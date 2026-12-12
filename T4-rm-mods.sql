-- T4: structure changes: a completed-events counter, and ENTRY_CHARITY so one entry can support several charities.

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
-- Move charities out of ENTRY into ENTRY_CHARITY so one entry can support several.
-- The existing charity of every entry is copied across (at 100%) before the column is dropped.
begin
   execute immediate 'drop table entry_charity purge';
exception when others then
   if sqlcode != -942 then raise; end if;
end;
/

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

insert into entry_charity (event_id, entry_no, char_id, percentage)
select event_id, entry_no, char_id, 100
  from entry
 where char_id is not null;

alter table entry drop constraint fk_entry_charity;
alter table entry drop column char_id;

-- Jackson Bull now splits his fundraising 70/30 between RSPCA and Beyond Blue.
delete from entry_charity
 where (event_id, entry_no) in (
   select en.event_id, en.entry_no
     from entry en join competitor c on c.comp_no = en.comp_no
     join event e on e.event_id = en.event_id
    where c.comp_email = 'jackson.bull@email.com' and e.carn_date = date '2025-06-29');

insert into entry_charity (event_id, entry_no, char_id, percentage)
select en.event_id, en.entry_no, ch.char_id, split.pct
  from entry en
  join competitor c on c.comp_no = en.comp_no
  join event e on e.event_id = en.event_id
 cross join (select 'RSPCA' as char_name, 70 as pct from dual
             union all select 'Beyond Blue', 30 from dual) split
  join charity ch on ch.char_name = split.char_name
 where c.comp_email = 'jackson.bull@email.com'
   and e.carn_date = date '2025-06-29';

-- show changes 
DESC ENTRY;
DESC ENTRY_CHARITY;

-- show data changes 
select count(*) as charity_links from entry_charity;

select c.comp_fname || ' ' || c.comp_lname as competitor, ch.char_name, ec.percentage
  from entry_charity ec
  join entry en on en.event_id = ec.event_id and en.entry_no = ec.entry_no
  join competitor c on c.comp_no = en.comp_no
  join charity ch on ch.char_id = ec.char_id
 where c.comp_email = 'jackson.bull@email.com'
 order by ec.percentage desc;

commit;