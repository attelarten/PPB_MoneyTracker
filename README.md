# Money Tracker (Flutter)

Personal finance tracker built from the Money Tracker PRD v1.0.
Flutter + Dart, Material 3, SQLite (`sqflite`, database `money_tracker.db`, table `transactions`).

## Setup

This archive contains `lib/`, `test/` and `pubspec.yaml`. Generate the Android
platform folders once, without overwriting these files:

```bash
cd money_tracker
flutter create . --platforms=android --project-name money_tracker
flutter pub get
flutter run            # run on emulator / device
flutter test           # unit tests (TC-08 etc.)
flutter build apk      # APK deliverable
```

## Structure

```
lib/
  main.dart                       MaterialApp, theme (blue / white / light grey, Roboto, M3)
  models/transaction_model.dart   Transaction entity + categories
  database/database_helper.dart   SQLite open/create
  repositories/                   CRUD + FinancialSummary (balance = income - expense)
  pages/                          Dashboard, Add/Edit, List, Summary
  widgets/                        SummaryCard, TransactionTile (reusable)
  utils/formatters.dart           Rupiah/date formatting, income/expense colors
```

## PRD coverage

FR-01 Dashboard, FR-02 Add (validation), FR-03 List (ListView.builder, green/red),
FR-04 Edit (pre-filled form), FR-05 Delete (confirm dialog), FR-06 Summary
(incl. per-category breakdown). Data persists locally between launches.
