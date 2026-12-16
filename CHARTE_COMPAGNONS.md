# Compagnons charter

[Français : `CHARTE_COMPAGNONS.fr.md`]

One page, so you know where you stand. The detailed rules are in `CONTRIBUTING.md` and `SECURITY.md`; if anything differs, they prevail.

## What a Compagnon is
A Compagnon is a person who helps verify and improve the Citadel: the angedeleau.com site today and, later, the project's core. A free GitHub account, under a pseudonym, is enough. The project asks for no name, no email and no form.

## What you can do today
1. **Verify**: recompute the fingerprints of the site files on your own machine (`sha256sum -c`, or the checker in `outils/`) and run the bench offline.
2. **Report** a real defect that can be replayed on the frozen version: a public issue for an ordinary defect, a **private report** for anything security-related.
3. **Propose a fix** through a pull request.

The next steps of the path (plugging in your AI, the exercise copy, tests on that copy) are shown on the site as "Next": they are not open yet.

## What you cannot do
- **No active testing of any live system**: not angedeleau.com, not its hosting provider, not the till, not any other system. No scanner, no fuzzing, no load test, no intrusion attempt. Reading the site in a browser is fine.
- **No access to secrets**: the project will never ask you for a key, a seed, a password or a code, and will never give you one. Anyone asking you for one in the project's name does not speak for it.
- **No access to the till** or to the project's money.

## How a report is judged
The project's lab replays each report on the frozen version, a second independent reviewer checks it, and the owner decides last. A refusal is explained in one or two lines. Both the severity you claim and the verified severity are shown.

## How the status is lost
Compagnon status is lost, after a written explanation, for:
- active testing of a live system;
- making a security report public before it is fixed;
- deception: an invented defect, a forged proof, several accounts to weigh more;
- asking anyone for a secret or for money in the project's name;
- harassing another participant.

## No money, no head start
**No money. Never a key, seed or password.** Contributing gives no bounty, no gain and **no head start in the book's treasure hunt**. What a validated contribution opens is announced on the site; nothing is promised.

## Response time
The project is small and its time is limited. **Target: a first reply within 72 working hours** for an issue or a pull request, and an acknowledgement within 72 hours for a private report. This is a target, not a guarantee.

Everything is verifiable. Nothing is promised.
