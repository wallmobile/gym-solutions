import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:readmore/readmore.dart';
import 'package:roundcheckbox/roundcheckbox.dart';
import 'package:searchable_listview/searchable_listview.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../main_common.dart';
import '../view/dashboard/new_workout/widgets/push_up_tile.dart';
import '../view/widgets/full_screen_image_view_widget.dart';
import '../view/widgets/shimmer_widgets/container_shimmer_widget.dart';

void navigateToScreen(context, page) {
  Navigator.push(context, createTransition(page));
}

void navigateBottomToTop(context, page) {
  Navigator.push(context, AnimatedRoute(page));
}

Route createTransition(page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset(0.0, 0.0);
      const curve = Curves.easeInOut;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      var offsetAnimation = animation.drive(tween);

      return SlideTransition(
        position: offsetAnimation,
        child: child,
      );
    },
  );
}

class AnimatedRoute extends PageRouteBuilder {
  final Widget widget;

  AnimatedRoute(this.widget)
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => widget,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var begin = Offset(0.0, 1.0);
            var end = Offset.zero;
            var tween = Tween(begin: begin, end: end);
            var offsetAnimation = animation.drive(tween);
            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
        );
}

void navigateToPreviousScreen(context) {
  Navigator.pop(context);
}

void navigateToPushAndRemoveUntilScreen(context, page) {
  Navigator.pushAndRemoveUntil(context, createTransition(page), (route) => false);
}

void navigatePopUntilScreen(context, page) {
  Navigator.pushAndRemoveUntil(context, createTransition(page), (route) => route.isFirst);
}

void nextScreenReplace(context, page) {
  Navigator.pushReplacement(context, createTransition(page));
}

bool isLightMode(BuildContext context) {
  return Theme.of(context).brightness == Brightness.light;
}

Color getTextColor(BuildContext context) {
  final isLight = Theme.of(context).brightness == Brightness.light;
  return isLight ? AppColors.blackColor : AppColors.whiteColor;
}

double screenWidth(BuildContext context) {
  if (MediaQuery.of(context).size.width > 600) {
    return MediaQuery.of(context).size.width / 3;
  }
  return MediaQuery.of(context).size.width;
}

double screenHeight(BuildContext context) {
  if (MediaQuery.of(context).size.width > 600) {
    return MediaQuery.of(context).size.width / 3;
  }
  return MediaQuery.of(context).size.width;
}

double screenOriginalHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

double platFormHeight(BuildContext context, double height) {
  if (PlatformUtils.isMobile) {
    return MediaQuery.of(context).size.height * height;
  }
  return MediaQuery.of(context).size.width;
}

Widget textWidget({
  required String? title,
  required double? fontSize,
  Color? color,
  FontWeight? fontWeight,
  TextOverflow? overflow,
  int? maxLines,
  TextAlign? textAlign,
  double? letterSpacing = 0,
  TextDecoration? decoration,
}) {
  return Text(title!,
      overflow: overflow,
      maxLines: maxLines,
      textAlign: textAlign,
      style: textStyle(
        color: color ?? AppColors.instance.textColor,
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight,
      ).copyWith(
        overflow: overflow,
        letterSpacing: letterSpacing!,
        decoration: decoration,
      ));
}

TextStyle textStyleWidget(
  double? fontSize,
  Color? textColor,
  FontWeight? fontWeight,
) {
  return textStyle(
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight,
    color: textColor ?? AppColors.instance.textColor,
  );
}

TextStyle textStyle({double? fontSize, Color? color, FontWeight? fontWeight}) {
  return GoogleFonts.poppins(
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight ?? FontWeight.normal,
    color: color ?? AppColors.instance.textColor,
  );
}

TextStyle timerStyle({double? fontSize, Color? color, FontWeight? fontWeight}) {
  return TextStyle(
    fontFamily: 'DigitalMono',
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight ?? FontWeight.normal,
    color: color ?? AppColors.instance.textColor,
  );
}

Widget svgWidget({
  required String svgImagePath,
  required BuildContext context,
}) {
  return SvgPicture.asset(
    svgImagePath,
    colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
  );
}

