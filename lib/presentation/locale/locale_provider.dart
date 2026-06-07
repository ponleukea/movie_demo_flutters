// presentation/locale/locale_provider.dart
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = NotifierProvider<LocaleNotifier, String>(
  LocaleNotifier.new,
);

class LocaleNotifier extends Notifier<String> {
  @override
  String build() => 'en';

  void change(String code) {
    FlutterLocalization.instance.translate(code); // tell the package
    state = code;                                  // trigger Riverpod rebuild
  }

  void toggle() => change(state == 'en' ? 'km' : 'en');
}