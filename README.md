# Nonprofit Fundraising & Raffle Database

A T-SQL / Microsoft SQL Server project that models the donor and volunteer structure of a nonprofit fundraising campaign, including a raffle system tied to donation packages ("envelopes").

## Overview

The database tracks a hierarchical volunteer structure that runs a door-to-door / envelope-based fundraising campaign:

```
Area
 └── Head        (regional coordinator)
      └── Leader      (team leader)
           └── Volunteer   (collects donations)
                └── Buy        (a donation transaction)
```

Each donation ("Buy") is tied to a donor, a volunteer, and an envelope package (which defines its price and point value). Purchases can include raffle cards, and a trigger automatically cascades point/money totals up through the volunteer → leader → head hierarchy whenever a new donation is recorded.

## Schema

| Table | Description |
|---|---|
| `area` | Geographic regions the campaign operates in |
| `head` | Regional coordinators, each linked to an `area` |
| `leader` | Team leaders, each linked to a `head` |
| `volunteers` | Individual volunteers, each linked to a `leader` |
| `Donors` | People who donate |
| `envelope` | Donation packages — defines price and point value |
| `buy` | A donation transaction (donor, volunteer, envelope, date) |
| `cards` | Raffle prize cards |
| `buyDetails` | Links raffle cards to a specific purchase |
| `rules` | System-wide configuration values (e.g. point thresholds) |

## Features

- **Normalized relational schema** with primary/foreign key constraints enforcing the volunteer hierarchy and donation flow
- **Trigger** (`sumAll`) — on every new donation, automatically updates point/amount totals for the volunteer, their leader, and their head
- **Stored procedures** — including `setHead`, which reassigns leaders to the correct head based on region
- **Scalar & table-valued functions**
- **Views** for simplified reporting
- **Cursor-based logic** for raffle winner selection

## Getting Started

1. Open `Solution1.ssmssln` in SQL Server Management Studio (SSMS).
2. Run the main schema script to create the database and all tables.
3. Run the trigger, procedure, and function scripts against the newly created database.
4. (Optional) Watch the accompanying walkthrough video for a full explanation of the design and how to reuse the script structure for other projects.

## Notes

- All sample/seed data in this repository has been anonymized. Replace placeholder values with your own test data as needed.
- Table names should be consistent across all scripts (`buy`, `head`, `leader`) — if you modify or extend the schema, keep dependent objects (triggers, procedures, views) in sync.

## Tech Stack

- Microsoft SQL Server
- T-SQL (DDL, DML, triggers, stored procedures, functions, views, cursors)
- SQL Server Management Studio (SSMS)
