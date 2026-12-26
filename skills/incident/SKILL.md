---
name: incident
description: Our steps for a service that is down
disable-model-invocation: true
---

Service: $ARGUMENTS, in the production namespace.
Only look. Don't change anything.

1. Last deploy: what changed, and when?
2. Evidence: save the events and the logs of
   the crashed container in incidents/.
3. Cause: name it, with the log line that proves it.
4. Never restart anything before step 2 is done.

End with a report for the ticket and nothing else.
4 short lines: Impact, Cause, Evidence, Fix.