Widget textFormFieldWidget({
  BuildContext? context,
  String? hintText,
  String? labelText,
  Icon? icon,
  Color? color,
  double? fontSize,
  bool? autoFocus = false,
  int? maxLines = 1,
  bool? readOnly = false,
  bool? obscureText = false,
  TextEditingController? textEditingController,
  List<TextInputFormatter>? inputFormatters,
  TextInputType? keyboardType,
  String? initialValue,
  int? maxLength,
  InputBorder? border,
  Widget? prefixWidget,
  Color? prefixTextColor,
  Widget? suffixWidget,
  String? suffixText,
  FormFieldValidator<String>? validator,
  void Function(String)? onChanged,
  void Function()? onTapped,
}) {
  return TextFormField(
    autofocus: autoFocus!,
    readOnly: readOnly!,
    obscureText: obscureText!,
    controller: textEditingController,
    validator: validator,
    initialValue: initialValue,
    cursorColor: isLightMode(context!) ? AppColors.primaryLightColor : AppColors.whiteColor,
    maxLines: maxLines,
    maxLength: maxLength,
    style: textStyle(color: color, fontSize: fontSize ?? 14),
    keyboardType: keyboardType,
    inputFormatters: inputFormatters,
    onChanged: onChanged,
    onTap: onTapped,
    decoration: InputDecoration(
        filled: true,
        fillColor: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
        counterText: "",
        border: border,
        enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: isLightMode(context) ? AppColors.greyBlurColor : AppColors.primaryDarkColor)),
        focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.primaryDarkColor)),
        contentPadding: const EdgeInsets.symmetric(vertical: 5),
        hintText: hintText,
        hintStyle: textStyle(
          color: AppColors.hintLabelTextColor,
          fontSize: screenWidth(context) * 0.033,
        ),
        labelStyle: textStyle(
          color: AppColors.hintLabelTextColor,
          fontSize: screenWidth(context) * 0.033,
        ),
        prefixIcon: prefixWidget,
        prefixStyle: textStyle(color: prefixTextColor),
        suffixIcon: suffixWidget,
        labelText: labelText,
        suffixText: suffixText),
  );
}

Widget textFormFieldBorderWidget({
  required BuildContext context,
  AutovalidateMode? autoValidateMode,
  String? hintText,
  String? labelText,
  Icon? icon,
  double? fontSize,
  bool? autoFocus = false,
  int? maxLines = 1,
  bool? readOnly = false,
  bool? obscureText = false,
  TextEditingController? textEditingController,
  List<TextInputFormatter>? inputFormatters,
  TextInputType? keyboardType,
  String? initialValue,
  int? maxLength,
  InputBorder? border,
  Widget? prefixWidget,
  Widget? suffixWidget,
  String? suffixText,
  FocusNode? focusNode,
  FormFieldValidator<String>? validator,
  void Function(String)? onChanged,
  void Function()? onTapped,
}) {
  return TextFormField(
    autovalidateMode: autoValidateMode,
    focusNode: focusNode,
    autofocus: autoFocus!,
    readOnly: readOnly!,
    obscureText: obscureText!,
    controller: textEditingController,
    validator: validator,
    initialValue: initialValue,
    cursorColor: Theme.of(context).textTheme.labelMedium?.color,
    maxLines: maxLines,
    maxLength: maxLength,
    style: textStyle(color: Theme.of(context).textTheme.labelMedium?.color, fontSize: fontSize),
    keyboardType: keyboardType,
    inputFormatters: inputFormatters,
    onChanged: onChanged,
    onTap: onTapped,
    decoration: InputDecoration(
        alignLabelWithHint: true,
        filled: true,
        fillColor: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(
              width: 1,
              color: isLightMode(context) ? AppColors.textFormFieldBorderColor : AppColors.secondaryDarkColor,
            )),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: isLightMode(context) ? AppColors.textFormFieldBorderColor : AppColors.whiteColor),
        ),
        counterText: "",
        border: border,
        hintText: hintText,
        hintStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033),
        labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
        prefixIcon: prefixWidget,
        contentPadding: const EdgeInsets.all(8),
        prefixStyle: textStyle(color: Theme.of(context).primaryColor),
        suffixIcon: suffixWidget,
        labelText: labelText,
        suffixText: suffixText),
  );
}

