# One change, start to finish

Here is what a single change to [Streak](MANUSCRIPT.md) looks like.

## The request

Maya asks:

> Let people pick a reminder time per habit instead of one time for everything.

The request doesn't mention the manuscript. The agent updates it anyway.

## What the reviewer reads

The code diff is large. The manuscript diff changes three lines in place:

```diff
 ## Reminders

-- One reminder time applies to all habits. (MR)
+- Each habit can have its own reminder time. (MR)
   - With no time chosen, reminders go out at 8:00 pm. (F52)
-  - All unchecked habits share one notification. (MR)
+  - Habits due at the same minute share one notification. (F52)
 - A reminder is sent only if its habit is still unchecked at that time. (MR)
-- Turning reminders off stops all notifications and keeps the chosen time. (F52)
+- Turning reminders off stops all notifications and keeps every chosen time. (F52)
```

Both are in the same commit:

```
Add per-habit reminder times
```

## What the agent reported

> You had asked for a single combined reminder, and this request replaces that. I kept combining habits that are due at the same minute, which is how the build works now. You didn't ask for that, so the line carries my tag. Tell me if you want it, and I'll put yours on it.

The newest request wins, so Maya's old line is gone. Combining notifications is something the agent chose, so the line carries the agent's tag until a person claims it.

## A question afterwards

> What happens to reminder times when I archive a habit?

The manuscript doesn't cover this, so the agent says so and asks whether Maya wants to decide it. A question changes no files. Only a decision would add a line.
