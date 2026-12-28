# Brand Brain

A shared brand brain for a marketing team, kept in GitHub.

Every AI chat starts from zero, so teams keep re-explaining the brand. And when everyone keeps their own copy of the brand rules, each person's AI slowly bends that copy toward their own habits. A brand doesn't drift. It only changes when someone with the authority decides to change it.

This repo fixes both problems:

- **One copy.** The brand's rules, voice, look, and approved examples live here, in plain files any AI assistant can read.
- **Read for everyone, edit for one or two.** Everyone's AI reads the brain. Only Editors can change it.
- **The AI still learns.** When an AI notices a gap or a rule that keeps tripping people up, it opens a suggestion. An Editor approves or closes it in a weekly review.
- **Every change has a history.** Each approved change gets one dated line in `decisions.md`, and any change can be undone.

## Set it up (about an hour)

1. **Copy this repo.** Click **Use this template**, then **Create a new repository**. Make it **private**.
2. **Put it in a GitHub organization.** Read-only access only exists in organizations (free is fine). On a personal account, anyone you invite can edit. Create one at github.com/organizations/plan, then move or create the repo there.
3. **Set the roles.** In the repo, go to Settings, then Collaborators and teams. Give one or two people **Write** (your Editors). Give everyone else **Read**.
4. **Build the brain.** Open `START-HERE.md` in your AI assistant and tell it: "Follow this file." It will ask for your brand guide, a few examples, and some questions, then fill in the files. An Editor reviews the result before it goes in.
5. **Point everyone's AI at it.** Each person adds the repo to their AI tool (most coding-style assistants read `AGENTS.md` on their own) and tells it to read the brain before writing anything for the brand.

## How a suggestion becomes a rule

1. Someone, or their AI, notices something: a word the brand avoids that keeps showing up, a missing rule, an outdated fact.
2. They open an issue with the **Brand brain suggestion** form. People with Read access can do this.
3. Every Monday, a scheduled job gathers the open suggestions into one **Weekly review** issue for the Editors.
4. An Editor approves or closes each one. An approved change goes in through a pull request that edits the brain and adds one line to `decisions.md`.
5. From then on, everyone's AI follows the new rule.

Prefer monthly? Change the schedule in `.github/workflows/weekly-review.yml`.

## What's in here

| File | What it holds |
|---|---|
| `START-HERE.md` | Give this to your AI. It interviews you and builds the brain. |
| `AGENTS.md` | Rules every AI follows: what to read, and never edit the brain directly |
| `brand.md` | What the brand is, who it's for, and how it decides |
| `voice.md` | How the brand sounds, with words to use and words to avoid |
| `look.md` | How things should look and feel |
| `audience.md` | Who you're talking to and what they care about |
| `facts.md` | True things the AI may say: names, prices, claims |
| `constraints.md` | Rules that can't be broken (legal, trademark, safety) |
| `examples/` | Approved work the AI should learn from |
| `skills/brand-check/` | Checks a draft against the brain and flags what's off-brand |
| `decisions.md` | Every approved change, one line each |
| `tools/check.sh` | Checks the brain is complete. Runs on every change. |

Media (logos, photos, video) stays where your team already keeps it. `AGENTS.md` points to it.

## Check a draft

Ask your AI: "Use skills/brand-check to check this draft." It returns PASS or FAIL, quotes each line that's off-brand, and names the rule it breaks.

---

Made by [Bryce Walls](https://www.linkedin.com/in/brycewalls/). Free to copy and change (MIT license).