Widget smartTextFields({TextEditingController? textEditingController, String? text, bool? convertible, String? defaultAdditionalUnit, required String prefixImg, BuildContext? context}) {
  return TextFormField(
    controller: textEditingController,
    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
    keyboardType: numberKeyboard,
    cursorColor: Theme.of(context!).textTheme.labelMedium?.color,
    style: textStyle(color: Theme.of(context).textTheme.labelMedium?.color, fontSize: screenWidth(context) * 0.037),
    decoration: InputDecoration(
      alignLabelWithHint: true,
      filled: true,
      fillColor: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(
            width: 1,
            color: isLightMode(context) ? AppColors.textFormFieldBorderColor : AppColors.secondaryDarkColor,
          )),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: BorderSide(color: isLightMode(context) ? AppColors.textFormFieldBorderColor : AppColors.whiteColor),
      ),
      contentPadding: EdgeInsets.zero,
      hintText: convertible! ? "Enter ${text!} in ${defaultAdditionalUnit!}" : "Enter ${text!}",
      labelText: convertible ? "$text in ${defaultAdditionalUnit!}" : text,
      counterText: "",
      hintStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033),
      labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033),
      prefixStyle: textStyle(color: Theme.of(context).primaryColor),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(right: 6, top: 13, bottom: 13, left: 6),
        child: Image.asset(prefixImg, width: 0, height: 0),
      ),
      // prefixIcon:  Icon(Icons.height),
    ),
  );
}

Widget customElevatedButtonIcon({
  String? label,
  double? fontSize,
  Color? backgroundColor,
  RoundedRectangleBorder? shape,
  Color? textColor,
  FontWeight? fontWeight,
  IconData? icon,
  Color? iconColor,
  double? iconSize,
  required BuildContext context,
  void Function()? onPressed,
}) {
  return ElevatedButton.icon(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? AppColors.primaryLightColor,
      shape: shape,
    ),
    icon: Icon(
      icon,
      color: iconColor ?? AppColors.whiteColor,
      size: iconSize,
    ),
    label: Text(
      label!,
      style: textStyleWidget(fontSize, textColor ?? AppColors.whiteColor, fontWeight),
    ),
  );
}

PreferredSizeWidget appBarWidget({
  required BuildContext context,
  IconData? icon,
  required double? elevation,
  bool centerTitle = false,
  required void Function() onPressed,
  List<Widget>? actions,
  Widget? mainWidget,
}) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: isLightMode(context) ? AppColors.whiteColor : AppColors.primaryDarkColor,
    elevation: elevation,
    leading: IconButton(
      icon: Icon(icon, color: AppColors.instance.antiScaffoldColor),
      onPressed: onPressed,
    ),
    centerTitle: centerTitle,
    title: mainWidget,
    actions: actions,
  );
}

Widget customSearchableList<T>(
  BuildContext context,
  double? fontSize,
  String? labelText,
  String? hintText, {
  List<T>? initialList,
  void Function(T)? onTap,
  List<T> Function(String)? filter,
  TextEditingController? searchTextController,
  Widget Function(T)? itemBuilder,
  String? emptyWidgetText,
}) {
  return SearchableList<T>(
    keyboardAction: TextInputAction.done,
    displayClearIcon: true,
    defaultSuffixIconColor: isLightMode(context) ? AppColors.whiteColor : AppColors.primaryDarkColor,
    initialList: initialList!,
    itemBuilder: itemBuilder,
    filter: (value) => filter!(value.toLowerCase().trim()),
    emptyWidget: textWidget(
      title: emptyWidgetText ?? AppString.noDataFound,
      fontSize: fontSize,
    ),
    searchTextController: searchTextController,
    cursorColor: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor,
    inputDecoration: InputDecoration(
      filled: true,
      fillColor: isLightMode(context) ? AppColors.whiteColor : AppColors.primaryDarkColor,
      labelText: labelText,
      hintText: hintText,
      hintStyle: textStyle(color: Colors.grey),
      labelStyle: textStyle(color: Colors.grey),
      contentPadding: EdgeInsets.zero,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(50),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: isLightMode(context) ? AppColors.subtitleHintLabelColor : AppColors.secondaryDarkColor,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.secondaryDarkColor,
        ),
        borderRadius: BorderRadius.circular(50),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColors.greyColor,
        ),
        borderRadius: BorderRadius.circular(50),
      ),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 2, bottom: 0),
        child: Icon(Icons.search_rounded, color: isLightMode(context) ? AppColors.greyColor : AppColors.subtitleHintLabelColor),
      ),
    ),
  );
}

