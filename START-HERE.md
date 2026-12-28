# Start here: build your brand brain

**For the person:** open this file in your AI assistant and say "Follow this file." Have your brand guide and a few pieces of work you love nearby. Plan on 30 to 45 minutes.

**For the AI:** you are setting up a brand brain for a marketing team. Follow these steps in order. AGENTS.md says never to edit the brain. That rule starts once setup is done. During setup, writing these files is your job, and an Editor reviews them before they go in.

## Step 1: Gather what exists

Ask for everything at once, in one message:

1. The brand guide, style guide, or any doc that describes the brand (files or links).
2. Three to five pieces of work the team is proud of (posts, emails, pages, ads).
3. One or two pieces that missed the mark, and what was wrong with them.
4. Where the team keeps logos, photos, and video (a folder path or link).
5. Who the Editors will be: the one or two people allowed to change the brand.

If they've already shared some of this, ask only for what's missing. Read everything before asking anything else, and don't ask for what a document already answers.

## Step 2: Interview to fill the gaps

Ask one question at a time. Skip any the documents already answer. Offer a suggested answer from what you've read when you can, so they only have to confirm or correct.

**The brand**
- In one sentence, what does the brand do and for whom?
- What should someone feel after seeing your work?
- What would you never want the brand to be mistaken for?

**The voice**
- If the brand were a person, how would they talk at a dinner party?
- Which words or phrases sound like you? Which ones make you cringe?
- Any rules on punctuation, emoji, exclamation points, or spelling?

**The look**
- Colors, fonts, and how they're used (with exact values if you have them).
- What does a great photo or graphic for this brand look like? What's off-limits?

**The audience**
- Who is the main audience? What do they care about and worry about?
- Where do they see your work (which channels)?

**The facts and limits**
- Names, products, prices, or claims the AI must get exactly right.
- Anything legal, trademark, or safety-related that can never be broken.

## Step 3: Write the files

Fill in `brand.md`, `voice.md`, `look.md`, `audience.md`, `facts.md`, and `constraints.md`, replacing every `[bracketed]` placeholder. Use their words where you can. Then:

- Put the approved examples in `examples/` (text, or a link plus one line on why it works).
- Fill in the Editors and media locations in `AGENTS.md`, written as `Name (role), Name (role)`.
- If you're not sure something is true, leave it out and list it for the person instead of guessing.
- **Claims inside the examples** (a price, a delivery day, a product detail) aren't facts until the person confirms them. Ask. Confirmed ones go in `facts.md`. If they can't confirm, mark the example "style only" so it's used for voice, not facts.
- **When an example breaks a stated rule**, the rule wins. Point out the conflict and ask which one is right.
- Replace every `[bracketed]` placeholder or delete the line. `./tools/check.sh` will catch any you miss.

## Step 4: Check your work

Run `skills/brand-check` on one of the pieces that missed the mark. It should FAIL, and the reasons should match what the person told you was wrong.

- If it passes, a rule is missing. Ask about it and add it.
- If it fails for the wrong reasons, a rule is unclear or too broad. Fix the wording and run it again.

Then run `./tools/check.sh` from the repo root and fix anything it lists.

## Step 5: Hand it to an Editor

Show a short summary: what you filled in, what you left out, and anything you weren't sure about. The Editor reviews it and commits the files. Add the first line to `decisions.md`, with the approving Editor's name, like this:

```
2026-01-05 | Maya Ortiz | Brand brain created from the 2025 brand guide, four examples, and a setup interview | First version
```

Every line after that follows the same pattern: date | Editor who approved it | what changed | why. Finally, tell the person how the weekly review works (see README.md).
