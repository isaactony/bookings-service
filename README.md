# Bookings service

The AWS resources behind a small bookings service, in a staging and a production copy. It has a network with two firewalls, a bucket for tickets, a queue for confirmation emails and the role the service runs as.

Merging to `main` deploys to staging, and then to production once someone approves it. The pipeline lives in [drift-repair](https://github.com/isaactony/drift-repair), which also watches for changes made by hand.

## If you see a pull request from Drift repair

Someone changed something in AWS without changing the code.

- **Merge** it to keep the change.
- **Close** it to undo the change.
