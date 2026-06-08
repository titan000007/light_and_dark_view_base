import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:welcome_boats/utils/app_string.dart';
import 'package:welcome_boats/utils/app_them.dart';
import 'package:welcome_boats/utils/shared_preferences.dart';
import 'package:welcome_boats/utils/theme_service.dart';

import 'app/features/auth/login/login_screen.dart';

SpUtil? sp;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );



  sp = await SpUtil.getInstance();
  SystemChannels.textInput.invokeMethod('TextInput.hide');

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(const RunApp());
  });
}

class RunApp extends StatelessWidget {
  const RunApp({super.key});



  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeService().theme,
      title: AppString.appName.tr,
      home: LoginScreen(),
    );
  }
}