Widget fitnessCenterTile(
  BuildContext context,
  String assetImage,
  String fitnessCenterName,
  String fitnessCenterAddress,
  double? fitnessCenterNameFontSize,
  double? fitnessCenterAddressFontSize,
  double? fitnessCenterNameWidth,
  double? fitnessCenterAddressWidth,
) {
  return Card(
    color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: isLightMode(context) ? AppColors.greenBorderColor : AppColors.blueHoverColor),
    ),
    elevation: 0,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primaryLightColor,
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: AppColors.whiteColor,
                    child: CachedNetworkImage(
                        imageUrl: assetImage,
                        width: 60,
                        progressIndicatorBuilder: (context, url, downloadProgress) {
                          return ContainerDeskTopShimmerWidget(widthRatio: MediaQuery.of(context).size.width * 0.04, heightRatio: MediaQuery.of(context).size.width * 0.12);
                        },
                        errorWidget: (context, url, error) => Icon(
                              Icons.nearby_error_outlined,
                              color: AppColors.primaryLightColor,
                            )),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  kIsWeb
                      ? textWidget(title: fitnessCenterName, maxLines: 2, fontSize: 14, color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor, fontWeight: FontWeight.w600)
                      : readMoreText(fitnessCenterNameFontSize!, fitnessCenterName, 5, isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor, fitnessCenterNameWidth!, FontWeight.w600),
                  kIsWeb
                      ? textWidget(title: fitnessCenterAddress, maxLines: 2, fontSize: 14, color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor, fontWeight: FontWeight.w600)
                      : readMoreText(fitnessCenterAddressFontSize!, fitnessCenterAddress, 5, isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor, fitnessCenterAddressWidth!, FontWeight.w400),
                ],
              )
            ],
          ),
        ],
      ),
    ),
  );
}

Widget readMoreText(
  double width,
  String text,
  int lines,
  Color? color,
  double fontSize,
  FontWeight fontWeight,
) {
  return SizedBox(
    width: width,
    child: ReadMoreText(
      text,
      trimLines: lines,
      style: textStyle(color: color, fontSize: fontSize, fontWeight: FontWeight.w600),
      colorClickableText: AppColors.primaryLightColor,
      trimMode: TrimMode.Line,
      trimCollapsedText: AppString.readMore,
      trimExpandedText: AppString.readLess,
    ),
  );
}

Widget customReadMoreText({
  required String text,
  String? trimCollapsedText = AppString.readMore,
  String? trimExpandedText = AppString.readLess,
  required int trimLines,
  Color? color,
  required double fontSize,
  FontWeight? fontWeight,
  TextStyle? moreStyle,
  TextStyle? lessStyle,
}) {
  return ReadMoreText(
    text,
    trimCollapsedText: trimCollapsedText!,
    trimExpandedText: trimExpandedText!,
    trimLines: trimLines,
    style: textStyle(fontSize: fontSize, fontWeight: fontWeight, color: color),
    moreStyle: moreStyle ?? textStyle(color: AppColors.primaryLightColor),
    lessStyle: lessStyle ?? textStyle(color: AppColors.primaryLightColor),
    trimMode: TrimMode.Line,
  );
}

