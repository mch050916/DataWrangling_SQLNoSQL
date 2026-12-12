-- Writes the T6 query's JSON to data/teams.raw.json (CI pretty-prints it to data/teams.json).
set echo off feedback off heading off pagesize 0 linesize 32767 long 10000000 longchunksize 32767 trimspool on termout off
spool data/teams.raw.json
@T6-rm-json.sql
spool off
exit
