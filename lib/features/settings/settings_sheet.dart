import 'package:flutter/material.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/currency_option.dart';
import 'package:stash/data/store/stash_store.dart';
import 'package:stash/l10n/app_localizations.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton({this.onDark = false, super.key});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final color = onDark ? Colors.white : AppColors.green;
    return TextButton(
      onPressed: () => showSettingsSheet(context, store),
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(store.currency.flag, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 6),
          Text(
            store.currency.code,
            style: TextStyle(fontWeight: FontWeight.w800, color: color),
          ),
        ],
      ),
    );
  }
}

void showSettingsSheet(BuildContext context, StashStore store) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final l10n = AppLocalizations.of(context);
          final language = Localizations.localeOf(context).languageCode;
          final bottom = MediaQuery.viewPaddingOf(context).bottom;
          return SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.82,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                  child: Text(
                    l10n.settings,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(8, 0, 8, 12 + bottom),
                    children: [
                      _Section(l10n.language),
                      _ChoiceTile(
                        flag: '🇬🇧',
                        title: l10n.english,
                        selected: store.locale.languageCode == 'en',
                        onTap: () => store.setLocale(const Locale('en')),
                      ),
                      _ChoiceTile(
                        flag: '🇲🇲',
                        title: l10n.myanmar,
                        selected: store.locale.languageCode == 'my',
                        onTap: () => store.setLocale(const Locale('my')),
                      ),
                      _Section(l10n.currency),
                      for (final option in currencies)
                        _ChoiceTile(
                          flag: option.flag,
                          title: option.nameFor(language),
                          subtitle: option.code,
                          selected: store.currencyCode == option.code,
                          onTap: () => store.setCurrency(option.code),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _Section extends StatelessWidget {
  const _Section(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 6),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          color: AppColors.muted,
        ),
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.flag,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final String flag;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      selected: selected,
      selectedTileColor: AppColors.greenSoft,
      leading: Text(flag, style: const TextStyle(fontSize: 26)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: selected
          ? const Icon(Icons.check_circle, color: AppColors.green)
          : null,
      onTap: onTap,
    );
  }
}
