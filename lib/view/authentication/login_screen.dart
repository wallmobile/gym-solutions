import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/authentication/select_multiple_fitness_center_screen.dart';
import 'package:strong_kiddo/view/authentication/sign_up_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/about_us_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/webview_screen.dart';
import 'package:strong_kiddo/view/dashboard/my_profile/select_language_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view_model/authentication/authentication.dart';

import '../../network/network_manager.dart';
import '../../utils/data_persistence.dart';
import '../../utils/utils.dart';
import '../../view_model/dashboard/home_screen_view_model.dart';
import '../dashboard/new_workout/widgets/push_up_tile.dart';
import '../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  String? countryCode = AppHelper.countryCode;
  String? countryCodeText = AppHelper.countryName;
  String selectedFitnessCenter = "";
  Future<void> initCall() async {
    final authentication = Provider.of<Authentication>(context, listen: false);
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.getDeviceInfo(context: context);
    await authentication.checkFitnessCenter(context: context);
    //if (context.mounted) authentication.newFitnessCenterList(customerUserId: '', context: context);
    selectedFitnessCenter = await retrieveStringFromSharedPreferences('FITNESS_CENTER_NAME') ?? '';
    authentication.setSelectedFitnessCenterMultiCenter(selectedFitnessCenter);
    // authentication.mobileNumberController.text = "1235656123";
    // authentication.passwordController.text = "565656";
    // authentication.mobileNumberController.text = "9224449461";
    // authentication.mobileNumberController.text = "9535625522";
    // authentication.passwordController.text = "demo123";
  }

  void onCountryChange(CountryCode countryCode) {
    //TODO : manipulate the selected country code here
    mujjafarLog("New Country selected: $countryCode");
  }

  @override
  Widget build(BuildContext context) {
    final authentication = context.watch<Authentication>();
    // final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    // final width = MediaQuery.of(context).size.width;
    // final languageViewModel = context.watch<LanguageViewModel>();
    return LayoutWidget(
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Intro Section Start
                AppHelper.isIntroSliderVisible == 1
                    ? authentication.isDetailsDisplay
                    ? ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 202)
                    : Column(
                  children: [
                    authentication.fitnessCenterInfoModel?.introSliders != null && authentication.fitnessCenterInfoModel!.introSliders!.isEmpty
                        ? Container()
                        : CarouselSlider(
                      options: CarouselOptions(
                        autoPlay: authentication.fitnessCenterInfoModel?.introSliders!.length == 1 ? false : true,
                        autoPlayAnimationDuration: const Duration(milliseconds: 800),
                        enlargeCenterPage: true,
                        height: MediaQuery.of(context).size.height * 0.4,
                        enableInfiniteScroll: true,
                        viewportFraction: 4,
                        enlargeStrategy: CenterPageEnlargeStrategy.scale,
                        onPageChanged: (index, reason) {
                          setState(() {
                            authentication.topBannerIndex = index;
                          });
                        },
                      ),
                      items: authentication.fitnessCenterInfoModel?.introSliders!.map((blog) {
                        return Builder(
                          builder: (BuildContext context) {
                            return GestureDetector(
                              onTap: () {
                                // blog.imageLink!.startsWith("http") ? Utils.launchUrlUtils(blog.imageLink!) : Container();
                              },
                              child: CachedNetworkImage(
                                imageUrl: blog.imageLink!,
                                fit: BoxFit.fill,
                                width: screenWidth(context),
                                placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 202),
                                errorWidget: (context, url, error) => Container(),
                              ),
                            );
                          },
                        );
                      }).toList() ??
                          [],
                    ),
                    authentication.fitnessCenterInfoModel != null && authentication.fitnessCenterInfoModel!.introSliders!.length <= 1
                        ? Container()
                        : Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 5),
                        child: AnimatedSmoothIndicator(
                          activeIndex: authentication.topBannerIndex,
                          count: authentication.fitnessCenterInfoModel?.introSliders!.length ?? 1,
                          effect: ExpandingDotsEffect(activeDotColor: Theme.of(context).primaryColor, dotHeight: 3, dotWidth: 15, radius: 50),
                        ),
                      ),
                    ),
                  ],
                )
                    : Container(),
                // Intro Section End
                // const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      /*appConfig!.appName == AppString.strongKiddo
                          ? Column(
                        children: [
                          Center(
                              child: Image.asset(
                                appConfig!.splashLogoAsset!,
                                width: screenWidth(context) * 0.7,
                              )),
                          const SizedBox(height: 10),
                          textWidget(title: appConfig!.appName!, fontSize: screenWidth(context) * 0.055, fontWeight: FontWeight.w600),
                        ],
                      )
                          :*/ Container(),
                      /*appConfig!.appName != AppString.strongKiddo ? Container() :*/ Center(child: textWidget(title: AppString.kidsGymCenter, fontSize: screenWidth(context) * 0.045, fontWeight: FontWeight.normal)),
                      const SizedBox(height: 20),
                      Center(child: textWidget(title: AppString.loginNow, fontSize: screenWidth(context) * 0.055, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 3),
                      Center(child: textWidget(title: AppString.pleaseLoginToContinue, fontSize: screenWidth(context) * 0.045, fontWeight: FontWeight.normal, textAlign: TextAlign.center)),
                      const SizedBox(height: 20),

                      AppHelper.isDLTOtp == 1
                          ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          textWidget(title: AppString.enterMobileNumber, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w500),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              CountryCodePicker(
                                onChanged: (code) {
                                  countryCode = code.toString();
                                  countryCodeText = code.code.toString();
                                  authentication.setCountryCodeText(countryCode ?? "", countryCodeText ?? '');
                                },
                                initialSelection: AppHelper.countryCode,
                                favorite: AppHelper.countryCodeFavorite,
                                showCountryOnly: false,
                                showOnlyCountryWhenClosed: false,
                                alignLeft: false,
                              ),
                              Expanded(
                                child: textFormFieldBorderWidget(
                                    context: context,
                                    hintText: AppString.enterMobileNumber,
                                    fontSize: screenWidth(context) * 0.033,
                                    maxLength: authentication.countryCode == "+91" ? 10 : 15,
                                    textEditingController: authentication.mobileNumberController,
                                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
                                    keyboardType: numberKeyboard,
                                    suffixWidget: Icon(Icons.phone, color: AppColors.hintLabelTextColor),
                                    onChanged: (value) {
                                      // if (value.length == 10) {
                                      //   authentication.passwordFocusNode.requestFocus();
                                      // }
                                    }),
                              ),
                            ],
                          ),
                        ],
                      )
                          : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 15),
                          textWidget(title: AppString.usernameEmail, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w500),
                          const SizedBox(height: 4),
                          textFormFieldBorderWidget(
                              context: context,
                              hintText: "${AppString.enter} ${AppString.usernameEmail}",
                              fontSize: screenWidth(context) * 0.033,
                              //maxLength: 10,
                              textEditingController: authentication.mobileNumberController,
                              inputFormatters: AppHelper.isDLTOtp == 0 ? [] : [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
                              keyboardType: AppHelper.isDLTOtp == 0 ? TextInputType.text : TextInputType.number,
                              suffixWidget: Icon(Icons.person, color: AppColors.hintLabelTextColor),
                              onChanged: (value) {
                                // if (value.length == 10) {
                                //   authentication.passwordFocusNode.requestFocus();
                                // }
                              }),
                        ],
                      ),
                      AppHelper.isDLTOtp == 0
                          ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 15),
                          textWidget(title: AppString.enterPassword, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w500),
                          const SizedBox(height: 4),
                          textFormFieldBorderWidget(
                              context: context,
                              hintText: AppString.enterPassword,
                              fontSize: screenWidth(context) * 0.033,
                              textEditingController: authentication.passwordController,
                              focusNode: authentication.passwordFocusNode,
                              keyboardType: TextInputType.text,
                              obscureText: !authentication.passwordVisible,
                              suffixWidget: IconButton(
                                onPressed: () {
                                  authentication.setPasswordVisible(!authentication.passwordVisible);
                                },
                                icon: Icon(
                                  authentication.passwordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  color: AppColors.hintLabelTextColor,
                                ),
                              )),
                        ],
                      )
                          : authentication.passwordVisible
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
                              focusNode: authentication.passwordFocusNode,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
                              keyboardType: TextInputType.number,
                              obscureText: !authentication.isObscureText,
                              onChanged: (value) {
                                if (value.length == 6) {
                                  authentication.verifyDLTOtp(isNewUser: false, context: context, countryCode: countryCode!, countryCodeText: countryCodeText!);
                                }
                              },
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
                      const SizedBox(height: 15),
                      AppHelper.isMultiBranch == 0
                          ? Container()
                          : Visibility(
                        visible: true,
                        child: GestureDetector(
                            onTap: () {

                              navigateToScreen(context, const SelectMultipleFitnessCenterScreen(customerUserId: '',));
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: screenWidth(context)* 0.7,
                                    child: Row(
                                      children: [
                                        textWidget(
                                            title: "Your Selected Branch is ", color: AppColors.secondaryColor, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.normal, textAlign: TextAlign.center),
                                        textWidget(
                                            title: authentication.selectedFitnessCenterMultiCenter, color: AppColors.secondaryColor, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.normal, textAlign: TextAlign.center),
                                      ],
                                    ),
                                  ),
                                  textWidget(
                                      title: "Change", color: AppColors.secondaryDarkColor, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.normal, textAlign: TextAlign.center),

                                ],
                              ),
                            )
                        ),
                      ),
                      const SizedBox(height: 4),
                      Center(
                        child: Container(
                          width: screenWidth(context) * 0.9,
                          height: 45,
                          margin: const EdgeInsets.only(top: 20),
                          child: authentication.loading
                              ? loadingWidgetMaker()
                              : customElevatedButtonIcon(
                              context: context,
                              label: AppHelper.isDLTOtp == 1
                                  ? authentication.passwordVisible
                                  ? AppString.verifyOtp
                                  : AppString.sendOtp
                                  : AppString.login,
                              onPressed: () async {
                                AppHelper.isDLTOtp == 1
                                    ? authentication.passwordVisible
                                    ? authentication.verifyDLTOtp(isNewUser: false, context: context, countryCode: countryCode!, countryCodeText: countryCodeText!)
                                    : authentication.sendDLTOtp(context: context, countryCode: countryCode!, countryCodeText: countryCodeText!)
                                    : authentication.validation(context: context, countryCodeText: countryCodeText!);
                              },
                              backgroundColor: AppColors.primaryLightColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              fontWeight: FontWeight.normal,
                              icon: Icons.login,
                              iconColor: AppColors.whiteColor,
                              textColor: AppColors.whiteColor),
                        ),
                      ),

                      const SizedBox(height: 15),
                      AppHelper.isLocalizationSupport == 0
                          ? Container()
                          : Visibility(
                        visible: true,
                        child: GestureDetector(
                            onTap: () {
                              navigateToScreen(context, const SelectLanguageScreen());
                            },
                            child: Center(
                                child: textWidget(
                                    title: AppString.selectLanguage, color: AppColors.secondaryColor, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.normal, textAlign: TextAlign.center))),
                      ),
                      const SizedBox(height: 4),
                      // AppHelper.canSignUp == "1"
                      appConfig!.packageName! != AppString.ydlNewPackageName
                          ? GestureDetector(
                          onTap: () {
                            navigateToScreen(
                                context,
                                SignUpScreen(
                                  unRegisteredFlow: false,
                                  countryCode: countryCodeText!,
                                ));
                          },
                          child: Center(
                              child: textWidget(
                                  title: "${AppString.newTo} ${appConfig!.appName!}? ${AppString.signUpNow}",
                                  color: AppColors.primaryLightColor,
                                  fontSize: screenWidth(context) * 0.034,
                                  fontWeight: FontWeight.normal,
                                  textAlign: TextAlign.center)))
                          : Container(),
                      const SizedBox(height: 5),
                      GestureDetector(
                          onTap: () {
                            kIsWeb ? Utils.launchUrlINAppBrowser(AppString.termsAndPrivacyPolicyLink) : navigateToScreen(context, const WebViewScreen(link: AppString.termsAndPrivacyPolicyLink));
                          },
                          child: Center(
                              child: textWidget(
                                  title: AppString.termsAndPrivacyPolicy, color: AppColors.primaryLightColor, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.normal, textAlign: TextAlign.center))),
                      const SizedBox(height: 5),
                      if (!AppHelper.isUniversalApp && appConfig!.packageName != AppString.ydlNewPackageName)
                        GestureDetector(
                            onTap: () {
                              navigateToScreen(context, const AboutUsScreen(trainerId: "", customerUserId: ""));
                            },
                            child: Center(
                                child:
                                textWidget(title: AppString.aboutUs, color: AppColors.primaryLightColor, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.normal, textAlign: TextAlign.center))),
                      if (!AppHelper.isUniversalApp && appConfig!.packageName != AppString.ydlNewPackageName)
                        const SizedBox(
                          height: 10,
                        ),
                      Center(
                          child: textWidget(
                              title:
                              appConfig!.appVersion!.isNotEmpty ? '${AppString.appVersion} ${appConfig!.appVersion}' : '${AppString.appVersion} 1.0.0',
                              // kIsWeb ? '${AppString.appVersion} ${homeScreenViewModel.appVersion}${AppString.hardCodeAppVersion}' : '${AppString.appVersion} 1.3.7',
                              color: AppColors.primaryLightColor,
                              fontSize: screenWidth(context) * 0.034,
                              fontWeight: FontWeight.normal,
                              textAlign: TextAlign.center)
                        // textWidget(title: "${AppString.appVersion} ${homeScreenViewModel.appVersion}${AppString.hardCodeAppVersion}",color: AppColors.primaryLightColor, fontSize: width * 0.034,fontWeight: FontWeight.normal,textAlign: TextAlign.center)
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
