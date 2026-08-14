# DAM Bulk Ingest Workflow

For moving a large photo library into a digital asset manager when every asset carries consent and rights obligations. Written for a library ingesting roughly 700 images a month at 3 to 5 minutes of metadata and consent work per image.

## The actual bottleneck

It is rarely the upload. It is that metadata entry, rights matching and consent verification are treated as one serial task performed per asset by the person who least wants to do it. Three to five minutes per image at 700 images a month is 35 to 58 hours of skilled time, most of it retyping fields that repeat across a shoot.

## Principle

Batch by shoot, not by asset. Everything shared across a shoot gets entered once at the folder level. Only what varies per image gets touched per image.

## Workflow

**1. Shoot intake, once per shoot, 10 minutes**

Before any file moves, capture at the folder level: date, location, photographer, project or campaign, usage rights and expiration, and the consent form batch that covers the shoot. This is a form, not a conversation.

**2. Template application, once per shoot, 5 minutes**

Apply a metadata template to the entire folder in your cataloging tool so the shoot-level fields populate across every file at once. Build one template per recurring shoot type. Most organizations need fewer than ten.

**3. Per-asset pass, 30 to 60 seconds per image**

Only three things vary per image: subjects present, description or caption, and any asset-specific restriction. Everything else is already inherited. Do these in a single flat list view, not by opening files one at a time.

**4. Consent matching, batched**

Match consent forms at the shoot batch level first, then handle exceptions individually. Facial recognition assists this; it does not decide it. Treat any auto-match as a suggestion requiring confirmation, and log who confirmed it. Unmatched subjects go to a hold queue rather than blocking the batch.

**5. Controlled release**

Nothing publishes from the hold queue. Assets release only when the consent record is attached and the rights expiration is populated.

## Expected time change

| Stage | Per-asset approach | Batched approach |
|-------|-------------------|------------------|
| Shoot-level metadata | Repeated per image | Once per shoot |
| Per-image work | 3 to 5 min | 30 to 60 sec |
| Monthly total at 700 images | 35 to 58 hrs | 8 to 14 hrs |

Estimate the batched column against your own shoot sizes before promising it. The savings scale with how many images share a shoot; a library of one-off images will not see this.

## Guardrails

- Never release an asset without an attached consent record, regardless of deadline pressure.
- Rights expiration is a required field. An asset with no expiration date is an asset nobody will ever pull down.
- Log the human who confirmed each consent match.
- Audit a sample of auto-matched assets monthly.

## Rollout

Pilot on one shoot. Time it. Show the before and after to the team doing the work before mandating it, because they are the ones who will find the step you got wrong.
