/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T5-rm-select.sql

--Student ID: 33413126 
--Student Name: Cheuk Hin Chester Man


/* Comments for your marker:




*/


/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

select t.team_name as team_name,
       to_char(
          t.carn_date,
          'DD-Mon-YYYY'
       ) as carnival_date,
       min(c.comp_fname
           || ' '
           || c.comp_lname) as teamleader,
       count(e.comp_no) as team_no_members
  from team t
  join event ev
on ev.carn_date = t.carn_date
  join entry e
on e.event_id = ev.event_id
   and e.team_id = t.team_id
  join competitor c
on e.comp_no = c.comp_no
 where t.team_name in (
   select team_name
     from (
      select team_name,
             count(*) as name_count
        from team
       where carn_date < to_date('02/JUN/2025 14:15:00',
            'DD/MON/YYYY HH24:MI:SS')
       group by team_name
   )
    where name_count = (
      select max(count(*))
        from team
       where carn_date < to_date('02/JUN/2025 14:15:00',
            'DD/MON/YYYY HH24:MI:SS')
       group by team_name
   )
)
   and t.carn_date < to_date('02/JUN/2025 14:15:00','DD/MON/YYYY HH24:MI:SS')
 group by t.team_name,
          t.carn_date
 order by team_name,
          carnival_date;
COMMIT;

/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

select case e.eventtype_code
   when '5K'  then
      '5 Km Run'
   when '10K' then
      '10 Km Run'
   when '21K' then
      '21.1 Km Half Marathon'
   when '42K' then
      '42.2 Km Marathon'
   when '3K'  then
      '3 Km Community Run/Walk'
   else
      e.eventtype_code
       end as "Event",
       ca.carn_name
       || ' held '
       || to_char(
          e.carn_date,
          'DY DD-Mon-YYYY'
       ) as "Carnival",
       to_char(
          en.entry_elapsedtime,
          'HH24:MI:SS'
       ) as "Current Record",
       (
          case
             when en.comp_no < 10   then
                '000' || to_char(en.comp_no)
             when en.comp_no < 100  then
                '00' || to_char(en.comp_no)
             when en.comp_no < 1000 then
                '0' || to_char(en.comp_no)
             else
                to_char(en.comp_no)
          end
          || ' '
          || c.comp_fname
          || ' '
          || c.comp_lname ) as "Competitor No and Name",
       ( to_number(to_char(
          e.carn_date,
          'YYYY'
       )) - to_number(to_char(
          c.comp_dob,
          'YYYY'
       )) -
         case
            when to_char(
                e.carn_date,
                'MMDD'
             ) < to_char(
                c.comp_dob,
                'MMDD'
             ) then
                1
            else
               0
         end
       ) as "Age at Carnival"
  from entry en
  join event e
on en.event_id = e.event_id
  join carnival ca
on e.carn_date = ca.carn_date
  join competitor c
on en.comp_no = c.comp_no
 where ( e.eventtype_code,
         en.entry_elapsedtime ) in (
   select e2.eventtype_code,
          min(en2.entry_elapsedtime)
     from entry en2
     join event e2
   on en2.event_id = e2.event_id
    where en2.entry_elapsedtime is not null
    group by e2.eventtype_code
)
   and en.entry_elapsedtime is not null
 order by "Event",
          en.comp_no;

COMMIT;

/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

-- Task 5(c): Report on entries and percentages per event by carnival

select ca.carn_name as "Carnival Name",
       to_char(
          ca.carn_date,
          'DD Mon YYYY'
       ) as "Carnival Date",
       case et.eventtype_code
          when '5K'  then
             '5 Km Run'
          when '10K' then
             '10 Km Run'
          when '21K' then
             '21.1 Km Half Marathon'
          when '42K' then
             '42.2 Km Marathon'
          when '3K'  then
             '3 Km Community Run/Walk'
          else
             et.eventtype_code
       end as "Event Description",
       case
          when (
             select count(*)
               from entry en
               join event e
             on en.event_id = e.event_id
              where e.carn_date = ca.carn_date
                and e.eventtype_code = et.eventtype_code
          ) = 0 then
             'Not offered'
          else
             to_char(
                (
                   select count(*)
                     from entry en
                     join event e
                   on en.event_id = e.event_id
                    where e.carn_date = ca.carn_date
                      and e.eventtype_code = et.eventtype_code
                ),
                '999'
             )
       end as "Number of Entries",
       case
          when (
             select count(*)
               from entry en
               join event e
             on en.event_id = e.event_id
              where e.carn_date = ca.carn_date
                and e.eventtype_code = et.eventtype_code
          ) = 0 then
             lpad(
                '',
                3,
                ' '
             )
          else
             to_char(
                round((
                   select count(*) * 100.0
                     from entry en
                     join event e
                   on en.event_id = e.event_id
                    where e.carn_date = ca.carn_date
                      and e.eventtype_code = et.eventtype_code
                ) /(
                   select count(*)
                     from entry en
                     join event e
                   on en.event_id = e.event_id
                    where e.carn_date = ca.carn_date
                )),
                '999'
             )
       end as "% of Carnival Entries"
  from carnival ca
 cross join (
   select '5K' as eventtype_code
     from dual
   union
   select '10K'
     from dual
   union
   select '21K'
     from dual
   union
   select '42K'
     from dual
   union
   select '3K'
     from dual
) et
 order by ca.carn_date,
          nvl(
             (
                select count(*)
                  from entry en
                  join event e
                on en.event_id = e.event_id
                 where e.carn_date = ca.carn_date
                   and e.eventtype_code = et.eventtype_code
             ),
             0
          ) desc,
          et.eventtype_code;

COMMIT;
