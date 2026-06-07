import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_demo_app/l10n/app_locale.dart';
import 'package:movie_demo_app/presentation/locale/locale_provider.dart';

class Profile extends ConsumerWidget {
  final FlutterLocalization _localization = FlutterLocalization.instance;
  Profile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => ref.read(localeProvider.notifier).toggle(),
              child: Text(AppLocale.changeLanguage.getString(context)),
            ),
          ],
        ),
      ),
    );
  }
}
