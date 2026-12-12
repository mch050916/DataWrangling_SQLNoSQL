-- T5: reports. "Today" for the assignment brief was 2 June 2025, 14:15.

/* (a) The most common team name(s) so far, with each team's leader and size */
with past_teams as (
   select *
     from team
    where carn_date < timestamp '2025-06-02 14:15:00'
),
name_counts as (
   select team_name, count(*) as times_used,
          max(count(*)) over () as most_used
     from past_teams
    group by team_name
)
select t.team_name,
       to_char(t.carn_date, 'DD-Mon-YYYY') as carnival_date,
       lc.comp_fname || ' ' || lc.comp_lname as team_leader,
       (select count(*) from entry m where m.team_id = t.team_id) as team_no_members
  from past_teams t
  join name_counts nc on nc.team_name = t.team_name and nc.times_used = nc.most_used
  left join entry le on le.event_id = t.event_id and le.entry_no = t.entry_no
  left join competitor lc on lc.comp_no = le.comp_no
 order by t.team_name, t.carn_date;

/* (b) The current record holder for each event type, and their age on the day */
with finishes as (
   select en.*, e.carn_date, e.eventtype_code,
          rank() over (partition by e.eventtype_code order by en.entry_elapsedtime) as place
     from entry en
     join event e on e.event_id = en.event_id
    where en.entry_elapsedtime is not null
)
select et.eventtype_desc as "Event",
       ca.carn_name || ' held ' || to_char(f.carn_date, 'DY DD-Mon-YYYY') as "Carnival",
       to_char(f.entry_elapsedtime, 'HH24:MI:SS') as "Current Record",
       lpad(c.comp_no, 4, '0') || ' ' || c.comp_fname || ' ' || c.comp_lname as "Competitor No and Name",
       trunc(months_between(f.carn_date, c.comp_dob) / 12) as "Age at Carnival"
  from finishes f
  join eventtype et on et.eventtype_code = f.eventtype_code
  join carnival ca on ca.carn_date = f.carn_date
  join competitor c on c.comp_no = f.comp_no
 where f.place = 1
 order by "Event", c.comp_no;

/* (c) Entries per event type at each carnival, and each event's share of the carnival */
with counts as (
   select ca.carn_date, ca.carn_name, et.eventtype_code, et.eventtype_desc,
          count(e.event_id) as offered,
          count(en.entry_no) as entries
     from carnival ca
    cross join eventtype et
     left join event e on e.carn_date = ca.carn_date and e.eventtype_code = et.eventtype_code
     left join entry en on en.event_id = e.event_id
    group by ca.carn_date, ca.carn_name, et.eventtype_code, et.eventtype_desc
)
select carn_name as "Carnival Name",
       to_char(carn_date, 'DD Mon YYYY') as "Carnival Date",
       eventtype_desc as "Event Description",
       case when offered = 0 then 'Not offered' else to_char(entries) end as "Number of Entries",
       case when offered > 0
            then to_char(round(100 * entries / nullif(sum(entries) over (partition by carn_date), 0)))
       end as "% of Carnival Entries"
  from counts
 order by carn_date, entries desc, eventtype_code;
