# Security policy

Stash is an on-device cash app. The security model is small on purpose: your plan, expenses, and bills are written to local storage on the phone, and the app does not send them anywhere.

## What Stash does with data

| Data | Where it lives | When it is written |
| --- | --- | --- |
| Payday plan (income and five percentages) | On-device preferences | When you edit income or a share |
| Expenses | On-device preferences | When you add, remove, or restore one |
| Bills | On-device preferences | When you add, remove, or restore one |

All three sit in a single JSON string stored by `shared_preferences` under the key `stash.state.v1`. On iOS that is the app's `UserDefaults`. On Android it is the app's `SharedPreferences` file. Both live in the app sandbox.

There is no Stash account, no Stash server, and no background job that copies this data off the phone. The app does not include analytics.

## What this does not protect against

Local storage is not a bank vault.

- The app does not encrypt the JSON before saving it. Anyone who can read the app sandbox can read the file. That includes a person with an unlocked phone, a forensic copy of the device, or a backup that the operating system made.
- iOS and Android backups can include app data. If the phone is set to back up to iCloud, Google, or a computer, a copy of Stash data may be in that backup. Stash does not create that copy itself.
- A modified operating system, or another app with the same sandbox access, is outside what Stash can prevent.
- Uninstalling Stash deletes the sandbox copy. It does not delete an older operating-system backup.

The practical protection is the phone lock and the operating system's app sandbox.

## Supported versions

Security fixes apply to the current code on the default branch. There are no older packaged releases to patch yet.

## Reporting a vulnerability

Please report privately. Do not open a public issue, and do not include someone else's income, expenses, or bills in any report.

Email the maintainer at **myminebackup@gmail.com**. If this repository is on GitHub, you can also use **Security → Advisories → Report a vulnerability**.

Include:

- What you found
- The app version or commit
- The platform (iOS or Android) and OS version
- Steps to reproduce
- Whether any saved data can be read by another app or sent off the device

A maintainer will acknowledge a report within 7 days and will follow up with an assessment. Please give the project a reasonable time to fix the issue before writing about it in public.

## Out of scope

- A lost or unlocked phone
- Malware that already has full access to the device
- The operating system's own backup of app data, unless Stash is copying data into that backup on its own
- Third-party Flutter or plugin bugs that do not affect Stash's saved money data
