-- T6: one JSON document per team, ready to load into MongoDB (export_teams.sql writes it to data/teams.json).
-- A team's leader and members come from the team itself: TEAM.(event_id, entry_no) is the
-- leader's entry and ENTRY.team_id marks each member.

SELECT JSON_ARRAYAGG(
  JSON_OBJECT(
    '_id'       VALUE t.team_id,
    'carn_name' VALUE c.carn_name,
    'carn_date' VALUE TO_CHAR(c.carn_date, 'DD-Mon-YYYY'),
    'team_name' VALUE t.team_name,
    'team_leader' VALUE (
      SELECT JSON_OBJECT(
        'name'  VALUE cl.comp_fname || ' ' || cl.comp_lname,
        'phone' VALUE cl.comp_phone,
        'email' VALUE cl.comp_email)
      FROM entry el
      JOIN competitor cl ON cl.comp_no = el.comp_no
      WHERE el.event_id = t.event_id AND el.entry_no = t.entry_no
    ) FORMAT JSON,
    'team_no_of_members' VALUE (SELECT COUNT(*) FROM entry m WHERE m.team_id = t.team_id),
    'team_members' VALUE (
      SELECT JSON_ARRAYAGG(
        JSON_OBJECT(
          'competitor_name'  VALUE cm.comp_fname || ' ' || cm.comp_lname,
          'competitor_phone' VALUE cm.comp_phone,
          'event_type'       VALUE et.eventtype_desc,
          'entry_no'         VALUE en.entry_no,
          'starttime'   VALUE NVL(TO_CHAR(en.entry_starttime,   'HH24:MI:SS'), '-'),
          'finishtime'  VALUE NVL(TO_CHAR(en.entry_finishtime,  'HH24:MI:SS'), '-'),
          'elapsedtime' VALUE NVL(TO_CHAR(en.entry_elapsedtime, 'HH24:MI:SS'), '-'))
        ORDER BY en.event_id, en.entry_no
        RETURNING CLOB)
      FROM entry en
      JOIN event e      ON e.event_id = en.event_id
      JOIN eventtype et ON et.eventtype_code = e.eventtype_code
      JOIN competitor cm ON cm.comp_no = en.comp_no
      WHERE en.team_id = t.team_id
    ) FORMAT JSON
    RETURNING CLOB)
  ORDER BY t.team_id
  RETURNING CLOB) AS teams
FROM team t
JOIN carnival c ON c.carn_date = t.carn_date;
