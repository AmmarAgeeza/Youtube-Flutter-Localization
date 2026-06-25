import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../providers/locale_provider.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();
    final currentLocale = localeProvider.locale?.languageCode ?? 'en';

    return PopupMenuButton<String>(
      initialValue: currentLocale,
      onSelected: (locale) {
        context.read<LocaleProvider>().setLocale(locale);
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'en',
          child: Text(l10n.english),
        ),
        PopupMenuItem(
          value: 'ar',
          child: Text(l10n.arabic),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Icon(Icons.language, color: Theme.of(context).colorScheme.onSurface),
            const SizedBox(width: 8),
            Text(
              currentLocale == 'ar' ? l10n.arabic : l10n.english,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, color: Theme.of(context).colorScheme.onSurface),
          ],
        ),
      ),
    );
  }
}
