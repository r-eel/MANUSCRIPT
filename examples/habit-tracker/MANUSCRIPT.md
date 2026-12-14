# Streak

Streak helps one person build daily habits by checking them off and watching their streaks grow.

## Who decided what

- MR: maya@example.com
- F52: Claude Fable 5.2

## Habits

- A person creates a habit by giving it a name of 1–40 characters. (MR)
  - Habit names do not have to be unique. (F52)
- A person can have up to 12 active habits. (MR)
  - Creating a 13th is refused, with a message suggesting they archive one. (F52)
- Archiving a habit removes it from today's list and keeps all of its history. (MR)
  - Restoring an archived habit brings back its history. The days it spent archived count as missed. (F52)
- Deleting a habit removes it and all of its check-ins permanently. It happens only after the person confirms. (MR)

## Checking off

- Tapping a habit on today's list checks it off for today. Tapping it again unchecks it. (MR)
  - Checked habits move to the bottom of today's list. (F52)
- Check-ins for yesterday can be changed until today ends. Earlier days are locked. (MR)
  - "Today" follows the device's current time zone. (F52)

## Streaks

- A streak counts the consecutive checked days that end today or yesterday. (MR)
- Leaving today unchecked does not break a streak until the day ends. (MR)

| Checked days before today | Today | Streak shown |
|---|---|---|
| The last 5, including yesterday | Not checked yet | 5 |
| The last 5, including yesterday | Checked | 6 |
| 5, but yesterday was missed | Not checked yet | 0 |
| 5, but yesterday was missed | Checked | 1 |

- Each habit keeps its longest streak ever. The longest streak survives archiving and restoring. (MR)

## Reminders

- Each habit can have its own reminder time. (MR)
  - With no time chosen, reminders go out at 8:00 pm. (F52)
  - Habits due at the same minute share one notification. (F52)
- A reminder is sent only if its habit is still unchecked at that time. (MR)
- Turning reminders off stops all notifications and keeps every chosen time. (F52)

## Data and privacy

- All data stays on the person's device and is never shared. (MR)
- Export produces one file that lists every habit, including archived ones, with all of its check-in dates. (MR)
  - Exporting never changes or removes data. (F52)

## Rules

In a real project, a copy of the [Rules](../../README.md#rules) goes here.