Future cupertinoDialogWidget({required String title, required String description, required IconData icon, required double screenWidth, required void Function() onYesTap, required void Function() onNoTap, required String noTapTitle, required String yesTapTitle, required BuildContext context}) {
  return showCupertinoDialog(
    context: context,
    barrierDismissible: true,
    builder: (ctx) => CupertinoAlertDialog(
      title: Column(
        children: [FaIcon(icon, size: 50, color: AppColors.primaryLightColor), const SizedBox(height: 15), textWidget(title: title, fontSize: screenWidth * 0.041, fontWeight: FontWeight.w600), const SizedBox(height: 3)],
      ),
      content: SingleChildScrollView(
        // height: heightOfDialog,
        child: Column(
          children: [textWidget(title: description, fontSize: screenWidth * 0.037, textAlign: TextAlign.center, overflow: TextOverflow.fade, fontWeight: FontWeight.w400)],
        ),
      ),
      actions: [
        CupertinoDialogAction(onPressed: onNoTap, child: textWidget(title: noTapTitle, color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, fontSize: screenWidth * 0.041, fontWeight: FontWeight.w600)),
        CupertinoDialogAction(onPressed: onYesTap, child: textWidget(title: yesTapTitle, color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, fontSize: screenWidth * 0.041, fontWeight: FontWeight.w600)),
      ],
    ),
  );
}

Widget cachedNetworkImageWidget({required String imageUrl, required BuildContext context}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(4),
    child: CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.fill,
      width: screenWidth(context),
      placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 300),
      errorWidget: (context, url, error) => Image.asset(AppString.noChallengeImg, fit: BoxFit.fill),
    ),
  );
}

Widget roundCircleProfileWidget({
  required String imageUrl,
  required double width,
  required double height,
  bool navigate = true,
}) {
  return GestureDetector(
    onTap: () {
      if (navigate) {
        navigateToScreen(navigatorKey.currentContext!, FullScreenImageViewWidget(imageUrl: imageUrl));
      }
    },
    child: Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => CircleAvatarShimmerWidget(width: width, height: height),
        errorWidget: (context, url, error) => Image.asset(AppString.noProfileImg),
      ),
    ),
  );
}

// Widget roundCircleProfileWidget({
//   required double radius,
//   required String imageUrl
// }){
//   return ClipOval(
//     child: CircleAvatar(
//       radius:  radius,
//       child:
//       CachedNetworkImage(
//         imageUrl: imageUrl,
//         fit: BoxFit.fill,
//         width: 55,
//         // placeholder: (context, url) => const CircularProgressIndicator(),
//         errorWidget: (context, url, error) => Image.asset(AppString.noProfileImg),
//       ),
//     ),
//   );
// }
Widget customOutLineDropdownWidget({
  required BuildContext context,
  double? dropDownHeight,
  double? dropDownWidth,
  Color? dropDownBorderColor,
  String? value,
  IconData? leadingIcon,
  void Function(String?)? onChanged,
  List<DropdownMenuItem<String>>? items,
}) {
  return Container(
    height: dropDownHeight!,
    width: dropDownWidth!,
    padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width <= 900 ? MediaQuery.of(context).size.width * 0.03 : 18),
    decoration: BoxDecoration(
      color: isLightMode(context) ? null : AppColors.secondaryDarkColor,
      borderRadius: BorderRadius.circular(3),
      border: Border.all(
        color: dropDownBorderColor!,
        width: 1.0,
      ),
    ),
    child: Row(
      children: [
        Icon(
          leadingIcon,
          size: 18,
        ),
        const SizedBox(width: 3),
        Expanded(
          child: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
            ),
            child: DropdownButton<String>(
              value: value,
              onChanged: onChanged,
              items: items,
              style: textStyle(
                color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                fontWeight: FontWeight.w600,
              ),
              underline: Container(height: 0),
              isExpanded: true,
              iconEnabledColor: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor,
              // iconEnabledColor: isLightMode(context) ? AppColors.secondaryLightColor : AppColors.whiteColor,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget customElevatedButton({
  String? label,
  double? fontSize,
  Color? backgroundColor,
  RoundedRectangleBorder? shape,
  Color? textColor,
  FontWeight? fontWeight,
  void Function()? onPressed,
  required BuildContext context,
  double? letterSpacing = 0,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      shape: shape,
    ),
    child: textWidget(title: label!, fontSize: fontSize, color: isLightMode(context) ? textColor : AppColors.whiteColor, fontWeight: fontWeight, overflow: TextOverflow.ellipsis, letterSpacing: letterSpacing),
  );
}

Widget labelWidget({double? width, EdgeInsetsGeometry? padding, Decoration? decoration, required String? title, double? fontSize, Color? color, FontWeight? fontWeight}) {
  return Container(
    width: width,
    padding: padding,
    decoration: decoration,
    child: Center(
      child: textWidget(
        title: title,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    ),
  );
}

Widget customBottomSheetWidget({
  required String title,
  hintText,
  suffixText,
  IconData? prefixIcon,
  Color? prefixIconColor,
  TextInputType? keyboardType,
  List<TextInputFormatter>? inputFormatters,
  required TextEditingController targetController,
  required void Function() onSubmit,
}) {
  return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (context, scrollController) => SingleChildScrollView(
            controller: scrollController,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  alignment: AlignmentDirectional.topCenter,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                        top: 13,
                        child: Container(
                          width: 90,
                          height: 6,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: const Color(0xffb2b2b2)),
                        )),
                    Column(
                      children: [
                        const SizedBox(
                          height: 27,
                        ),
                        Text(title,
                            style: textStyle(
                              fontSize: screenWidth(context) * 0.043,
                              fontWeight: FontWeight.w600,
                            )),
                        const Divider(),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textFormFieldWidget(
                        context: context,
                        hintText: null,
                        labelText: hintText,
                        icon: null,
                        color: null,
                        fontSize: screenWidth(context) * 0.042,
                        autoFocus: true,
                        textEditingController: targetController,
                        inputFormatters: inputFormatters,
                        keyboardType: keyboardType,
                        initialValue: null,
                        maxLines: 1,
                        maxLength: null,
                        readOnly: false,
                        obscureText: false,
                        border: OutlineInputBorder(
                            borderSide: BorderSide(
                          color: AppColors.hintLabelTextColor,
                        )),
                        prefixWidget: Icon(prefixIcon, color: prefixIconColor),
                        prefixTextColor: Theme.of(context).primaryColor,
                        suffixWidget: null,
                        suffixText: suffixText,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please $hintText';
                          }
                          return null;
                        },
                        onChanged: (String value) {},
                        onTapped: () {},
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                                height: 45,
                                child: customElevatedButton(
                                    label: "Cancel",
                                    backgroundColor: AppColors.redColor,
                                    textColor: null,
                                    fontWeight: FontWeight.w600,
                                    context: context,
                                    onPressed: () {
                                      navigateToPreviousScreen(context);
                                    })),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Expanded(child: SizedBox(height: 45, child: customElevatedButton(label: "Submit", context: context, backgroundColor: AppColors.secondaryColor, fontWeight: FontWeight.w600, onPressed: onSubmit))),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ));
}

