import 'dart:math';
import 'package:welcome_boats/utils/shared_preferences.dart';
import '../../main.dart';
import 'app_log.dart';


class AppUtils {

  static void logOut() async {
    AppLog.printLog("LogOut");
    sp!.clear();
    sp = await SpUtil.getInstance();
    AppLog.printLog("Access Token ===> ${sp!.getString(SpUtil.accessToken)}");
  }

  static bool checkUserLogin() {
    bool isLoggedIn = sp!.getBool(SpUtil.isLoggedIn) ?? false;
    return isLoggedIn;
  }

  // General

  static String toTitleCase(String value) {
    return "${value[0].toUpperCase()}${value.substring(1).toLowerCase()}";
  }

  static int randomNumber() {
    var rng = Random();
    return rng.nextInt(90000000);
  }

  // Date Formatters
  //
  // static String convertDateYYYYMMDD(DateTime date) {
  //   final DateFormat formatter = DateFormat('yyyy-MM-dd');
  //   return formatter.format(date);
  // }
  //
  // /// Convert API date string into dd MMM yyyy format
  // static String formatDateDMY(String dateString) {
  //   try {
  //     final date = DateTime.parse(dateString);
  //     return DateFormat('dd MMM yyy').format(date);
  //   } catch (e) {
  //     return "";
  //   }
  // }
  //
  // /// Convert API UTC date string into "dd MMM yyyy at hh:mm a" (local time)
  // static String formatDateTimeLocal(String dateString) {
  //   try {
  //     final utcDate = DateTime.parse(dateString);
  //     final localDate = utcDate.toLocal();
  //     return DateFormat('dd MMM yyyy \'at\' hh:mm a').format(localDate);
  //   } catch (e) {
  //     return "";
  //   }
  // }
  //
  // /// Convert API date string into dd/MM/yyyy format
  // static String formatDateDMYSecond(String dateString) {
  //   try {
  //     final date = DateTime.parse(dateString);
  //     return DateFormat('dd/MM/yyyy').format(date);
  //   } catch (e) {
  //     return "";
  //   }
  // }
  //
  // static Color healthColor(int score) {
  //   if (score >= 80) return const Color(0xff3E6B41);
  //   if (score >= 50) return const Color(0xFFFFD740);
  //   return const Color(0xFFFF5252);
  // }

}