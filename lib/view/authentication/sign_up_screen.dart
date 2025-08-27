import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_helper.dart';
import '../../utils/common_widgets.dart';
import '../../utils/utils.dart';
import '../../view_model/authentication/authentication.dart';
import '../dashboard/home/webview_screen.dart';

class SignUpScreen extends StatefulWidget {
  bool unRegisteredFlow;
  final String countryCode;
  SignUpScreen({super.key, required this.unRegisteredFlow, required this.countryCode});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String? countryCode = AppHelper.countryCode;
  String? countryCodeText = AppHelper.countryName;

  @override
  Widget build(BuildContext context) {
    final authentication = context.watch<Authentication>();
    if(authentication.mobileNumberController.text.contains("@")) {
      authentication.signupEmailController.text = authentication.mobileNumberController.text;
      authentication.mobileNumberController.text = "";
      authentication.passwordController.text = "";
      authentication.fullNameController.text = "";
      widget.unRegisteredFlow = false;
    }

    if((RegExp(r'^[A-Za-z_.]+$').hasMatch(authentication.mobileNumberController.text) && !authentication.mobileNumberController.text.contains("@")) || authentication.mobileNumberController.text.contains(" ")) {
      authentication.fullNameController.text = authentication.mobileNumberController.text;
      authentication.mobileNumberController.text = "";
      authentication.signupEmailController.text = "";
      authentication.passwordController.text = "";
      widget.unRegisteredFlow = false;
    }
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.signUp, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                textWidget(title: AppString.fullName, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w500),
                const SizedBox(height: 6),
                textFormFieldBorderWidget(
                    hintText: AppString.enterFullName,
                    textEditingController: authentication.fullNameController,
                    context: context,
                    fontSize: screenWidth(context) * 0.033,
                    prefixWidget: const Icon(Icons.account_circle)),
                const SizedBox(height: 15),
                textWidget(title: AppString.gender, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w500),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 5.0,
                  runSpacing: 5.0,
                  children: [
                    selectGenderWidget(
                        title: AppString.male,
                        width: 100,
                        height: 35,
                        isSelected: authentication.selectedGender == "Male" ? true : false,
                        context: context,
                        onTap: () {
                          authentication.setGenderValue("Male");
                        }),
                    selectGenderWidget(
                        title: AppString.female,
                        width: 100,
                        height: 35,
                        isSelected: authentication.selectedGender == "Female" ? true : false,
                        context: context,
                        onTap: () {
                          authentication.setGenderValue("Female");
                        }),
                    selectGenderWidget(
                        title: AppString.other,
                        width: 100,
                        height: 35,
                        isSelected: authentication.selectedGender == "Other" ? true : false,
                        context: context,
                        onTap: () {
                          authentication.setGenderValue("Other");
                        }),
                  ],
                ),
                const SizedBox(height: 15),
                textWidget(title: AppString.mobileNumber, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w500),
                const SizedBox(height: 6),
                Row(
                  children: [
                    AbsorbPointer(
                      absorbing: widget.unRegisteredFlow,
                      child: CountryCodePicker(
                        onChanged: (code) {
                          countryCode = code.toString();
                          countryCodeText = code.code.toString();
                          authentication.setCountryCodeText(countryCode ?? "", countryCodeText ?? '');
                        },
                        initialSelection: widget.countryCode,
                        dialogBackgroundColor: AppColors.instance.scaffoldBack,
                        textStyle: textStyle(),
                        favorite: AppHelper.countryCodeFavorite,
                        showCountryOnly: false,
                        showOnlyCountryWhenClosed: false,
                        alignLeft: false,
                      ),
                    ),
                    Expanded(
                      child: textFormFieldBorderWidget(
                          context: context,
                          hintText: AppString.enterMobileNumber,
                          fontSize: screenWidth(context) * 0.033,
                          maxLength: authentication.countryCode == "+91" ? 10 : 15,
                          readOnly: widget.unRegisteredFlow,
                          textEditingController: authentication.mobileNumberController,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
                          keyboardType: TextInputType.number,
                          prefixWidget: Icon(Icons.phone, color: AppColors.hintLabelTextColor)),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                if (AppHelper.isDLTOtp == 0)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget(title: AppString.emailAddress, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w500),
                      const SizedBox(height: 6),
                      textFormFieldBorderWidget(
                          hintText: "${AppString.enter} ${AppString.emailAddress}",
                          textEditingController: authentication.signupEmailController,
                          context: context,
                          fontSize: screenWidth(context) * 0.033,
                          prefixWidget: const Icon(Icons.alternate_email)),
                      const SizedBox(height: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //const SizedBox(height: 15),
                          textWidget(title: AppString.enterPassword, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w500),
                          const SizedBox(height: 4),
                          textFormFieldBorderWidget(
                              context: context,
                              hintText: AppString.enterPassword,
                              fontSize: screenWidth(context) * 0.033,
                              textEditingController: authentication.signupPasswordController,
                              focusNode: authentication.signupPasswordFocusNode,
                              keyboardType: TextInputType.text,
                              obscureText: !authentication.signupPasswordVisible,
                              suffixWidget: IconButton(
                                onPressed: () {
                                  authentication.setSignupPasswordVisible(!authentication.signupPasswordVisible);
                                },
                                icon: Icon(
                                  authentication.signupPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  color: AppColors.hintLabelTextColor,
                                ),
                              )),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 15),
                          textWidget(title: AppString.confirmYourPassword, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w500),
                          const SizedBox(height: 4),
                          textFormFieldBorderWidget(
                              context: context,
                              hintText: "${AppString.enter} ${AppString.confirmYourPassword}",
                              fontSize: screenWidth(context) * 0.033,
                              textEditingController: authentication.signupConfirmPasswordController,
                              focusNode: authentication.signupConfirmPasswordFocusNode,
                              keyboardType: TextInputType.text,
                              obscureText: !authentication.signupConfirmPasswordVisible,
                              suffixWidget: IconButton(
                                onPressed: () {
                                  authentication.setSignupConfirmPasswordVisible(!authentication.signupConfirmPasswordVisible);
                                },
                                icon: Icon(
                                  authentication.signupConfirmPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  color: AppColors.hintLabelTextColor,
                                ),
                              )),
                        ],
                      ),
                      const SizedBox(height: 15),
                    ],
                  ),
      
                textWidget(title: AppString.referenceCode, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w500),
                const SizedBox(height: 6),
                textFormFieldBorderWidget(
                    context: context,
                    hintText: AppString.enterReferenceCode,
                    fontSize: screenWidth(context) * 0.033,
                    textEditingController: authentication.referenceCodeController,
                    keyboardType: TextInputType.text,
                    prefixWidget: Icon(Icons.message_outlined, color: AppColors.hintLabelTextColor)),
                const SizedBox(height: 16),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     Expanded(
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.end,
                //           children: [
                //             GestureDetector(
                //                 onTap: () {
                //                   authentication.fitnessCenterInfoModel!.getReferalCodeURL!.startsWith("https://")
                //                       ? Utils.launchUrlUtils(authentication.fitnessCenterInfoModel!.getReferalCodeURL!)
                //                       : Utils().showErrorMessage(context, AppString.message, "${AppString.invalid} Link: ${authentication.fitnessCenterInfoModel!.getReferalCodeURL!}");
                //                 },
                //                 child: textWidget(title: AppString.getReferenceCode, color: AppColors.primaryLightColor, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.w600, textAlign: TextAlign.left)),
                //           ],
                //         )),
                //   ],
                // ),
                //Uncommented the below code by Viral
                //If you comment this code then the not providing enter otp section
                authentication.passwordVisible
                    ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    textWidget(title: AppString.enterOtp, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w500),
                    const SizedBox(height: 4),
                    textFormFieldBorderWidget(
                        context: context,
                        hintText: AppString.enterOtp,
                        fontSize: screenWidth(context) * 0.033,
                        textEditingController: authentication.passwordController,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
                        keyboardType: TextInputType.number,
                        obscureText: !authentication.isObscureText,
                        suffixWidget: IconButton(
                          onPressed: () {
                            authentication.setObscureText(!authentication.isObscureText);
                          },
                          icon: Icon(
                            authentication.isObscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: AppColors.hintLabelTextColor,
                          ),
                        )),
                  ],
                )
                    : Container(),
                Container(
                  margin: const EdgeInsets.only(top: 20, bottom: 10),
                  height: 45,
                  width: screenWidth(context),
                  child: authentication.loading
                      ? loadingWidgetMaker()
                      : customElevatedButtonIcon(
                      context: context,
                      label: AppHelper.isDLTOtp == 1
                          ? widget.unRegisteredFlow
                          ? AppString.signUp
                          : authentication.passwordVisible
                          ? AppString.verifyOtp
                          : AppString.sendOtp
                          : AppString.signUp,
                      onPressed: () async {
                        if (widget.unRegisteredFlow) {
                          authentication.signUpValidationFree(context: context, countryCode: countryCode!, countryCodeText: countryCodeText!);
                        } else {
                          authentication.signUpValidation(context: context, countryCode: countryCode!, countryCodeText: countryCodeText!);
                        }
                      },
                      backgroundColor: AppColors.primaryLightColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      fontWeight: FontWeight.normal,
                      icon: Icons.login,
                      iconColor: AppColors.whiteColor,
                      textColor: AppColors.whiteColor),
                ),
                GestureDetector(
                    onTap: () {
                      kIsWeb ? Utils.launchUrlINAppBrowser(AppString.termsAndPrivacyPolicyLink) : navigateToScreen(context, const WebViewScreen(link: AppString.termsAndPrivacyPolicyLink));
                    },
                    child: Center(
                        child: Row(
                          children: [
                            SizedBox(
                                width: screenWidth(context) * 0.9,
                                child: textWidget(
                                    title: "${AppString.privacyPolicyMessage} ${AppString.termsAndPrivacyPolicy}",
                                    color: AppColors.secondaryColor,
                                    fontSize: screenWidth(context) * 0.034,
                                    fontWeight: FontWeight.normal,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.fade)),
                          ],
                        ))),
                const SizedBox(
                  height: 5,
                ),
                GestureDetector(
                    onTap: () {
                      navigateToPreviousScreen(context);
                    },
                    child: Center(
                        child: textWidget(
                            title: AppString.signIn, color: AppColors.primaryLightColor, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.normal, textAlign: TextAlign.center))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
