import 'package:stash/data/models/bucket.dart';
import 'package:stash/l10n/app_localizations.dart';

extension AppCopy on AppLocalizations {
  String fullMonth(int month) {
    return switch (month) {
      1 => monthJanuary,
      2 => monthFebruary,
      3 => monthMarch,
      4 => monthApril,
      5 => monthMay,
      6 => monthJune,
      7 => monthJuly,
      8 => monthAugust,
      9 => monthSeptember,
      10 => monthOctober,
      11 => monthNovember,
      _ => monthDecember,
    };
  }

  String shortMonth(int month) {
    return switch (month) {
      1 => shortJanuary,
      2 => shortFebruary,
      3 => shortMarch,
      4 => shortApril,
      5 => shortMay,
      6 => shortJune,
      7 => shortJuly,
      8 => shortAugust,
      9 => shortSeptember,
      10 => shortOctober,
      11 => shortNovember,
      _ => shortDecember,
    };
  }

  String bucketLabel(Bucket bucket) {
    return switch (bucket) {
      Bucket.mustSpend => bucketMustSpend,
      Bucket.wants => bucketWants,
      Bucket.emergency => bucketEmergency,
      Bucket.debt => bucketDebt,
      Bucket.savings => bucketSavings,
    };
  }

  String bucketDetail(Bucket bucket) {
    return switch (bucket) {
      Bucket.mustSpend => detailMustSpend,
      Bucket.wants => detailWants,
      Bucket.emergency => detailEmergency,
      Bucket.debt => detailDebt,
      Bucket.savings => detailSavings,
    };
  }

  String presetLabel(PlanPreset preset) {
    return switch (preset) {
      PlanPreset.starting => presetStarting,
      PlanPreset.debt => presetDebt,
      PlanPreset.building => presetBuilding,
      PlanPreset.custom => presetCustom,
    };
  }

  String presetStatus(PlanPreset preset) {
    return switch (preset) {
      PlanPreset.starting => statusStarting,
      PlanPreset.debt => statusDebt,
      PlanPreset.building => statusBuilding,
      PlanPreset.custom => statusCustom,
    };
  }

  String categoryLabel(String name) {
    return switch (name) {
      'Food' => catFood,
      'Transport' => catTransport,
      'Bills' => catBills,
      'Shopping' => catShopping,
      'Health' => catHealth,
      'Fun' => catFun,
      'Other' => catOther,
      _ => name,
    };
  }
}
