
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = NotifierProvider<LocaleNotifier, String>(
  LocaleNotifier.new,
);

class LocaleNotifier extends Notifier<String> {
  @override
  String build() => 'en';

  void change(String code) {
    FlutterLocalization.instance.translate(code);
    state = code;
  }

  void toggle() => change(state == 'en' ? 'km' : 'en');
}
