# Contributing to Stash

Thanks for wanting to improve Stash. The useful changes are the ones that make payday, spending, and bills easier to follow.

## Setup

1. Fork the repository and clone your fork.
2. Install the Flutter SDK named in the [README](README.md).
3. From the project root:

```bash
flutter pub get
flutter analyze
flutter test
```

`flutter analyze` should finish with no issues, and `flutter test` should pass, before you open a pull request.

## What to work on

Good first changes:

- A bug in the daily number, the presets, or the month filter
- Clearer empty states, labels, or layout on a small phone
- Tests for plan math or for saving and loading state
- Docs that match the code

Talk about these in an issue before building them:

- A new account system, bank connection, or any network upload of money data
- A new storage format that would discard existing on-device data
- Analytics, crash reporters, or advertising SDKs

Stash is local on purpose. A change that sends income, expenses, or bills off the device needs a written reason, an update to [SECURITY.md](SECURITY.md), and agreement from a maintainer before the code is written.

## How to change the code

- Match the style already in `lib/`. Keep files focused. Plan math stays in `lib/data/plan_math.dart`. Reading and writing saved data stays in `lib/data/store/stash_store.dart`.
- Add or update a test when you change a calculation or the saved JSON shape.
- Do not add comments unless the change is genuinely hard to follow from the code.
- Do not commit signing keys, `android/key.properties`, `*.jks`, `*.keystore`, `.env` files, or a real person's financial data.
- Keep pull requests small enough to review in one sitting. One behavior per pull request is easier to merge.

## Pull requests

1. Create a branch from the latest main branch.
2. Describe what changed and why. Say how you tested it.
3. Include a screenshot or a short screen recording when the change is visible in the app.
4. Expect review. A maintainer may ask for a smaller patch or a test.

## Reports

Use a public issue for bugs and feature ideas. Include the phone or simulator, the OS version, and the steps that show the problem.

Use the private path in [SECURITY.md](SECURITY.md) for anything that could expose someone's saved money data. Do not paste that data into a public issue.

By participating, you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).
