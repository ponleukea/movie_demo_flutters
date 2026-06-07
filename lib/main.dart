import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_demo_app/config/router.dart';
import 'package:movie_demo_app/presentation/locale/locale_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localization = FlutterLocalization.instance;
  await localization.ensureInitialized();
  localization.init(
    initLanguageCode: 'en',
    source: LocalizationSource.jsonAsset,
    jsonLocales: const [
      JsonLocale('en', 'assets/i18n/en.json'),
      JsonLocale('km', 'assets/i18n/km.json'),
    ],
  );
  runApp(const ProviderScope(child: MovieApp()));
}

class MovieApp extends ConsumerStatefulWidget {
  const MovieApp({super.key});

  @override
  ConsumerState<MovieApp> createState() => _MovieAppState();
}

class _MovieAppState extends ConsumerState<MovieApp> {
  // final _localization = FlutterLocalization.instance;

  // @override
  // void initState() {
  //   super.initState();
  //   _localization.init(
  //     mapLocales: const [
  //       MapLocale('en', AppLocale.EN),
  //       MapLocale('km', AppLocale.KM),
  //     ],
  //     initLanguageCode: 'en',
  //     source: LocalizationSource.map,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    ref.watch(localeProvider);
    final localization = FlutterLocalization.instance;

    return MaterialApp.router(
      title: 'Movie App',
      theme: ThemeData(),
      darkTheme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      supportedLocales: localization.supportedLocales,
      localizationsDelegates: localization.localizationsDelegates,
      routerConfig: appRouter,
    );
  }
}
