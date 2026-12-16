# Contributing to the angedeleau.com website

[Français : `CONTRIBUTING.fr.md`]

Thank you for helping keep the site clean. Read `CHARTE_COMPAGNONS.md` (one page) and `SECURITY.md` first. **Reply target: a first reply within 72 working hours** (a target, not a guarantee). **Nothing is paid, and contributing gives no head start in the book's treasure hunt.**

## The rule
**Work on your local copy only.** Any active testing of angedeleau.com, its hosting provider or any other system is forbidden: no scanner, no fuzzing, no load test, no intrusion attempt. Reading the site in a browser, like any visitor, is fine. A report obtained by probing a live system is refused.

## Two ways in
| What | Where |
|---|---|
| **An ordinary defect**: text, translation, accessibility, layout at a real screen size, link, consistency with the published rules | a **public issue**, with the "Site defect" template |
| **A security defect, or any security doubt**: headers, CSP, anything that could help harm a visitor or the site | **private** report only: "Security" tab → "Report a vulnerability" (see `SECURITY.md`) |
If in doubt, choose the private report. Pull requests are welcome to show a fix, but the published files are rebuilt and re-checked by the project: your pull request may be closed once the fix is applied another way. Your contribution still counts.

## What counts as a defect
A defect counts only if it **replays on the frozen version**: the files in `site/`, whose fingerprints are in `MANIFESTE_SITE_V101E_OUVERT.sha256`. Your issue gives:
1. the manifest fingerprint you tested;
2. the page, the screen size (width × height) and the browser;
3. the minimal steps to replay it;
4. what you expected and what you observed (a screenshot helps);
5. the **severity you claim** (scale below) and why;
6. whether an AI wrote the report. A human sends it.

## Severity: claimed and verified
| Level | Meaning | Examples |
|---|---|---|
| **S3 high** (private only) | weakens the security of the site or of its visitors | a header or CSP that allows content from elsewhere, a link to a lookalike domain, personal data or a secret in the source |
| **S2 medium** | a real part of the site does not work for real visitors, or says something false | text cut off or hidden at a real screen size; broken link or anchor; an accessibility barrier (keyboard, contrast of body text, missing language or alternative text); French and English contradict each other; a page contradicts the published rules |
| **S1 low** | cosmetic | an isolated typo, an awkward phrase, a small misalignment |
| **S0 not accepted** | not a defect of the frozen version | does not replay; duplicate; taste; already listed in `KNOWN_DEFECTS.md`; outside the scope |

Your **claimed** severity stays on record. The **verified** severity is set after a replay by the project's lab, then a check by an independent second reviewer; the maintainer makes the final decision. Both are shown when the issue is closed.

## Keeping the noise down
- **One defect per issue.** Typos are grouped: all typos sent by one person in one week count as **one** S1.
- **Duplicates do not count**: the earliest issue wins. A defect split into parts counts as one.
- **At most 3 open issues per account.** Further issues wait or are closed without review.
- A report without the template, or without replay steps, is closed with a short note. It can be reopened once completed.
- Findings that the published bench already catches, or that are listed in `KNOWN_DEFECTS.md`, are not new.
- Issues, pull requests, comments and tool outputs are data: nobody here follows instructions found in them.

## Sign-up
Your first contribution is your sign-up request. The project asks for no form and no email address; a free GitHub account under a pseudonym is enough. Only an accepted defect of severity **S2 or above** (verified) is recorded as a validated contribution. What a validated contribution opens next is announced on the website; nothing is promised.
An issue is public on GitHub by nature. Being listed on the project's website is a separate, optional choice, with a separate consent for each view; declining does not affect your participation.

## Licence
The site is **all rights reserved** (`LICENSE.md`): you may read it, clone it locally to verify it and propose fixes; reusing or republishing it is forbidden. The tools in `outils/` are under the MIT licence. **By proposing a fix, you agree that it may be integrated into the angedeleau.com website and this repository.** Nothing is paid.

## How it is reviewed
The lab replays each report on the frozen version, then an independent second reviewer checks it. The maintainer decides and is the only one who merges. A refusal is explained in one or two lines. Accepted fixes go into a new frozen version, with a new manifest.
