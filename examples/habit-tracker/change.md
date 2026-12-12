# One change, start to finish

Here is what a single change to [Streak](how-it-works/README.md) looks like.

## The request

> Let people pick a reminder time per habit instead of one time for everything.

The request doesn't mention documentation. The agent updates the description anyway.

## What the reviewer reads

The code diff is large. The description diff is short:

```diff
 ## Reminders

-- One reminder at the chosen time lists every habit not yet checked off that day. **Explicit**
-- The reminder time starts at 8:00 pm. **Implicit**
-- Turning reminders off stops all notifications and keeps the chosen time. **Implicit**
+- Each habit can have its own reminder time. **Explicit**
+- A habit with no time chosen uses the person's default reminder time. The default starts at 8:00 pm. **Implicit**
+- A reminder is sent only if its habit is still unchecked at that time. **Explicit**
+- Habits due at the same minute share one notification that lists them all. **Implicit**
+- Turning reminders off stops all notifications and keeps every chosen time for when they are turned back on. **Implicit**
```

Both are in the same commit:

```
Add per-habit reminder times
```

## What the agent reported

> The old Explicit rule promised a single combined reminder. The new request replaces that. I kept combining habits that are due at the same minute, which is how the build works now, and marked it Implicit because you didn't choose it. Should that be Explicit?

The new request replaced an Explicit rule, so the agent followed the latest direction within its scope. The leftover choice of combining notifications came from the working result, not from the person, so it is labeled Implicit until they confirm it.

## A question afterwards

> What happens to reminder times when I archive a habit?

The description doesn't cover this, so the agent says so and asks whether the person wants to decide it. A question changes no files. Only a decision would add a line.
