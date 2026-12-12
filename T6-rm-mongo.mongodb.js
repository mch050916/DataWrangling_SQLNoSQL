// T6: the team documents from T6-rm-json.sql, loaded into MongoDB and queried.
// Run from the repo root: mongosh T6-rm-mongo.mongodb.js
// data/teams.json is the output of export_teams.sql; CI checks it matches the SQL.

use("runmonash");

// (b) Create the collection from the SQL export
const teams = JSON.parse(require("fs").readFileSync("data/teams.json", "utf8"));
db.runmonash_teams.drop();
db.runmonash_teams.insertMany(teams);
printjson(db.runmonash_teams.find().toArray());

// (c) Teams with a member in a 5 km or 10 km run, sorted by carnival then team
printjson(
  db.runmonash_teams
    .find(
      { "team_members.event_type": { $in: ["5 Km Run", "10 Km Run"] } },
      { _id: 0, carn_name: 1, carn_date: 1, team_name: 1, "team_leader.name": 1 }
    )
    .sort({ carn_date: 1, team_name: 1 })
    .toArray()
);

// (d)(i) Add a new team with its leader as the only member
db.runmonash_teams.insertOne({
  _id: 6,
  carn_name: "RM Winter Series Caulfield 2025",
  carn_date: "29-Jun-2025",
  team_name: "The Great Runners",
  team_leader: { name: "Jackson Bull", phone: "0422412524", email: "jackson.bull@email.com" },
  team_no_of_members: 1,
  team_members: [
    {
      competitor_name: "Jackson Bull",
      competitor_phone: "0422412524",
      event_type: "5 Km Run",
      entry_no: 69,
      starttime: "-",
      finishtime: "-",
      elapsedtime: "-",
    },
  ],
});

// (d)(ii) Add a member; $inc keeps the member count right whatever it was before
db.runmonash_teams.updateOne(
  { team_name: "The Great Runners" },
  {
    $push: {
      team_members: {
        competitor_name: "Steve Bull",
        competitor_phone: "0422251427",
        event_type: "10 Km Run",
        entry_no: 70,
        starttime: "-",
        finishtime: "-",
        elapsedtime: "-",
      },
    },
    $inc: { team_no_of_members: 1 },
  }
);
printjson(db.runmonash_teams.findOne({ team_name: "The Great Runners" }));

// Every team's member count must match its member list.
const mismatched = db.runmonash_teams
  .find({ $expr: { $ne: ["$team_no_of_members", { $size: "$team_members" }] } })
  .toArray();
if (mismatched.length) throw new Error("member count mismatch: " + JSON.stringify(mismatched));
print("OK: " + db.runmonash_teams.countDocuments() + " teams loaded and consistent");