Widget loadingWidgetMaker({double? height}) {
  return Center(
      child: Lottie.asset(
    AppString.loadingAnimation,
    height: height,
    repeat: true,
    reverse: true,
    animate: true,
  ));
}

Widget animationWidget({
  required String animatePath,
  required double height,
}) {
  return Lottie.asset(
    animatePath,
    height: height,
    repeat: true,
    reverse: true,
    animate: true,
  );
}

Widget listTileWidget({
  required void Function() onTap,
  required IconData leadingIcon,
  required String title,
  Widget? trailingWidget,
  required BuildContext context,
}) {
  return ListTile(
    onTap: onTap,
    horizontalTitleGap: 0,
    contentPadding: EdgeInsets.zero,
    splashColor: AppColors.primaryLightColor.withValues(alpha: .1),
    leading: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Icon(
        leadingIcon,
        color: isLightMode(context) ? Theme.of(context).primaryColor : AppColors.whiteColor,
      ),
    ),
    title: textWidget(title: title, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.normal, overflow: TextOverflow.ellipsis),
    trailing: trailingWidget,
  );
}

Widget rowTileWidget({
  String? title,
  String? subTitle,
  String? image,
  double? screenWidth,
  double? circleAvatarRadius,
  BuildContext? context,
}) {
  return Row(
    children: [
      CircleAvatar(
        backgroundColor: AppColors.borderColor,
        radius: circleAvatarRadius,
        child: Image.asset(
          image!,
          width: 20,
        ),
      ),
      const SizedBox(width: 8),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textWidget(title: title, fontSize: screenWidth! * 0.035, fontWeight: FontWeight.w600),
          textWidget(title: subTitle, fontSize: screenWidth * 0.037, fontWeight: FontWeight.normal),
        ],
      )
    ],
  );
}

