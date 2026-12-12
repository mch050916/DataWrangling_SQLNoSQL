-- Runs every script in order against an empty schema.
-- sqlplus user/password@db @run_all.sql
set echo on pagesize 200 linesize 300 sqlblanklines on define off
@rm-schema-insert.sql
@T1-rm-schema.sql
@T2-rm-insert.sql
@T3-rm-dm.sql
@T4-rm-mods.sql
@T5-rm-select.sql
@T6-rm-json.sql
exit
