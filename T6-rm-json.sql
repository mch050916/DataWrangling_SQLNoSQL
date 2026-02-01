/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-rm-json.sql

--Student ID: 33413126
--Student Name: Cheuk Hin Chester Man


/* Comments for your marker:




*/


-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT JSON_ARRAYAGG(
  JSON_OBJECT(
    '_id' VALUE t.team_id,
    'carn_name' VALUE c.carn_name,
    'carn_date' VALUE TO_CHAR(c.carn_date, 'DD-Mon-YYYY'),
    'team_name' VALUE t.team_name,
    'team_leader' VALUE (
      SELECT JSON_OBJECT(
        'name' VALUE TRIM(cl.comp_fname || ' ' || cl.comp_lname),
        'phone' VALUE cl.comp_phone,
        'email' VALUE cl.comp_email
      )
      FROM ENTRY el
      JOIN EVENT evl ON el.event_id = evl.event_id
      JOIN COMPETITOR cl ON el.comp_no = cl.comp_no
      WHERE evl.carn_date = t.carn_date
      ORDER BY el.comp_no
      FETCH FIRST 1 ROW ONLY
    ),
    'team_no_of_members' VALUE (
      SELECT COUNT(DISTINCT em.comp_no)
      FROM ENTRY em
      JOIN EVENT evm ON em.event_id = evm.event_id
      WHERE evm.carn_date = t.carn_date
    ),
    'team_members' VALUE (
      SELECT JSON_ARRAYAGG(
        JSON_OBJECT(
          'competitor_name' VALUE TRIM(cm.comp_fname || ' ' || cm.comp_lname),
          'competitor_phone' VALUE cm.comp_phone,
          'event_type' VALUE (
            CASE e.eventtype_code
              WHEN '5K' THEN '5 Km Run'
              WHEN '10K' THEN '10 Km Run'
              WHEN '21K' THEN '21.1 Km Half Marathon'
              WHEN '42K' THEN '42.2 Km Marathon'
              WHEN '3K' THEN '3 Km Community Run/Walk'
              ELSE e.eventtype_code
            END
          ),
          'entry_no' VALUE en.entry_no,
          'starttime' VALUE NVL(TO_CHAR(en.entry_starttime, 'HH24:MI:SS'), '-'),
          'finishtime' VALUE NVL(TO_CHAR(en.entry_finishtime, 'HH24:MI:SS'), '-'),
          'elapsedtime' VALUE NVL(TO_CHAR(en.entry_elapsedtime, 'HH24:MI:SS'), '-')
        )
      )
      FROM ENTRY en
      JOIN EVENT e ON en.event_id = e.event_id
      JOIN COMPETITOR cm ON en.comp_no = cm.comp_no
      WHERE e.carn_date = t.carn_date
    )
  )
) AS json_output
FROM TEAM t
JOIN CARNIVAL c ON t.carn_date = c.carn_date
GROUP BY t.team_id, t.team_name, c.carn_name, c.carn_date;

COMMIT;