Widget rowContainerWidget({
  required String leadingImg,
  required String title,
  required String subTitle,
  required String unit,
  required BuildContext context,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5),
      border: Border.all(color: AppColors.greyColor.withValues(alpha: 0.4)),
    ),
    child: Row(
      children: [
        SvgPicture.asset(
          leadingImg,
          width: 30,
          placeholderBuilder: (BuildContext context) => const ContainerDeskTopShimmerWidget(widthRatio: 50, heightRatio: 50),
          colorFilter: ColorFilter.mode(
            AppColors.primaryLightColor,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: 10),
        textWidget(title: title, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              textWidget(title: subTitle, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
              const SizedBox(width: 5),
              textWidget(title: unit, fontSize: screenWidth(context) * 0.03, color: AppColors.primaryLightColor, fontWeight: FontWeight.w500),
            ],
          ),
        )
      ],
    ),
  );
}

Widget lineChartWidget<T>({
  required List<T> dataList,
  required double Function(T) getValue,
  required Color? color,
  required Color? accentColor,
}) {
  return LineChart(
    LineChartData(
      titlesData: const FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: true, reservedSize: 25),
        ),
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      maxY: dataList.map((item) => getValue(item).toInt()).reduce((a, b) => a > b ? a : b).toDouble(),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          isCurved: false,
          gradient: LinearGradient(
            colors: [
              color!,
              accentColor!,
            ],
          ),
          barWidth: 2,
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: 0.2),
                accentColor.withValues(alpha: 0.2),
              ],
            ),
          ),
          dotData: const FlDotData(show: false),
          spots: [
            for (int i = 0; i < dataList.length; i++)
              FlSpot(
                i.toDouble(),
                getValue(dataList[i]).toDouble(),
              ),
          ],
        ),
      ],
    ),
  );
}

Widget shimmerContainer({
  double? value = 0.999,
  required double height,
  required BuildContext context,
}) {
  return Container(
    height: height,
    width: screenWidth(context) * value!,
    decoration: BoxDecoration(color: Theme.of(context).primaryColor..withValues(alpha: 0.8), borderRadius: BorderRadius.circular(5)),
  );
}

Widget extendedFloatingButtonWidget({
  required BuildContext context,
  required String label,
  required IconData icon,
  required Color backgroundColor,
  Color? iconColor,
  required void Function() onPressed,
}) {
  return FloatingActionButton.extended(
    onPressed: onPressed,
    label: textWidget(title: label, color: AppColors.whiteColor, fontWeight: FontWeight.w600, fontSize: null),
    icon: Icon(icon, color: iconColor ?? Theme.of(context).textTheme.labelSmall?.color),
    backgroundColor: backgroundColor,
  );
}

Widget buildDropdownFormField<T>({
  required List<DropdownMenuItem<T>> items,
  required T value,
  required Function(T?) onChanged,
  required BuildContext context,
  String? hintText,
  String? labelText,
  Color? color,
  double? fontSize,
  IconData? icon,
}) {
  return Theme(
    data: Theme.of(context).copyWith(
      canvasColor: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
    ),
    child: DropdownButtonFormField<T>(
      items: items,
      itemHeight: 50,
      style: textStyle(color: color, fontSize: fontSize),
      decoration: InputDecoration(
        filled: true,
        fillColor: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
        hintText: hintText,
        labelText: labelText,
        hintStyle: textStyle(fontSize: fontSize, color: AppColors.hintLabelTextColor, fontWeight: FontWeight.normal),
        labelStyle: textStyle(fontSize: fontSize, color: AppColors.hintLabelTextColor, fontWeight: FontWeight.normal),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide.none,
          // BorderSide(color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor),
        ),
        // labelText: "Goal",
        prefixIcon: IconButton(
          icon: Icon(icon),
          onPressed: () {},
        ),
        contentPadding: const EdgeInsets.only(right: 0, left: 10),
      ),
      value: value,
      onChanged: onChanged,
    ),
  );
}

