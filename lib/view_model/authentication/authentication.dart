import 'dart:async';
import 'dart:convert';
import 'dart:io';

//import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/api_response_model.dart';
import 'package:strong_kiddo/model/authentication/customer_login_model.dart';
import 'package:strong_kiddo/model/authentication/fitness_center_list.dart';
import 'package:strong_kiddo/model/authentication/trainer_multiple_branch_model.dart';
import 'package:strong_kiddo/network/api_constants.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/data_persistence.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/authentication/login_screen.dart';
import 'package:strong_kiddo/view/authentication/select_fitness_center_screen.dart';
import 'package:strong_kiddo/view/authentication/select_multiple_fitness_center_screen.dart';

import '../../model/authentication/customer_register_model.dart';
import '../../model/authentication/fitness_center_info_model.dart';
import '../../model/dashboard/assign_coupon.dart' as assign_coupon;
import '../../network/offer_manager.dart';
import '../../utils/app_colors.dart';
import '../../view/authentication/sign_up_screen.dart';
import '../../view/dashboard/home/normal_bottom_navigation_bar.dart';
import '../../view/dashboard/offers/congratulation_offer_screen.dart';
import '../../view/set_goal/set_goal_screen.dart';

class Authentication with ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController signupPasswordController = TextEditingController();
  TextEditingController signupConfirmPasswordController = TextEditingController();
  TextEditingController signupEmailController = TextEditingController();
  TextEditingController referenceCodeController = TextEditingController();

  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode signupPasswordFocusNode = FocusNode();
  final FocusNode signupConfirmPasswordFocusNode = FocusNode();
  bool couponAssigned = false;

  String currentUserPlatform = "";
  int topBannerIndex = 0;
  TrainerMultipleBranchesModel? dataList;
  FitnessCenterInfoModel? fitnessCenterInfoModel;
  CustomerLoginModel? customerLoginModel;
  CustomerRegisterModel? customerRegisterModel;

  bool _passwordVisible = false;
  bool get passwordVisible => _passwordVisible;
  void setPasswordVisible(bool visible) {
    _passwordVisible = visible;
    notifyListeners();
  }

  bool _signupPasswordVisible = false;
  bool get signupPasswordVisible => _signupPasswordVisible;
  void setSignupPasswordVisible(bool visible) {
    _signupPasswordVisible = visible;
    notifyListeners();
  }

  bool _signupConfirmPasswordVisible = false;
  bool get signupConfirmPasswordVisible => _signupConfirmPasswordVisible;
  void setSignupConfirmPasswordVisible(bool visible) {
    _signupConfirmPasswordVisible = visible;
    notifyListeners();
  }

  bool _isObscureText = false;
  bool get isObscureText => _isObscureText;
  void setObscureText(bool visible) {
    _isObscureText = visible;
    notifyListeners();
  }

  bool _isDetailsDisplay = false;
  bool get isDetailsDisplay => _isDetailsDisplay;
  setDetailsDisplay(bool loading) {
    _isDetailsDisplay = loading;
    notifyListeners();
  }

  String _selectedFitnessCenterMultiCenter = "";
  String get selectedFitnessCenterMultiCenter => _selectedFitnessCenterMultiCenter;
  setSelectedFitnessCenterMultiCenter(String fitnessCenter) {
    _selectedFitnessCenterMultiCenter = fitnessCenter;
    notifyListeners();
  }

  // Gender
  String _selectedGender = "";
  String get selectedGender => _selectedGender;
  void setGenderValue(String newValue) {
    _selectedGender = newValue;
    notifyListeners();
  }

  void validation({required BuildContext context, required String countryCodeText}) {
    if (mobileNumberController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      userNamePasswordLoginApiCall(context: context, countryCodeText: countryCodeText);
    } else {
      Utils().showErrorMessage(context, "Oops..! Error", "Make sure all fields are filled correctly and try again");
    }
  }

  Future userNamePasswordLoginApiCall({required BuildContext context, required String countryCodeText}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerLoginViaMemberId,
        params: {
          "CustomerMemberId": mobileNumberController.text,
          "CustomerUserPassword": passwordController.text,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final customerLoginModels = customerLoginModelFromJson(jsonResponse.data!);
        customerLoginModel = customerLoginModels;
        setLoading(false);
        notifyListeners();
        if (customerLoginModels.customerUserId!.isNotEmpty) {
          if (context.mounted) {
            await saveCustomerDetailsToSharedPreferences(customerLoginModel: customerLoginModels, context: context);
          }
        }
      } else {
        setLoading(false);
        if (jsonResponse.message! == "You don&#39;t have an account registered with us.") {
          if (AppHelper.isUniversalApp && appConfig!.packageName == AppString.ydlNewPackageName) {
            showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text(
                      "You are not registered with us. Kindly contact the admin to get yourself registered",
                      style: textStyle(fontSize: 16, color: AppColors.instance.textColor),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          "OK",
                          style: textStyle(color: AppColors.instance.textColor, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  );
                });
          } else {
            if (context.mounted) navigateToScreen(context, SignUpScreen(unRegisteredFlow: true, countryCode: countryCodeText));
          }

          // if(context.mounted) Utils().showInfoMessage(context,"Message", "You don't have an account registered with us.");
        } else {
          if (context.mounted) Utils().showErrorMessage(context, "Message", jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Please Check Your Internet Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  // -------------------- DLT OTP SECTION START ------------------
  Future sendDLTOtp({required BuildContext context, required String countryCode, required String countryCodeText}) async {
    try {
      if (mobileNumberController.text.isNotEmpty) {
        // if(mobileNumberController.text.length == 10){
        setLoading(true);
        ApiResponseModel jsonResponse = await NetworkManager.makeDLTAPICall(
          path: ApiConstants().sendOtp,
          params: {
            'mobile_number': mobileNumberController.text,
            'isd_code': countryCode,
            'otp_length': AppHelper.otpLengthDLT,
            'otp_expiry_minutes': AppHelper.otpExpiryMinutesDLT,
            'app_name': AppHelper.customerAppNameDLT,
            'app_hash': AppHelper.customerAppHashDLT,
            'template_id': AppHelper.vendorTemplateDLT,
          },
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
          Utils().toastMessage(message: "${AppString.otpSent} $countryCode ${mobileNumberController.text}", backgroundColor: AppColors.secondaryColor);
          debugPrint("send Otp Message ::: ${jsonResponse.message}");
          debugPrint("send Otp Data ::: ${jsonResponse.data}");
          setLoading(false);
          setPasswordVisible(true);
        } else {
          setLoading(false);
          if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..!", "Please enter valid 10 digits mobile number");
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Please Check Your Internet Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  Future verifyDLTOtp({required bool isNewUser, required BuildContext context, required String countryCode, required String countryCodeText}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeDLTAPICall(
        path: ApiConstants().verifyOtp,
        params: {
          'mobile_number': mobileNumberController.text,
          'otp': passwordController.text,
          'isd_code': countryCode,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        if (context.mounted) {
          isNewUser
              ? customerRegisterApiCall(context: context, countryCode: countryCode)
              : customerLoginApiCall(mobileNumber: mobileNumberController.text, context: context, countryCodeText: countryCodeText);
        }
        setPasswordVisible(false);
        passwordController.text = "";
      } else {
        setLoading(false);
        if (jsonResponse.message == "ERROR : MOBILE NO. NOT FOUND") {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, AppString.otpNotMatch);
        } else {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Please Check Your Internet Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  Future customerLoginApiCall({required String mobileNumber, required BuildContext context, required String countryCodeText}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().customerLogin, params: {'CustomerMobile': mobileNumber});
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        // API HAS GIVEN SUCCESS RESPONSE
        final customerLoginModels = customerLoginModelFromJson(jsonResponse.data!);
        customerLoginModel = customerLoginModels;
        debugPrint('NEW PAYLOAD ${customerLoginModel?.payload}');
        setLoading(false);
        notifyListeners();
        if (AppHelper.isUniversalApp) {
          // IF IT IS UNIVERSAL APP
          if (customerLoginModel != null && customerLoginModel!.payload != null && customerLoginModel!.payload!.isNotEmpty) {
            // IF PAYLOAD IS NOT EMPTY
            if (customerLoginModels.customerUserId!.isNotEmpty) {
              // IF CUSTOMER USER ID IS NOT EMPTY
              saveStringToSharedPreferences('FITNESS_CENTER_PAYLOAD', customerLoginModel!.payload!);
              if (context.mounted) await saveCustomerDetailsToSharedPreferences(customerLoginModel: customerLoginModels, context: context);
            } else {
              // THROW ERROR IF CUSTOMER USER ID IS EMPTY
              if (context.mounted)
                Utils().showErrorMessage(context, "Oops..! Something went wrong. The customer id is missing, kindly check with the admin who has given the access", jsonResponse.message!);
            }
          } else {
            // IF PAYLOAD IS EMPTY -> MOVE TOWARDS FITNESS CENTER LIST
            setLoading(true);
            if (context.mounted) fitnessCenterList(customerUserId: customerLoginModels.customerUserId!, context: context);
          }
        } else {
          // IF THE APP IS NOT AN UNIVERSAL APP
          if (customerLoginModels.customerUserId!.isNotEmpty) {
            // IF CUSTOMER USER ID IS NOT EMPTY
            if (context.mounted) await saveCustomerDetailsToSharedPreferences(customerLoginModel: customerLoginModels, context: context);
          } else {
            // THROW ERROR IF CUSTOMER USER ID IS EMPTY
            if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
          }
        }
      } else {
        // API FAILED WITH SOME ERROR
        setLoading(false);
        if (jsonResponse.message! == "You don&#39;t have an account registered with us.") {
          // IF THE ERROR MESSAGE IS You don&#39;t have an account registered with us. THEN REDIRECT THE USER TO SIGNUP FLOW
          if (AppHelper.isUniversalApp && appConfig!.packageName == AppString.ydlNewPackageName) {
            // IF ITS YDL NEW PACKAGE NAME. SHOW ALERT
            if (context.mounted) showAlert(context);
          } else {
            // ELSE REDIRECT TO SIGNUP FLOW
            if (context.mounted) navigateToScreen(context, SignUpScreen(unRegisteredFlow: true, countryCode: countryCodeText));
          }
        } else {
          // ELSE API THROW SOME ERROR
          if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Please Check Your Internet Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  void showAlert(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "You are not registered with us. Kindly contact the admin to get yourself registered",
              style: textStyle(fontSize: 16, color: AppColors.instance.textColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "OK",
                  style: textStyle(color: AppColors.instance.textColor, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          );
        });
  }
  // -------------------- DLT OTP SECTION END --------------------

  Future saveCustomerDetailsToSharedPreferences({required CustomerLoginModel customerLoginModel, required BuildContext context}) async {
    String? trainerId;
    saveStringToSharedPreferences("CUSTOMER_USER_ID", customerLoginModel.customerUserId!);
    saveStringToSharedPreferences("CUSTOMER_MOB_NUMBER", customerLoginModel.customerMobile!);
    saveStringToSharedPreferences("CUSTOMER_FIRST_NAME", customerLoginModel.customerFirstName!);
    saveStringToSharedPreferences("CUSTOMER_LAST_NAME", customerLoginModel.customerLastName!);
    saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", customerLoginModel.customerProfilePic!);
    saveStringToSharedPreferences("CUSTOMER_EMAIL_ID", customerLoginModel.customerEmail!);
    saveStringToSharedPreferences("CUSTOMER_GENDER", customerLoginModel.customerGender ?? "male");

    if (customerLoginModel.checkList != null) {
      trainerId = customerLoginModel.checkList!.trainerId;
      if (trainerId != null && trainerId.isNotEmpty) {
        saveStringToSharedPreferences("TRAINER_ID", trainerId);
      }
    }
    getCurrentUserFCMToken();
    // AppHelper.isAnimatedBottomBarVisible == 0 ?
    if (trainerId == null || trainerId.isEmpty) {
      await CommonApiHelper.instance.customerTrainerUser(context: context, customerUserId: customerLoginModel.customerUserId!);
      trainerId = CommonApiHelper.instance.trainerId;
    }
    passwordController.text = "";
    fullNameController.text = "";
    mobileNumberController.text = "";
    signupEmailController.text = "";
    navigateToPushAndRemoveUntilScreen(
        context,
        NormalBottomNavigationBar(
          customerUserId: customerLoginModel.customerUserId!,
          trainerId: trainerId,
        ));
    mobileNumberController.clear();
    // nextScreenReplace(context, BottomNavBar(customerUserId: customerLoginModel.customerUserId!, trainerId: trainerId!,));
  }

  Future saveCustomerSignUpToSharedPreferences({required CustomerRegisterModel customerRegisterModel, required BuildContext context}) async {
    String? trainerId;
    saveStringToSharedPreferences("CUSTOMER_USER_ID", customerRegisterModel.customerUserId!);
    saveStringToSharedPreferences("CUSTOMER_FIRST_NAME", customerRegisterModel.customerFirstName!);
    saveStringToSharedPreferences("CUSTOMER_MOB_NUMBER", customerRegisterModel.customerMobile!);
    saveStringToSharedPreferences("CUSTOMER_LAST_NAME", customerRegisterModel.customerLastName!);
    saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", customerRegisterModel.customerProfilePic!);
    saveStringToSharedPreferences("CUSTOMER_EMAIL_ID", customerRegisterModel.customerEmail!);
    saveStringToSharedPreferences("CUSTOMER_GENDER", customerRegisterModel.customerGender ?? "male");
    saveStringToSharedPreferences("CUSTOMER_USER_ID", customerRegisterModel.customerUserId!);
    saveStringToSharedPreferences("CUSTOMER_FIRST_NAME", customerRegisterModel.customerFirstName!);
    saveStringToSharedPreferences("CUSTOMER_LAST_NAME", customerRegisterModel.customerLastName!);
    saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", customerRegisterModel.customerProfilePic!);
    saveStringToSharedPreferences("CUSTOMER_EMAIL_ID", customerRegisterModel.customerEmail!);
    saveStringToSharedPreferences("CUSTOMER_GENDER", customerRegisterModel.customerGender!); //Added by the Viral

    if (customerRegisterModel.checkList != null) {
      trainerId = customerRegisterModel.checkList!.trainerId;
      if (trainerId != null && trainerId.isNotEmpty) {
        saveStringToSharedPreferences("TRAINER_ID", trainerId);
      }
    }
    getCurrentUserFCMToken();
    // AppHelper.isAnimatedBottomBarVisible == 0 ?

    // Change the navigation of dashboard to the set goal screen by Viral


    try {
      if(customerRegisterModel.isAlreadyRegistered == "0" && customerRegisterModel.callCDSApi == "1") {
        print("01");
        assign_coupon.AssignCoupon? value = await OfferManager.instance.assignCoupon(programType: 'signup', callCDSAPI: customerRegisterModel.callCDSApi!, achievementType: 'signup_app', useCase: "usecase2");
        print("02 ${value}");
        if (value !=null && value.assignedCoupons.isNotEmpty)
        {
          print("03");
          couponAssigned = true;
          navigateToPushAndRemoveUntilScreen(context, SetGoalScreen(isSignUpFlow: true, isCouponAssigned: true));
        }
        else {
          print("04");
          navigateToPushAndRemoveUntilScreen(context, SetGoalScreen(isSignUpFlow: true, isCouponAssigned: false));
        }
      } else {
        print("05");
        navigateToPushAndRemoveUntilScreen(context, SetGoalScreen(isSignUpFlow: true, isCouponAssigned: false));
        debugPrint("CUSTOMER ALREADY REGISTERED");
      }
    } catch(e) {
      print("06");
      navigateToPushAndRemoveUntilScreen(context, SetGoalScreen(isSignUpFlow: true, isCouponAssigned: false));
    }

    Future.delayed(Duration(seconds: 5), () {
      mobileNumberController.clear();
      fullNameController.clear();
    });
    // nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: customerRegisterModel.customerUserId!, trainerId: trainerId!,));
    // nextScreenReplace(context, BottomNavBar(customerUserId: customerRegisterModel.customerUserId!, trainerId: trainerId!,));
  }

  Future getCurrentUserFCMToken() async {
    // @Deepak:- As discussed with Rohit, they are not using this right now.
   /* String? fcmToken = await FirebaseMessaging.instance.getToken();
    saveStringToSharedPreferences("FCM_TOKEN", fcmToken!);*/
  }

  Future startTime(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    var duration = const Duration(seconds: 1);
    String customerId = await retrieveStringFromSharedPreferences('CUSTOMER_USER_ID') ?? '';
    String trainerId = await retrieveStringFromSharedPreferences('TRAINER_ID') ?? '';
    if (trainerId.isEmpty || CommonApiHelper.instance.trainerUserId.isEmpty) {
      CommonApiHelper.instance.customerTrainerUser(context: context, customerUserId: customerId).then((value) async {
        trainerId = await retrieveStringFromSharedPreferences('TRAINER_ID') ?? '';
      });
    }
    CommonApiHelper.instance.setGoalDaysRemained(context: context, customerUserId: customerId);
    Future.delayed(duration, () async {
      if (customerId.isNotEmpty) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => NormalBottomNavigationBar(customerUserId: customerId, trainerId: trainerId)));
      } else {
        String? fitnessCenterPayload = await retrieveStringFromSharedPreferences("FITNESS_CENTER_PAYLOAD");
        if ((fitnessCenterPayload == null || fitnessCenterPayload.isEmpty) && AppHelper.isMultiBranch == 1) {
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const SelectMultipleFitnessCenterScreen(customerUserId: "")));
        } else {
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const LoginScreen()));
        }
      }
    });
  }

  Future checkFitnessCenter({required BuildContext context}) async {
    setDetailsDisplay(true);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().fitnessCenterInfo, params: {});
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final fitnessCenterInfoModels = fitnessCenterInfoModelFromJson(jsonResponse.data!);
        fitnessCenterInfoModel = fitnessCenterInfoModels;
        AppHelper.canSignUp = fitnessCenterInfoModel?.canSignUp ?? "1";
        AppHelper.isReferenceCodeCompulsory = fitnessCenterInfoModel?.isReferenceCodeCompulsory ?? "1";

        if (fitnessCenterInfoModel!.fitnessCenterOTPManager != null) {
          AppHelper.vendorTemplateDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.vendorOTPTemplateId!;
          AppHelper.customerAppNameDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.customerAppName!;
          AppHelper.baseSendUrlDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.baseURLSendOTP!;
          AppHelper.baseResendUrlDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.baseURLReSendOTP!;
          AppHelper.baseVerifyUrlDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.baseURLVerifyOTP!;
          AppHelper.customerAppHashDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.customerAppHash!;
          AppHelper.otpLengthDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.oTPLength!;
          AppHelper.otpExpiryMinutesDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.oTPExpiryMinutes!;
          AppHelper.vendorTemplateDLT = fitnessCenterInfoModel!.fitnessCenterOTPManager!.vendorOTPTemplateId!;
          AppHelper.firebaseOTP = fitnessCenterInfoModel!.fitnessCenterOTPManager!.firebase!;
        }

        setDetailsDisplay(false);
        debugPrint("Current Fitness Center LoginType: ${fitnessCenterInfoModel?.loginType}");
        notifyListeners();
      } else {
        setDetailsDisplay(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setDetailsDisplay(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  // =========================== Sign Up Section Start ================================
  String firstName = "";
  String lastName = "";

  signUpValidation({required BuildContext context, required String countryCode, required String countryCodeText}) {
    if (fullNameController.text.isNotEmpty) {
      if (mobileNumberController.text.isNotEmpty) {
        // if(mobileNumberController.text.isNotEmpty && mobileNumberController.text.length == 10){
        if (signupEmailController.text.isEmpty && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please enter valid email address");
          return;
        }
        if ((signupPasswordController.text.isEmpty || signupConfirmPasswordController.text.isEmpty) && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please fill both the passwords fields properly");
          return;
        }
        if ((signupPasswordController.text.length < 6 || signupConfirmPasswordController.text.length < 6) && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Passwords must of minimum 6 characters");
          return;
        }
        if ((signupConfirmPasswordController.text != signupPasswordController.text) && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Password and confirm passwords does not match");
          return;
        }
        if (AppHelper.isReferenceCodeCompulsory == "1") {
          if (referenceCodeController.text.isNotEmpty) {
            if (fullNameController.text.contains(" ")) {
              List<String> fullName = fullNameController.text.split(" ");
              firstName = fullName[0];
              lastName = fullName[1];
            } else {
              firstName = fullNameController.text.trim();
              lastName = "";
            }
            AppHelper.isDLTOtp == 1
                ? passwordVisible
                ? verifyDLTOtp(isNewUser: true, context: context, countryCode: countryCode, countryCodeText: countryCodeText)
                : sendDLTOtp(context: context, countryCode: countryCode, countryCodeText: countryCodeText)
                : customerRegisterApiCall(context: context, countryCode: countryCode);
          } else {
            if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please enter reference code");
          }
        } else {
          if (fullNameController.text.contains(" ")) {
            List<String> fullName = fullNameController.text.split(" ");
            firstName = fullName[0];
            lastName = fullName[1];
          } else {
            firstName = fullNameController.text.trim();
            lastName = "";
          }
          AppHelper.isDLTOtp == 1
              ? passwordVisible
              ? verifyDLTOtp(isNewUser: true, context: context, countryCode: countryCode, countryCodeText: countryCodeText)
              : sendDLTOtp(context: context, countryCode: countryCode, countryCodeText: countryCodeText)
              : customerRegisterApiCall(context: context, countryCode: countryCode);
        }
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please enter valid mobile number");
      }
    } else {
      if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please Enter Full Name");
    }
  }

  signUpValidationFree({required BuildContext context, required String countryCode, required String countryCodeText}) {
    if (fullNameController.text.isNotEmpty) {
      if (mobileNumberController.text.isNotEmpty) {
        if (signupEmailController.text.isEmpty && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please enter valid email address");
          return;
        }
        if ((signupPasswordController.text.isEmpty || signupConfirmPasswordController.text.isEmpty) && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please fill both the passwords fields properly");
          return;
        }
        if ((signupPasswordController.text.length < 6 || signupConfirmPasswordController.text.length < 6) && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Passwords must of minimum 6 characters");
          return;
        }
        if ((signupConfirmPasswordController.text != signupPasswordController.text) && AppHelper.isDLTOtp == 0) {
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Password and confirm passwords does not match");
          return;
        }
        if (AppHelper.isReferenceCodeCompulsory == "1") {
          if (referenceCodeController.text.isNotEmpty) {
            if (fullNameController.text.contains(" ")) {
              List<String> fullName = fullNameController.text.split(" ");
              firstName = fullName[0];
              lastName = fullName[1];
            } else {
              firstName = fullNameController.text.trim();
              lastName = "";
            }
            customerRegisterApiCall(context: context, countryCode: countryCode);
          } else {
            if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please enter reference code");
          }
        } else {
          if (fullNameController.text.contains(" ")) {
            List<String> fullName = fullNameController.text.split(" ");
            firstName = fullName[0];
            lastName = fullName[1];
          } else {
            firstName = fullNameController.text.trim();
            lastName = "";
          }
          customerRegisterApiCall(context: context, countryCode: countryCode);
        }
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please enter valid mobile number");
      }
    } else {
      if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please Enter Full Name");
    }
  }

  Future checkCurrentUserPlatform() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      currentUserPlatform = "Android";
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      currentUserPlatform = "iOS";
    } else {
      currentUserPlatform = "Web";
    }
  }

  Future customerRegisterApiCall({required BuildContext context, required String countryCode}) async {
    try {
      await checkCurrentUserPlatform();
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerSignUp,
        params: {
          "FirstName": firstName,
          "LastName": lastName,
          "CustomerMobile": mobileNumberController.text,
          "CustomerEmail": signupEmailController.text,
          "CustomerGender": selectedGender,
          "DOB": "",
          "EntryPoint": currentUserPlatform,
          "ApplyOffer": "",
          "IsdCode": countryCode,
          "RefernceCode": referenceCodeController.text,
          "UserPassword": signupConfirmPasswordController.text,
          "ReferenceId": signupEmailController.text
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final customerRegisterModels = customerRegisterModelFromJson(jsonResponse.data!);
        customerRegisterModel = customerRegisterModels;
        if (customerRegisterModels.customerUserId!.isNotEmpty) {
          if (context.mounted) {
            await saveCustomerSignUpToSharedPreferences(customerRegisterModel: customerRegisterModels, context: context);
          }
        }




        setLoading(false);
        notifyListeners();
      } else {
        setLoading(false);
        if (jsonResponse.message! == "You don&#39;t have an account registered with us.") {
          if (context.mounted) Utils().showInfoMessage(context, "Message", "You don't have an account registered with us.");
        } else {
          if (context.mounted) Utils().showSuccessMessage(context, "Message", jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Please Check Your Internet Connection");
      } else {
        debugPrint("kkkkkk${e.toString()}");
        //kkkkkkExpected a value of type 'String?', but got one of type 'int'
        if (context.mounted) Utils().showErrorMessage(context, "kkkkkk", e.toString());
      }
    }
  }
// =========================== Sign Up Section End =================================

  /// =========================== Fitness Center Section Start =================================

  bool fitnessCenterListLoading = true;

  String countryCode = AppHelper.countryCode;
  String countryCodeText = AppHelper.countryName;

  void setCountryCodeText(String c, String cText) {
    countryCode = c;
    countryCodeText = cText;
    debugPrint("country code $countryCodeText ,  $c, $cText");
    mobileNumberController.text = "";
    notifyListeners();
  }

  void setFitnessLoading(bool value) {
    fitnessCenterListLoading = value;
    notifyListeners();
  }

  List<FitnessCenter> tempFitnessList = [];
  List<FitnessCenter> fitnessCenterDataList = [];
  final searchController = TextEditingController();

  void selectFitness(FitnessCenter fitness) {
    fitnessCenterDataList.forEach((element) {
      if (element == fitness) {
        element.isSelected = true;
      } else {
        element.isSelected = false;
      }
      notifyListeners();
    });
  }

  void continueWithFitness(BuildContext context, FitnessCenter fitness) async {
    await saveCustomerDetailsToSharedPreferences(customerLoginModel: customerLoginModel!, context: context);
    saveStringToSharedPreferences('FITNESS_CENTER_PAYLOAD', fitness.payload);

    final str = await retrieveStringFromSharedPreferences("FITNESS_CENTER_PAYLOAD");
    mujjafarLog('fitnessCenterName======>${fitness.fitnessCenterName}');
    mujjafarLog('fitnessCenterName======>${fitness.payload}');
    mujjafarLog('FITNESS_CENTER_PAYLOAD======>$str');

    searchController.clear();
    mobileNumberController.clear();
    notifyListeners();
  }

  void continueWithMultiCenterFitness(BuildContext context, FitnessCenter fitness) async {
    saveStringToSharedPreferences('FITNESS_CENTER_PAYLOAD', fitness.payload);
    saveStringToSharedPreferences('FITNESS_CENTER_NAME', fitness.fitnessLocality);
    setSelectedFitnessCenterMultiCenter(fitness.fitnessLocality);
    final str = await retrieveStringFromSharedPreferences("FITNESS_CENTER_PAYLOAD");
    mujjafarLog('fitnessCenterName======>${fitness.fitnessCenterName}');
    mujjafarLog('fitnessCenterName======>${fitness.payload}');
    mujjafarLog('FITNESS_CENTER_PAYLOAD======>$str');

    searchController.clear();
    navigateToPushAndRemoveUntilScreen(context, LoginScreen());
  }

  void localSearchFitness() {
    var text = searchController.text.trim().toLowerCase();
    if (tempFitnessList.isEmpty) {
      return;
    }
    try {
      fitnessCenterDataList.clear();
      if (text.isEmpty) {
        fitnessCenterDataList.addAll(tempFitnessList);
        notifyListeners();
        return;
      }
      setFitnessLoading(true);
      notifyListeners();

      Future.delayed(const Duration(milliseconds: 50), () {
        final data = tempFitnessList.where((e) => e.fitnessCenterName.toLowerCase().contains(text) || e.fitnessLocality.toLowerCase().contains(text));
        fitnessCenterDataList.clear();
        fitnessCenterDataList.addAll(data);
        if (tempFitnessList.length == 1) {}
        setFitnessLoading(false);
        notifyListeners();
      });
    } catch (e) {
      setFitnessLoading(false);
      fitnessCenterDataList.addAll(tempFitnessList);
      notifyListeners();
    }
  }

  Future fitnessCenterList({required String customerUserId, required BuildContext context}) async {
    try {
      setFitnessLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().fitnessCenterList,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        setLoading(false);
        final data = jsonDecode(jsonResponse.data!);
        tempFitnessList.clear();
        fitnessCenterDataList.clear();
        tempFitnessList = List.from(data['FitnessCenterList'].map((e) => FitnessCenter.fromJson(e)));
        fitnessCenterDataList.addAll(tempFitnessList);
        if (fitnessCenterDataList.length == 1) {
          ///If fitness is one the direct to home page
          fitnessCenterDataList.first.isSelected = true;
          notifyListeners();
          continueWithFitness(context, fitnessCenterDataList.first);
        } else {
          navigateToScreen(context, SelectFitnessCenterScreen(customerUserId: customerLoginModel?.customerUserId ?? ''));
        }
        setLoading(false);
        setFitnessLoading(false);
      } else {
        setLoading(false);
        setFitnessLoading(false);
        if (AppHelper.isUniversalApp && appConfig!.packageName == AppString.ydlNewPackageName) {
          showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text(
                    "Unable to fetch your fitness center. Kindly contact the admin to get more details",
                    style: textStyle(fontSize: 16, color: AppColors.instance.textColor),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "OK",
                        style: textStyle(color: AppColors.instance.textColor, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                );
              });
        } else {
          if (context.mounted) navigateToScreen(context, SignUpScreen(unRegisteredFlow: true, countryCode: countryCodeText));
        }
      }
      notifyListeners();
    } catch (e) {
      setLoading(false);
      setFitnessLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future newFitnessCenterList({required String customerUserId, required BuildContext context}) async {
    try {
      setFitnessLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().newFitnessCenterList,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        setLoading(false);
        final data = jsonDecode(jsonResponse.data!);
        tempFitnessList.clear();
        fitnessCenterDataList.clear();
        tempFitnessList = List.from(data['FitnessCenterList'].map((e) => FitnessCenter.fromJson(e)));
        fitnessCenterDataList.addAll(tempFitnessList);
        if (fitnessCenterDataList.length == 1) {
          ///If fitness is one the direct to home page
          fitnessCenterDataList.first.isSelected = true;
          notifyListeners();
          customerUserId.isNotEmpty ? continueWithFitness(context, fitnessCenterDataList.first) : continueWithMultiCenterFitness(context, fitnessCenterDataList.first);
        } /* else {
          navigateToScreen(context, SelectMultipleFitnessCenterScreen(customerUserId: customerUserId ?? ''));
        }*/
        setLoading(false);
        setFitnessLoading(false);
      } else {
        setLoading(false);
        setFitnessLoading(false);
        if (customerUserId.isNotEmpty) {
          if (AppHelper.isUniversalApp && appConfig!.packageName == AppString.ydlNewPackageName) {
            showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text(
                      "Unable to fetch your fitness center. Kindly contact the admin to get more details",
                      style: textStyle(fontSize: 16, color: AppColors.instance.textColor),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          "OK",
                          style: textStyle(color: AppColors.instance.textColor, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  );
                });
          } else {
            if (context.mounted) navigateToScreen(context, SignUpScreen(unRegisteredFlow: true, countryCode: countryCodeText));
          }
        }
      }
      notifyListeners();
    } catch (e) {
      setLoading(false);
      setFitnessLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

/// =========================== Fitness Center Section Start =================================
}
