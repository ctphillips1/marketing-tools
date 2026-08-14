# Cross-Platform Unsubscribe Sync

Short post-mortem and checklist. Applies any time the same creative goes out from more than one sending platform.

## What happened

The same HTML email was built in one platform and sent from a second. Both sends worked. Opt-outs only registered in the platform where the email was built, because the unsubscribe link pointed at that platform's preference center. Recipients who opted out of the second send were still marketable in the second platform's database. Suppression had to be applied by hand to keep the rest of the organization from messaging people who had already asked to stop.

Nobody noticed at send time because the send succeeded. Every metric looked normal.

## Why it is worse than it looks

An unsubscribe is a legal signal, not a preference. If the record does not land in the system of record that other teams send from, you have a compliance exposure that grows quietly with every subsequent campaign from a different team. The failure surfaces as a complaint or a regulator inquiry, not as a dashboard alert.

## Checklist before any cross-platform send

- Confirm which platform owns the unsubscribe link in the HTML. Open the rendered email and read the actual href, do not assume the merge tag resolved to the sending platform.
- Confirm the sending platform writes opt-outs to the system of record, not only to its own local list.
- If the platforms do not sync, decide before sending who exports and imports suppression, on what cadence, and with what proof it happened.
- Verify list-unsubscribe headers are present and point somewhere that is monitored.
- Run one seed send and click the unsubscribe link. Then check both platforms for the record.
- Document which platform is authoritative for consent, and make sure a second person can name it.

## Ongoing controls

- Reconcile suppression lists across platforms on a set schedule, not ad hoc.
- Alert on any send where the unsubscribe domain does not match the sending platform.
- Keep a single owner for consent state. Shared ownership means no ownership.

## The general rule

Any time creative is portable across platforms, the consent record is not. Ask where the opt-out lands before you ask whether the email renders.
