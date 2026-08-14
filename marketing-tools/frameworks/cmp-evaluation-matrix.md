# Consent Management Platform Evaluation

Selection criteria for a CMP, with the questions that separate vendors once the demo is over. No vendor scoring here, just the matrix.

## Before you evaluate vendors

Answer these internally first. A CMP cannot resolve a policy you have not written.

- Which jurisdictions apply, and does that include any state or country requiring opt-in rather than opt-out?
- Are you subject to sector rules beyond general privacy law, and do those change what counts as consent?
- What is your system of record for consent state today, and who owns it?
- What happens right now when someone opts out on one property and is already in a database used by another team?

## Evaluation criteria

**Coverage.** Web, mobile web, native app, email, offline. A platform that only handles the website leaves the gap where most failures occur.

**Signal enforcement.** Does the platform block tags before consent, or only record the choice and let tags fire anyway? Ask to see it in the network tab, not in a slide.

**Consent as a portable record.** Can consent state be read by other systems in near real time, or does it live only in the CMP? This determines whether the rest of your stack can honor it.

**Global privacy control and browser signals.** Automatic honoring, and evidence of it.

**Preference granularity.** Category-level, purpose-level, or channel-level. Match this to what your privacy notice actually promises. Granularity you promise but cannot enforce is worse than none.

**Proof and audit.** Timestamped records, version history of the notice shown, and export you can hand to counsel. Ask how far back records are retained and what happens on contract termination.

**Geo-detection accuracy.** Including how it behaves for VPN traffic and for a user who moves between jurisdictions.

**Latency and layout impact.** A banner that delays first paint or shifts layout costs conversion on every page. Measure it.

**Design control.** How much of the banner you can style before it stops meeting the vendor's own compliance claims.

**Implementation model.** Tag manager, direct script, or server side, and what your engineering team can actually support.

**Change management.** When the law changes, does the vendor update the template, and how fast historically? Ask for a specific past example.

## Questions that separate vendors

- Show me a user opting out and the tag not firing, in a live network trace.
- How does an opt-out captured on the website reach an email platform that is not yours?
- What is your record if a regulator asks for proof of consent for one individual on one date?
- What breaks first at our traffic volume?
- Who at your company owns legal accuracy of the default configuration?

## Scoring approach

Weight coverage and enforcement highest. Design control and banner aesthetics lowest, though they will dominate the internal conversation if you let them. Score with the privacy and legal owner in the room, not afterward.
