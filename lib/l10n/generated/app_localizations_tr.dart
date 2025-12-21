// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get loginTitle => 'Giriş Yap';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get usernameLabel => 'Kullanıcı Adı';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get loginButton => 'Giriş Yap';

  @override
  String get registerButton => 'Kayıt Ol';

  @override
  String get dontHaveAccount => 'Hesabınız yok mu?';

  @override
  String get welcomeMessage => 'Book Mobile\'a Hoşgeldiniz';

  @override
  String get usernameRequired => 'Lütfen kullanıcı adı giriniz';

  @override
  String get passwordRequired => 'Lütfen şifre giriniz';

  @override
  String get passwordLengthError => 'Şifre en az 6 karakter olmalı';
}