Widget checkBoxQuestion({
  required String question,
  bool? value,
  required dynamic Function(bool?)? onTap,
  required double screenWidth,
  required BuildContext context,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4.0),
    child: Flex(
      direction: Axis.horizontal,
      children: [
        Flexible(
          flex: 26,
          fit: FlexFit.tight,
          child: Text(
            question,
            style: textStyle(
              fontSize: screenWidth * 0.03,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Flexible(
          flex: 4,
          child: Container(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: RoundCheckBox(
                  checkedColor: AppColors.primaryLightColor,
                  size: 24,
                  borderColor: AppColors.primaryLightColor,
                  isChecked: value,
                  onTap: (selected) {
                    onTap?.call(selected);
                  }),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget buildErrorWidget(FlutterErrorDetails details) {
  return Container(
    color: AppColors.whiteColor,
    alignment: Alignment.center,
    child: textWidget(
      title: "Error\n${details.exception}",
      fontSize: 18,
      color: AppColors.secondaryColor,
      textAlign: TextAlign.center,
    ),
  );
}

Widget buildCustomCartesianChart({required List<CartesianSeries> series, required TooltipBehavior tooltipBehavior, required String unit}) {
  return SfCartesianChart(
    selectionType: SelectionType.series,
    enableAxisAnimation: true,
    enableMultiSelection: true,
    borderColor: Colors.transparent,
    plotAreaBorderColor: Colors.transparent,
    plotAreaBackgroundColor: Colors.transparent,
    primaryXAxis: const CategoryAxis(),
    // primaryYAxis: const NumericAxis(),
    enableSideBySideSeriesPlacement: false,
    tooltipBehavior: tooltipBehavior,
    zoomPanBehavior: ZoomPanBehavior(
      enablePanning: false,
      enablePinching: false,
      enableDoubleTapZooming: false,
      enableMouseWheelZooming: false,
      enableSelectionZooming: false,
      selectionRectBorderColor: AppColors.greenColor,
      selectionRectColor: AppColors.greenColor,
    ),
    primaryYAxis: NumericAxis(
      labelFormat: '{value} $unit',
      labelAlignment: LabelAlignment.center,
    ),
    series: series,
  );
}

Widget quickActionCard({
  required String imagePath,
  required String title,
  required BuildContext context,
  required void Function() onTap,
  required void Function() onIconTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        child: ShadowContainer(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
          spreadRadius: .5,
          blurRadius: 4,
          borderRadius: 5,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  child: Image.asset(imagePath, width: 24),
                ),
              ),
              const SizedBox(width: 6),
              textWidget(title: title, fontSize: 16, fontWeight: FontWeight.w600),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: onIconTap,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.instance.shadowColor,
                        child: Icon(
                          Icons.arrow_forward,
                          size: 22,
                          color: AppColors.instance.antiScaffoldColor,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    ),
  );
}

Widget blockWidget({
  required String title,
  required String imagePath,
  required String subTitle,
  required BuildContext context,
}) {
  return Expanded(
    child: Column(
      children: [
        textWidget(title: title, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
        Container(margin: const EdgeInsets.only(top: 7, bottom: 5), padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10), decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: AppColors.greyColor.withValues(alpha: .1)), child: Image.asset(imagePath, width: 30)),
        textWidget(title: subTitle, fontSize: screenWidth(context) * 0.035, fontWeight: FontWeight.w500),
      ],
    ),
  );
}

Widget selectGenderWidget({required String title, required double width, required double height, required bool isSelected, required void Function() onTap, required BuildContext context}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: width,
      // width: isSelected ? width : width - 20,
      height: height,
      decoration: BoxDecoration(color: AppColors.greyBlurColor.withValues(alpha: .2), borderRadius: BorderRadius.circular(30)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          isSelected ? FaIcon(FontAwesomeIcons.userCheck, color: AppColors.primaryLightColor, size: 12) : Container(),
          const SizedBox(width: 5),
          textWidget(title: title, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.w500),
        ],
      ),
    ),
  );
}

Widget tapWidget({
  required String title,
  required String leadingImagePath,
  required bool isSelected,
  required void Function() onTap,
  required BuildContext context,
}) {
  return ListTile(
    onTap: onTap,
    leading: Image.asset(
      leadingImagePath,
      width: 35,
    ),
    title: Text(title),
    trailing: SizedBox(
      width: 50, // Adjust this width as needed
      child: isSelected ? Icon(Icons.check_circle_sharp, color: AppColors.primaryLightColor) : Container(),
    ),
  );
}
