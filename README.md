# Data Wrangling with SQL and NoSQL

[![CI](https://github.com/mch050916/DataWrangling_SQLNoSQL/actions/workflows/ci.yml/badge.svg)](https://github.com/mch050916/DataWrangling_SQLNoSQL/actions/workflows/ci.yml)

An Oracle database for Run Monash, a university fun-run carnival. It tracks carnivals, events, competitors, their entries, teams and the charities they run for. The team data is then exported from SQL as JSON and loaded into MongoDB.

Started as a Monash University databases assignment, then cleaned up and fixed (see [What changed and why](#what-changed-and-why)). Every push runs all of the scripts against a real Oracle Database 23 and MongoDB 7 in GitHub Actions.

**Stack:** Oracle SQL and PL/SQL · Oracle JSON functions · MongoDB · GitHub Actions

## Data model

```mermaid
erDiagram
  CARNIVAL ||--o{ EVENT : holds
  EVENTTYPE ||--o{ EVENT : "is a"
  EVENT ||--o{ ENTRY : has
  COMPETITOR ||--o{ ENTRY : makes
  TEAM |o--o{ ENTRY : "groups (team_id)"
  ENTRY |o--o| TEAM : "leads (event_id, entry_no)"
  CARNIVAL ||--o{ TEAM : "at"
  ENTRY ||--o{ ENTRY_CHARITY : "raises for"
  CHARITY ||--o{ ENTRY_CHARITY : receives
```

`CARNIVAL`, `EVENT`, `EVENTTYPE` and `CHARITY` hold the reference data ([`base.sql`](base.sql)). The assignment brief supplied these tables; this repo has its own rewrite, with made-up contact details.

## What it does

| Script | Does |
|---|---|
| [T1](T1-rm-schema.sql) | Creates `COMPETITOR`, `ENTRY` and `TEAM` with primary, unique, check and not-null constraints, then the foreign keys. |
| [T2](T2-rm-insert.sql) | Test data: 15 competitors, 33 entries and 5 teams, each with a leader. |
| [T3](T3-rm-dm.sql) | Sequences, then registers two competitors as a team, moves one to another event and charity, and withdraws them. Rows are found by email, carnival and event type, never by hard-coded ids. |
| [T4](T4-rm-mods.sql) | Adds a completed-events counter, then moves charities into an `ENTRY_CHARITY` table so one entry can split its fundraising. The existing charities are migrated before the old column is dropped. |
| [T5](T5-rm-select.sql) | Three reports: the most-used team names with their leaders, the record holder for each event type, and entries per event as a share of each carnival. |
| [T6 SQL](T6-rm-json.sql) | One JSON document per team (leader, member count, members) with `JSON_OBJECT` and `JSON_ARRAYAGG`. [`export_teams.sql`](export_teams.sql) writes it to [`data/teams.json`](data/teams.json). |
| [T6 MongoDB](T6-rm-mongo.mongodb.js) | Loads `data/teams.json` into a `runmonash_teams` collection, queries it, adds a team and a member, and checks every team's member count matches its member list. |

## Run it

The quickest way uses Docker:

```bash
docker run -d --name oracle -p 1521:1521 -v "$PWD:/work" -w /work \
  -e ORACLE_PASSWORD=pw -e APP_USER=rm -e APP_USER_PASSWORD=rm gvenzl/oracle-free:23-slim-faststart
# wait for "DATABASE IS READY TO USE" in `docker logs oracle`, then:
docker exec oracle sqlplus -s rm/rm@localhost/FREEPDB1 @run_all.sql
docker exec oracle sqlplus -s rm/rm@localhost/FREEPDB1 @export_teams.sql   # writes data/teams.raw.json

docker run -d --name mongo -v "$PWD:/work" -w /work mongo:7
docker exec mongo mongosh --quiet T6-rm-mongo.mongodb.js
```

With an existing Oracle database, run `@run_all.sql` from this folder in SQL\*Plus or SQL Developer. On a fresh schema the `DROP` statements at the top of each script report that the tables don't exist yet. That's expected.

CI does the same, and fails if any script errors, if the JSON the SQL produces differs from the committed `data/teams.json`, or if the MongoDB consistency check fails. Each run's output is attached to it as an artifact.

## What changed and why

| Problem in the original | Fix |
|---|---|
| T6 matched team leaders and members **by carnival date** instead of by team. Every team at a carnival listed every competitor there, and every leader came out as the same person. | Members come from `ENTRY.team_id` and the leader from the team's own leader entry. The MongoDB data is now generated from that query, not pasted by hand, and CI checks the two stay in step. |
| T4 dropped `ENTRY.char_id` without copying it into `ENTRY_CHARITY`, so all 24 existing entries lost their charity. | Charities are migrated (at 100%) before the column is dropped. |
| T5(a) reported the alphabetically first member as the team leader. | Uses the team's actual leader. |
| The test teams had no leaders. | T2 makes each team's first-registered member its leader. |
| T3 and T4 used hard-coded keys (`comp_no = 105`, `event_id = 13`, `entry_no = 2`). | Rows are looked up by natural keys, so the scripts work against any data. |
| Event names were spelled out in `CASE` blocks in three places. | Joined from the `EVENTTYPE` table. |
| T5(c) repeated the same count subquery six times. | One grouped CTE and a window function. |
| Competitor and team columns were all nullable. | Required columns are `NOT NULL`. |
| The MongoDB script set a team's member count to a literal `2`. | `$inc`, plus a check that every count matches its member list. |
| Student details, marker instructions, the course's copyrighted schema file, a 21 MB stray git mirror, and a recorded output file were committed. | Removed. The reference tables are rewritten in `base.sql`, and CI produces the output on every run. |

## Layout

```
base.sql                 reference tables (carnival, event, eventtype, charity) and data
T1-rm-schema.sql … T6    the scripts above, run in order by run_all.sql
export_teams.sql         writes the T6 JSON to a file
data/teams.json          the team documents, loaded by the MongoDB script
.github/workflows/ci.yml runs everything on Oracle 23 and MongoDB 7
```

The test data in T2 was drafted with an LLM (Grok) and then corrected by hand.
