import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:salary_pal/features/home/screens/home_screen.dart';
import 'package:salary_pal/features/system_config/repositories/system_config_repository.dart';
import 'package:salary_pal/services/shared_preferences/system_config_storage.dart';
import 'package:salary_pal/services/shared_preferences/user_storage.dart';
import 'package:salary_pal/widgets/button_ads_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

//Share Preferences
late SharedPreferences sharedPrefs;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Giữ splash lại
  FlutterNativeSplash.preserve(
    widgetsBinding: WidgetsFlutterBinding.ensureInitialized(),
  );
  await EasyLocalization.ensureInitialized();
  sharedPrefs = await SharedPreferences.getInstance();
  await Firebase.initializeApp();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFFF0F1F6), // nền trùng với background
      statusBarIconBrightness: Brightness.dark, // icon màu đen
    ),
  );
  await _initialStorageService();
  await _processUserAndSystemConfigStorages();
  await AdsManager.init();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('vi')],
      path: 'lib/l10n',
      fallbackLocale: const Locale('vi'),
      startLocale: Locale(UserStorage.instance.getUserLanguage()),
      child: const MyApp(),
    ),
  );
}

Future<void> _initialStorageService() async {
  String AD_ID_ANDROID = 'AD_ID_ANDROID';
  String AD_ID_IOS = 'AD_ID_IOS';
  String USER_LOAD_INIT_DATA = 'USER_LOAD_INIT_DATA';

  if (!SystemConfigStorage.instance.isValidStringKey(AD_ID_ANDROID) ||
      !SystemConfigStorage.instance.isValidStringKey(AD_ID_IOS)) {
    await SystemConfigStorage.instance.initialSystemConfigStorage();
  }
  if (!UserStorage.instance.isValidBoolKey(USER_LOAD_INIT_DATA)) {
    await UserStorage.instance.initialUserStorage();
  }
}

Future<void> _processUserAndSystemConfigStorages() async {
  await SystemConfigRepository.instance.processSystemConfig();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      home: const HomeScreen(),
    );
  }
}
