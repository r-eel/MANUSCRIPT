# Streak

Streak helps one person build daily habits by checking them off and watching their streaks grow. Everything below describes the current product. The rules for maintaining this folder are in [INSTRUCTIONS.md](INSTRUCTIONS.md).

## Habits

- A person creates a habit by giving it a name of 1–40 characters. **Explicit**
- Habit names do not have to be unique. **Implicit**
- A person can have up to 12 active habits. Creating a 13th is refused, with a message suggesting they archive one. **Explicit**
- Archiving a habit removes it from today's list and keeps all of its history. **Explicit**
- Restoring an archived habit brings back its history. The days it spent archived count as missed. **Implicit**
- Deleting a habit removes it and all of its check-ins permanently. It happens only after the person confirms. **Explicit**

## Checking off

- Tapping a habit on today's list checks it off for today. Tapping it again unchecks it. **Explicit**
- Check-ins for yesterday can be changed until today ends. Earlier days are locked. **Explicit**
- "Today" follows the device's current time zone. **Implicit**
- Checked habits move to the bottom of today's list. **Implicit**

## Streaks

- A streak counts the consecutive checked days that end today or yesterday. **Explicit**
- Leaving today unchecked does not break a streak until the day ends. **Explicit**

| Checked days before today | Today | Streak shown |
|---|---|---|
| The last 5, including yesterday | Not checked yet | 5 |
| The last 5, including yesterday | Checked | 6 |
| 5, but yesterday was missed | Not checked yet | 0 |
| 5, but yesterday was missed | Checked | 1 |

- Each habit keeps its longest streak ever. The longest streak survives archiving and restoring. **Explicit**

## Reminders

- Each habit can have its own reminder time. **Explicit**
- A habit with no time chosen uses the person's default reminder time. The default starts at 8:00 pm. **Implicit**
- A reminder is sent only if its habit is still unchecked at that time. **Explicit**
- Habits due at the same minute share one notification that lists them all. **Implicit**
- Turning reminders off stops all notifications and keeps every chosen time for when they are turned back on. **Implicit**

## Data and privacy

- All data stays on the person's device and is never shared. **Explicit**
- Export produces one file that lists every habit, including archived ones, with all of its check-in dates. **Explicit**
- Exporting never changes or removes data. **Implicit**
