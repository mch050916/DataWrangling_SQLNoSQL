# Data Wrangling with SQL and NoSQL

An Oracle database for Run Monash, a university fun-run carnival. It tracks carnivals, events, competitors, their entries, teams and the charities they run for. The same data is then queried as JSON from SQL and rebuilt as a MongoDB collection.

Started as a Monash University databases assignment: build the missing tables from a logical model, load test data, change the data and the structure, then query it with SQL and MongoDB.

**Stack:** Oracle SQL and PL/SQL · Oracle JSON functions · MongoDB

## What it does

- **Schema.** Adds the `COMPETITOR`, `ENTRY` and `TEAM` tables to the supplied `CARNIVAL`, `EVENT`, `EVENTTYPE` and `CHARITY` tables, with primary, unique and check constraints and the foreign keys ([T1](T1-rm-schema.sql)).
- **Test data.** Inserts competitors, entries and teams that exercise every constraint ([T2](T2-rm-insert.sql)).
- **Data changes.** Uses sequences to register new competitors and a team, moves an entry from 10K to 5K, changes a charity, then withdraws them again ([T3](T3-rm-dm.sql)).
- **Structure changes.** Adds and fills a new column, and splits charities out of `ENTRY` into an `ENTRY_CHARITY` table so one entry can support several charities ([T4](T4-rm-mods.sql)).
- **Queries.** 18 `SELECT`s, from joins and grouping to subqueries and reports ([T5](T5-rm-select.sql)).
- **JSON in SQL.** Builds one JSON document per team, with its leader, member count and members, using `JSON_OBJECT` and `JSON_ARRAYAGG` ([T6](T6-rm-json.sql)).
- **MongoDB.** Loads those documents into a `runmonash_teams` collection, then lists, filters, adds a team and adds a member ([T6 mongo](T6-rm-mongo.mongodb.js)).

## Run it

You need an Oracle database with SQL\*Plus or SQL Developer, and MongoDB with `mongosh` for the last part.

```sql
@rm-schema-insert.sql   -- supplied tables and data
@T1-rm-schema.sql
@T2-rm-insert.sql
@T3-rm-dm.sql
@T4-rm-mods.sql
@T5-rm-select.sql
@T6-rm-json.sql
```

`test_ass2.sql` runs the whole set in order and `ass2_run_test.txt` is the output of a full run. For MongoDB, open `T6-rm-mongo.mongodb.js` in VS Code's MongoDB extension or run it with `mongosh`.

## Layout

```
rm-schema-insert.sql     supplied tables (carnival, event, eventtype, charity) and data
T1-rm-schema.sql         competitor, entry, team + foreign keys
T2-rm-insert.sql         test data
T3-rm-dm.sql             sequences, inserts, updates, deletes
T4-rm-mods.sql           new column, entry_charity table
T5-rm-select.sql         SQL queries
T6-rm-json.sql           JSON documents from SQL
T6-rm-mongo.mongodb.js   the same data in MongoDB
test_ass2.sql            runs everything in order
ass2_run_test.txt        output of a full run
```
