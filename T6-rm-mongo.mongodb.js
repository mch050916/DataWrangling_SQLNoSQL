// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-rm-mongo.mongodb.js

// Student ID: 33413126
// Student Name: Cheuk Hin Chester Man

// Comments for your marker:

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("cman0041");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// Drop collection

db.runmonash_teams.drop();

// Create collection and insert documents

db.runmonash_teams.insertMany([
    {
      "_id": 1,
      "carn_name": "RM Spring Series Clayton 2024",
      "carn_date": "22-Sep-2024",
      "team_name": "Speedsters",
      "team_leader": {
        "name": "James Wilson",
        "phone": "0422100001",
        "email": "james.wilson@email.com"
      },
      "team_no_of_members": 6,
      "team_members": [
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "5 Km Run",
          "entry_no": 1,
          "starttime": "09:30:00",
          "finishtime": "09:55:00",
          "elapsedtime": "00:25:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "5 Km Run",
          "entry_no": 2,
          "starttime": "09:30:00",
          "finishtime": "09:58:00",
          "elapsedtime": "00:28:00"
        },
        {
          "competitor_name": "Liam Patel",
          "competitor_phone": "0422100003",
          "event_type": "5 Km Run",
          "entry_no": 3,
          "starttime": "09:30:00",
          "finishtime": "10:00:00",
          "elapsedtime": "00:30:00"
        },
        {
          "competitor_name": "Sophie Nguyen",
          "competitor_phone": "0422100004",
          "event_type": "5 Km Run",
          "entry_no": 4,
          "starttime": "09:30:00",
          "finishtime": "10:02:00",
          "elapsedtime": "00:32:00"
        },
        {
          "competitor_name": "Noah Davis",
          "competitor_phone": "0422100005",
          "event_type": "10 Km Run",
          "entry_no": 1,
          "starttime": "08:30:00",
          "finishtime": "09:15:00",
          "elapsedtime": "00:45:00"
        },
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "10 Km Run",
          "entry_no": 2,
          "starttime": "08:30:00",
          "finishtime": "09:18:00",
          "elapsedtime": "00:48:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "10 Km Run",
          "entry_no": 3,
          "starttime": "08:30:00",
          "finishtime": "09:20:00",
          "elapsedtime": "00:50:00"
        },
        {
          "competitor_name": "Olivia Brown",
          "competitor_phone": "0422100006",
          "event_type": "10 Km Run",
          "entry_no": 4,
          "starttime": "08:30:00",
          "finishtime": "09:25:00",
          "elapsedtime": "00:55:00"
        }
      ]
    },
    {
      "_id": 2,
      "carn_name": "RM Spring Series Clayton 2024",
      "carn_date": "22-Sep-2024",
      "team_name": "Trailblazers",
      "team_leader": {
        "name": "James Wilson",
        "phone": "0422100001",
        "email": "james.wilson@email.com"
      },
      "team_no_of_members": 6,
      "team_members": [
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "5 Km Run",
          "entry_no": 1,
          "starttime": "09:30:00",
          "finishtime": "09:55:00",
          "elapsedtime": "00:25:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "5 Km Run",
          "entry_no": 2,
          "starttime": "09:30:00",
          "finishtime": "09:58:00",
          "elapsedtime": "00:28:00"
        },
        {
          "competitor_name": "Liam Patel",
          "competitor_phone": "0422100003",
          "event_type": "5 Km Run",
          "entry_no": 3,
          "starttime": "09:30:00",
          "finishtime": "10:00:00",
          "elapsedtime": "00:30:00"
        },
        {
          "competitor_name": "Sophie Nguyen",
          "competitor_phone": "0422100004",
          "event_type": "5 Km Run",
          "entry_no": 4,
          "starttime": "09:30:00",
          "finishtime": "10:02:00",
          "elapsedtime": "00:32:00"
        },
        {
          "competitor_name": "Noah Davis",
          "competitor_phone": "0422100005",
          "event_type": "10 Km Run",
          "entry_no": 1,
          "starttime": "08:30:00",
          "finishtime": "09:15:00",
          "elapsedtime": "00:45:00"
        },
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "10 Km Run",
          "entry_no": 2,
          "starttime": "08:30:00",
          "finishtime": "09:18:00",
          "elapsedtime": "00:48:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "10 Km Run",
          "entry_no": 3,
          "starttime": "08:30:00",
          "finishtime": "09:20:00",
          "elapsedtime": "00:50:00"
        },
        {
          "competitor_name": "Olivia Brown",
          "competitor_phone": "0422100006",
          "event_type": "10 Km Run",
          "entry_no": 4,
          "starttime": "08:30:00",
          "finishtime": "09:25:00",
          "elapsedtime": "00:55:00"
        }
      ]
    },
    {
      "_id": 3,
      "carn_name": "RM Spring Series Caulfield 2024",
      "carn_date": "05-Oct-2024",
      "team_name": "Speedsters",
      "team_leader": {
        "name": "James Wilson",
        "phone": "0422100001",
        "email": "james.wilson@email.com"
      },
      "team_no_of_members": 9,
      "team_members": [
        {
          "competitor_name": "Liam Patel",
          "competitor_phone": "0422100003",
          "event_type": "5 Km Run",
          "entry_no": 1,
          "starttime": "09:00:00",
          "finishtime": "09:25:00",
          "elapsedtime": "00:25:00"
        },
        {
          "competitor_name": "Sophie Nguyen",
          "competitor_phone": "0422100004",
          "event_type": "5 Km Run",
          "entry_no": 2,
          "starttime": "09:00:00",
          "finishtime": "09:28:00",
          "elapsedtime": "00:28:00"
        },
        {
          "competitor_name": "Ethan Kumar",
          "competitor_phone": "0422100007",
          "event_type": "5 Km Run",
          "entry_no": 3,
          "starttime": "09:00:00",
          "finishtime": "09:30:00",
          "elapsedtime": "00:30:00"
        },
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "5 Km Run",
          "entry_no": 4,
          "starttime": "09:00:00",
          "finishtime": "09:32:00",
          "elapsedtime": "00:32:00"
        },
        {
          "competitor_name": "Isabella Clark",
          "competitor_phone": "0422100008",
          "event_type": "5 Km Run",
          "entry_no": 5,
          "starttime": "09:00:00",
          "finishtime": "09:35:00",
          "elapsedtime": "00:35:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "10 Km Run",
          "entry_no": 1,
          "starttime": "08:30:00",
          "finishtime": "09:15:00",
          "elapsedtime": "00:45:00"
        },
        {
          "competitor_name": "Noah Davis",
          "competitor_phone": "0422100005",
          "event_type": "10 Km Run",
          "entry_no": 2,
          "starttime": "08:30:00",
          "finishtime": "09:18:00",
          "elapsedtime": "00:48:00"
        },
        {
          "competitor_name": "Liam Patel",
          "competitor_phone": "0422100003",
          "event_type": "10 Km Run",
          "entry_no": 3,
          "starttime": "08:30:00",
          "finishtime": "09:20:00",
          "elapsedtime": "00:50:00"
        },
        {
          "competitor_name": "Mason Lee",
          "competitor_phone": "0422100009",
          "event_type": "10 Km Run",
          "entry_no": 4,
          "starttime": "08:30:00",
          "finishtime": "-",
          "elapsedtime": "-"
        },
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "21.1 Km Half Marathon",
          "entry_no": 1,
          "starttime": "08:00:00",
          "finishtime": "09:30:00",
          "elapsedtime": "01:30:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "21.1 Km Half Marathon",
          "entry_no": 2,
          "starttime": "08:00:00",
          "finishtime": "09:40:00",
          "elapsedtime": "01:40:00"
        },
        {
          "competitor_name": "Sophie Nguyen",
          "competitor_phone": "0422100004",
          "event_type": "21.1 Km Half Marathon",
          "entry_no": 3,
          "starttime": "08:00:00",
          "finishtime": "09:45:00",
          "elapsedtime": "01:45:00"
        },
        {
          "competitor_name": "Ava Harris",
          "competitor_phone": "0422100010",
          "event_type": "21.1 Km Half Marathon",
          "entry_no": 4,
          "starttime": "08:00:00",
          "finishtime": "09:50:00",
          "elapsedtime": "01:50:00"
        },
        {
          "competitor_name": "Noah Davis",
          "competitor_phone": "0422100005",
          "event_type": "21.1 Km Half Marathon",
          "entry_no": 5,
          "starttime": "08:00:00",
          "finishtime": "10:00:00",
          "elapsedtime": "02:00:00"
        }
      ]
    },
    {
      "_id": 5,
      "carn_name": "RM Summer Series Caulfield 2025",
      "carn_date": "02-Feb-2025",
      "team_name": "FastTrackers",
      "team_leader": {
        "name": "James Wilson",
        "phone": "0422100001",
        "email": "james.wilson@email.com"
      },
      "team_no_of_members": 5,
      "team_members": [
        {
          "competitor_name": "James Wilson",
          "competitor_phone": "0422100001",
          "event_type": "5 Km Run",
          "entry_no": 1,
          "starttime": "08:30:00",
          "finishtime": "08:55:00",
          "elapsedtime": "00:25:00"
        },
        {
          "competitor_name": "Emma Thompson",
          "competitor_phone": "0422100002",
          "event_type": "5 Km Run",
          "entry_no": 2,
          "starttime": "08:30:00",
          "finishtime": "08:58:00",
          "elapsedtime": "00:28:00"
        },
        {
          "competitor_name": "Liam Patel",
          "competitor_phone": "0422100003",
          "event_type": "5 Km Run",
          "entry_no": 3,
          "starttime": "08:30:00",
          "finishtime": "09:00:00",
          "elapsedtime": "00:30:00"
        },
        {
          "competitor_name": "Sophie Nguyen",
          "competitor_phone": "0422100004",
          "event_type": "5 Km Run",
          "entry_no": 4,
          "starttime": "08:30:00",
          "finishtime": "09:02:00",
          "elapsedtime": "00:32:00"
        },
        {
          "competitor_name": "Noah Davis",
          "competitor_phone": "0422100005",
          "event_type": "5 Km Run",
          "entry_no": 5,
          "starttime": "08:30:00",
          "finishtime": "09:05:00",
          "elapsedtime": "00:35:00"
        }
      ]
    }
  ]);

