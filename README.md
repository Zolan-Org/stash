# Stash

Stash is a personal cash app. On payday it splits take-home pay into five parts, then answers one question: **what is safe to spend today?**

Income, expenses, and bills stay on the phone. Stash has no account, no server, and no background upload. A change is written to local storage when you edit the plan, log an expense, or save a bill. See [SECURITY.md](SECURITY.md).

## What you can do

- See a daily amount you can still spend, based on the days left in the month.
- Split monthly income into must spend, wants, emergency, debt, and savings.
- Start from a preset, or move a slider. The five shares always add up to 100%.
- Log an expense with an amount, a category, and an optional note.
- Keep a list of bills and see which ones are due within five days.

The app is in English and Myanmar. The default currency is the Myanmar kyat, and Settings lets you switch language and currency. Each currency is shown with its flag.

### Presets

| Situation | Must spend | Wants | Emergency | Debt | Savings |
| --- | ---: | ---: | ---: | ---: | ---: |
| Starting out | 55% | 10% | 15% | 15% | 5% |
| Paying debt | 50% | 15% | 10% | 15% | 10% |
| Building savings | 50% | 20% | 5% | 0% | 25% |

Safe to spend is **must spend + wants**, minus what you have already logged this month, divided by the days left. Emergency, extra debt, and savings are set aside on payday and are not part of the daily number.

If you raise one share, Stash shrinks wants first, then savings, then the other shares, so the total stays at 100%.

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) stable (this app was created with Flutter 3.44 and Dart 3.12)
- iOS 15 or newer for the simulator and App Store builds
- A current Android SDK for Android builds

## Run

```bash
flutter pub get
flutter run
```

Checks:

```bash
flutter analyze
flutter test
```

## Project layout

```
lib/
  main.dart                 app entry, loads local state before the first frame
  app.dart                  theme and root widget
  core/                     colors, formatting, categories
  data/                     plan math, models, and StashStore
  features/                 Home, Plan, Spend, and Bills
  shared/                   widgets used by more than one screen
assets/branding/            app icon
```

`lib/data/plan_math.dart` holds the preset numbers, the slider rebalance, and the daily safe-to-spend calculation. `lib/data/store/stash_store.dart` is the only place that reads and writes saved data.

## Saved on this phone

Stash keeps one JSON document in the platform preferences store (`shared_preferences`), under the key `stash.state.v1`. That document holds:

- the payday plan (income and the five percentages)
- expenses
- bills

The write happens in the same action as the edit. There is no sync job, no account, and no network call for your money data. Uninstalling the app removes it with the app sandbox. A phone backup made by the operating system can still include app data. Details and limits are in [SECURITY.md](SECURITY.md).

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request, and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for how people are expected to work together.

## License

[MIT](LICENSE) © 2026 Min Khant Thar
