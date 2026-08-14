# Accessibility Checklist for Marketing Output

Scoped to what a marketing team ships, not to a full site audit. Targets WCAG 2.1 AA.

## Why marketing owns part of this

Most accessibility failures on a marketing site are content decisions, not engineering ones. Alt text, link wording, color choices, video captions and PDF structure are all produced by marketing and cannot be fixed downstream by a developer.

## Email

- Text is real text, not baked into an image. If an image fails to load, the message still reads.
- Every image has alt text. Decorative images get empty alt, not a filename.
- Contrast is at least 4.5:1 for body copy, 3:1 for large text.
- Links describe the destination. "Schedule an appointment," not "click here."
- Single-column layout survives a 200 percent zoom.
- Dark mode does not invert a logo into an unreadable block. Check it.

## Landing pages

- One h1. Headings descend in order without skipping levels.
- Every form field has a visible label. Placeholder text is not a label.
- Error messages name the field and say how to fix it.
- Focus is visible on every interactive element when tabbing.
- The entire page is operable by keyboard, including any modal and any custom dropdown.
- Color is never the only thing carrying meaning. Add text or an icon.
- Touch targets are at least 44 by 44 pixels.

## Video and audio

- Captions on everything with speech. Auto-captions require a human pass.
- Transcript available for audio-only content.
- No auto-play with sound.
- Nothing flashes more than three times per second.

## Documents and PDFs

- Tagged, with a reading order that matches the visual order.
- Real headings, not bold text sized up.
- Tables have header rows marked as headers.
- Scanned pages have been run through OCR.
- If a PDF exists mainly to be read, ask whether it should be a page instead. It usually should.

## Social

- Alt text on every image post.
- Capitalize each word in a multi-word hashtag so screen readers parse it.
- Emoji at the end of a line, not mid-sentence, and never as a substitute for a word.
- Captions burned into video, plus platform captions.

## Process

- Add an accessibility check to the pre-launch checklist, with a named owner. A check nobody owns does not happen.
- Run an automated scanner on every new template, then check keyboard navigation by hand. Automation catches roughly a third of issues.
- Fix templates rather than instances. One fixed email template is worth 50 fixed emails.
- Keep a decision log for anything you knowingly ship non-conforming, with a remediation date.
