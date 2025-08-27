
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {
  showErrorMessage(BuildContext context, String title, String message, {Color? color}) {
    snackBarMessage(
      navigatorKey.currentContext ?? context,
      title,
      message,
      color ?? AppColors.redColor,
      Icons.error_outline,
    );
  }

  void showSuccessMessage(BuildContext context, String title, String message) {
    snackBarMessage(
      navigatorKey.currentContext ?? context,
      title,
      message,
      AppColors.greenColor,
      Icons.check_circle,
    );
  }


  toastMessage({required String message, required Color? backgroundColor}) {
    if(!kIsWeb)
      Fluttertoast.cancel();
    return Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 3,
      textColor: Colors.white,
      fontAsset: 'assets/fonts/Poppins-Regular.ttf',
      backgroundColor: backgroundColor,
      fontSize: 16.0,
    );
  }

  snackBarMessage(BuildContext context, String? title, String? message, Color? bgColor, IconData? icon) {
    ScaffoldMessenger.of(context).clearSnackBars();
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 4),
      dismissDirection: DismissDirection.horizontal,
      content: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.whiteColor,
              size: 30,
            ),
            const SizedBox(
              width: 20,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  textWidget(title: title, fontSize: 17, color: AppColors.whiteColor, fontWeight: FontWeight.w600),
                  const SizedBox(
                    height: 5,
                  ),
                  textWidget(title: message, maxLines: 5, fontSize: 15, color: AppColors.whiteColor, fontWeight: FontWeight.normal),
                ],
              ),
            )
          ],
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
    ));
  }

  void showInfoMessage(BuildContext context, String title, String message) {
    Utils().snackBarMessage(
      navigatorKey.currentContext ?? context,
      title,
      message,
      AppColors.secondaryColor,
      Icons.info_outline,
    );
  }


  String capitalizeFirstLetter(String input) {
    if (input.isEmpty) {
      return input;
    }
    return input[0].toUpperCase() + input.substring(1);
  }

  Future<String> datePicker({required BuildContext context, required DateTime firstDate, required DateTime lastDate}) async {
    DateTime selectedDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      locale: context.locale,
      initialDate: selectedDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
    }
    String formattedDate = formatDate(selectedDate);
    return formattedDate;
  }

  String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  String getDate({required DateTime dateTime}) {
    return DateFormat("yyyy-MM-dd").format(dateTime);
  }

  DateTime parseTimeString(String timeString) {
    List<String> parts = timeString.split(' ');
    List<String> timeParts = parts[0].split(':');
    int hours = int.parse(timeParts[0]);
    int minutes = int.parse(timeParts[1]);
    if (parts[1] == 'PM' && hours != 12) {
      hours += 12;
    } else if (parts[1] == 'AM' && hours == 12) {
      hours = 0;
    }
    return DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, hours, minutes);
  }

  copyToClipboard({required String text, required BuildContext context}) {
    final copyValue = ClipboardData(text: text);
    Clipboard.setData(copyValue);
    Utils().toastMessage(message: "Successfully copied to the clipboard", backgroundColor: AppColors.secondaryColor);
  }


  static void copyToClipboard2({required String text, required BuildContext context}) {
    final copyValue = ClipboardData(text: text);
    Clipboard.setData(copyValue);

  }
  Future shareToSocial({required String message}) async {
    await Share.share(message);
  }

  bool isEmailValid(String email) {
    final regex = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
    return regex.hasMatch(email);
  }

  static void launchUrlUtils(String url) async {
    if (url.isEmpty) return;
    var uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  static void launchUrlINAppBrowser(String url) async {
    if (url.isEmpty) return;
    var uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
    } else {
      throw 'Could not launch $url';
    }
  }

  static void makingPhoneCall(String mobileNumber, BuildContext context) async {
    var uri = 'tel:$mobileNumber';
    Uri url = Uri.parse(uri);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      if (context.mounted) {
        Utils().showErrorMessage(context, "Oops..! Error", 'Unable To Call Please Try Again Later ☹️');
      }
    }
  }

  static void sendMail(String emailId, BuildContext context) async {
    var url = Uri.parse("mailto:$emailId");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      if (context.mounted) {
        Utils().showErrorMessage(context, "Oops..! Error", 'Unable To Send Email ☹️');
      }
    }
  }

  static void searchAddressInGoogleMap({required String lat, required String lng, required BuildContext context}) async {
    String url = "http://maps.google.com/maps?q=loc:$lat,$lng";
    var uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        Utils().showErrorMessage(context, "Oops..! Error", 'Unable To Search Address ☹️');
      }
    }
  }

  static const String youtubeRegex = r'^((?:https?:)?\/\/)?((?:www|m)\.)?((?:youtube(-nocookie)?\.com|youtu.be))(\/(?:[\w\-]+\?v=|embed\/|v\/)?)([\w\-]+)(\S+)?$';

  static bool validateYouTubeVideoURL({required String url}) {
    final RegExp pattern = RegExp(youtubeRegex);
    final bool match = pattern.hasMatch(url);
    return match;
  }

  static bool isValidEmail(String email) {
    String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(emailPattern);
    return regex.hasMatch(email);
  }

  static Future<bool> checkInternet() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult.first == ConnectivityResult.mobile || connectivityResult.first == ConnectivityResult.wifi;
  }
}

extension YoutubeIDExtension on String {
  String? get youtubeID {
    const pattern = r"((?<=(v|V)/)|(?<=be/)|(?<=(\?|&amp;)v=)|(?<=embed/)|(?<=shorts/))([\w-]+)";
    final regex = RegExp(pattern, caseSensitive: false);
    final match = regex.firstMatch(this);
    return match?.group(0);
  }
}