// List all documents you added

db.runmonash_teams.find();

// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

db.runmonash_teams.find(
  {
    "team_members.event_type": { $in: ["5 Km Run", "10 Km Run"] }
  },
  {
    "_id": 0,
    "carn_name": 1,
    "carn_date": 1,
    "team_name": 1,
    "team_leader.name": 1
  }
).sort(
  {
    "carn_date": 1,
    "team_name": 1
  }
).pretty();



// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


// (i) Add new team

db.runmonash_teams.insertOne(
  {
    "_id": 6,
    "carn_name": "RM Winter Series Caulfield 2025",
    "carn_date": "29-Jun-2025",
    "team_name": "The Great Runners",
    "team_leader": {
      "name": "Jackson Bull",
      "phone": "0422412524",
      "email": "jackson.bull@email.com"
    },
    "team_no_of_members": 1,
    "team_members": [
      {
        "competitor_name": "Jackson Bull",
        "competitor_phone": "0422412524",
        "event_type": "5 Km Run",
        "entry_no": 69,
        "starttime": "-",
        "finishtime": "-",
        "elapsedtime": "-"
      }
    ]
  }
);

// Illustrate/confirm changes made

db.runmonash_teams.find(
  { "team_name": "The Great Runners" }
).pretty();


// (ii) Add new team member

db.runmonash_teams.updateOne(
  { "team_name": "The Great Runners" },
  {
    $push: {
      "team_members": {
        "competitor_name": "Steve Bull",
        "competitor_phone": "0422251427",
        "event_type": "10 Km Run",
        "entry_no": 70,
        "starttime": "-",
        "finishtime": "-",
        "elapsedtime": "-"
      }
    }, $set: { "team_no_of_members": 2 }
  }
);



// Illustrate/confirm changes made

db.runmonash_teams.find(
  { "team_name": "The Great Runners" }
).pretty();
