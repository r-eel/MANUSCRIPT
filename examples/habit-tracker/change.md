# One change, start to finish

Here is what a single change to [Streak](how-it-works/README.md) looks like.

## The request

> Let people pick a reminder time per habit instead of one time for everything.

The request doesn't mention documentation. The agent updates the description anyway.

## What the reviewer reads

The code diff is large. The description diff changes three lines in place:

```diff
 ## Reminders

-- One reminder time applies to all habits. **Explicit**
+- Each habit can have its own reminder time. **Explicit**
 - With no time chosen, reminders go out at 8:00 pm. **Implicit**
-- All unchecked habits share one notification. **Explicit**
+- Habits due at the same minute share one notification. **Implicit**
 - A reminder is sent only if its habit is still unchecked at that time. **Explicit**
-- Turning reminders off stops all notifications and keeps the chosen time. **Implicit**
+- Turning reminders off stops all notifications and keeps every chosen time. **Implicit**
```

Both are in the same commit:

```
Add per-habit reminder times
```

## What the agent reported

> The old Explicit rule promised a single combined reminder. The new request replaces that. I kept combining habits that are due at the same minute, which is how the build works now, and marked it Implicit because you didn't choose it. Should that be Explicit?

The newest request wins, so the old Explicit rule is gone. Combining notifications is something the agent chose, not the person, so it's labeled Implicit until the person confirms they want it.

## A question afterwards

> What happens to reminder times when I archive a habit?

The description doesn't cover this, so the agent says so and asks whether the person wants to decide it. A question changes no files. Only a decision would add a line.
