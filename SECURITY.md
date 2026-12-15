# Security policy (angedeleau.com website)

[Français : `SECURITY.fr.md`]

This repository holds the frozen source of the angedeleau.com website: static pages, one stylesheet, images and the `_headers` file. Nothing in this file is a promise of payment.

## Scope
- **In scope:** the files in this repository (`site/`, `_headers`, the bench and checker in `outils/`), tested on **your own local copy only**.
- **Out of scope, and forbidden to test:** the live site angedeleau.com and its subdomains, its hosting provider, the checkout, email, any third-party system, other contributors. No scanner, no fuzzing, no load test, no intrusion attempt against any live system. Reading the site in a browser, like any visitor, is fine.
- GodGift Core is not in this repository and not in this scope.
- Known defects are listed in `KNOWN_DEFECTS.md`. They are not new findings.

## How to report a security defect
1. **Privately, always.** "Security" tab of this repository → "Report a vulnerability" (GitHub private vulnerability reporting). Never a public issue, pull request or comment. An issue that is already public is treated as disclosed.
2. Text only: the manifest fingerprint you tested, what you did, what you expected, what you observed, and the **severity you claim** (scale in `CONTRIBUTING.md`).
3. No secret and no personal data in the report. Say whether an AI wrote the draft; a human sends it.

## What happens next
- **Acknowledgement:** we aim to acknowledge within 72 hours. This is a target, not a guarantee.
- **Claimed severity and verified severity are separate.** Your claimed severity stays on record. The verified severity is set only after a private replay on the frozen version and a check by an independent second reviewer. The maintainer makes the final decision.
- A finding counts only if it replays on the frozen version.
- **Publication** only after the fix is online and verified, or no impact is confirmed, and with the maintainer's written authorisation. Then a short notice, without hints.

## What this does not give
- **No bounty, no payment, no reward.** Nothing is paid.
- **No head start in the book's treasure hunt.** Access to the hunt is the same for everyone.
- No access to any server, account or merge right.

## Good-faith testing
Within the limits of its rights, the project authorises good-faith testing on your own local copy of this repository only. It will not take legal action against you for such compliant testing alone. No access to any remote or third-party system is authorised. This statement binds neither third parties nor the authorities.

## Your first contribution
A private report is also a contribution, and your first contribution is your sign-up request (see `CONTRIBUTING.md`). A GitHub account under a pseudonym is enough.
