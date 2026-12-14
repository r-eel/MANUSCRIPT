# Streak

Streak helps one person build daily habits by checking them off and watching their streaks grow.

## Habits

- A person creates a habit by giving it a name of 1–40 characters. (maya@example.com)
  - Habit names do not have to be unique. (Claude Fable 5.2)
- A person can have up to 12 active habits. (maya@example.com)
  - Creating a 13th is refused, with a message suggesting they archive one. (Claude Fable 5.2)
- Archiving a habit removes it from today's list and keeps all of its history. (maya@example.com)
  - Restoring an archived habit brings back its history. The days it spent archived count as missed. (Claude Fable 5.2)
- Deleting a habit removes it and all of its check-ins permanently. It happens only after the person confirms. (maya@example.com)

## Checking off

- Tapping a habit on today's list checks it off for today. Tapping it again unchecks it. (maya@example.com)
  - Checked habits move to the bottom of today's list. (Claude Fable 5.2)
- Check-ins for yesterday can be changed until today ends. Earlier days are locked. (maya@example.com)
  - "Today" follows the device's current time zone. (Claude Fable 5.2)

## Streaks

- A streak counts the consecutive checked days that end today or yesterday. (maya@example.com)
- Leaving today unchecked does not break a streak until the day ends. (maya@example.com)

| Checked days before today | Today | Streak shown |
|---|---|---|
| The last 5, including yesterday | Not checked yet | 5 |
| The last 5, including yesterday | Checked | 6 |
| 5, but yesterday was missed | Not checked yet | 0 |
| 5, but yesterday was missed | Checked | 1 |

- Each habit keeps its longest streak ever. The longest streak survives archiving and restoring. (maya@example.com)

## Reminders

- Each habit can have its own reminder time. (maya@example.com)
  - With no time chosen, reminders go out at 8:00 pm. (Claude Fable 5.2)
  - Habits due at the same minute share one notification. (Claude Fable 5.2)
- A reminder is sent only if its habit is still unchecked at that time. (maya@example.com)
- Turning reminders off stops all notifications and keeps every chosen time. (Claude Fable 5.2)

## Data and privacy

- All data stays on the person's device and is never shared. (maya@example.com)
- Export produces one file that lists every habit, including archived ones, with all of its check-in dates. (maya@example.com)
  - Exporting never changes or removes data. (Claude Fable 5.2)

## Rules

In a real project, a copy of the [Rules](../../README.md#rules) goes here.
