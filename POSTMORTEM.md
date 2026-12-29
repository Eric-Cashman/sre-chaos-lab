# Postmortem: App outage (simulated), Dec 29, 2026

## Summary
I stopped the app on purpose with chaos.ps1 to test detection.
It was down for about 93 seconds.

## Timeline (Pacific)
- 03:59:29 Script begins stopping the app
- 03:59:40 Alert Pending
- 04:00:10 Alert Firing (41s after stop)
- 04:01:02 Script begins restart
- 04:01:10 Alert Normal

## What went well
- The alert fired and cleared without manual changes.

## What to improve
- Send notifications (the contact point is empty).
- Restart automatically after a crash.
- Manage the dashboard and alert as code.