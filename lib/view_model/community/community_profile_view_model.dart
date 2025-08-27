import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/community/community_profile_model.dart';
import 'package:strong_kiddo/model/community/customer_profile_model.dart';
import 'package:strong_kiddo/network/api_constants.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/utils/data_persistence.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

import '../../model/api_response_model.dart';
import '../../model/community/my_timeline_model.dart';
import '../../model/dashboard/my_profile/comment.dart';
import '../../model/dashboard/new_workout/filter.dart';
import '../../utils/app_string.dart';
import '../../view/authentication/login_screen.dart';
import '../dashboard/new_workout/workout_view_model.dart';

class CommunityProfileViewModel with ChangeNotifier {
  CommunityProfileModel? communityProfileModel;

  TextEditingController fullNameController = TextEditingController();
  TextEditingController periodController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController textPostTextController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController birthDateController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  // TextEditingController mobileNumber = TextEditingController();
  TextEditingController motivationMsgController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController address1Controller = TextEditingController();
  TextEditingController address2Controller = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController lankMarkController = TextEditingController();
  TextEditingController contactPersonFirstNameController = TextEditingController();
  TextEditingController contactPersonLastNameController = TextEditingController();
  TextEditingController contactPersonPhoneController = TextEditingController();
  TextEditingController contactPersonEmailController = TextEditingController();
  TextEditingController contactPersonRelationController = TextEditingController();

  var genderList = [
    Filter(name: AppString.male, value: 'Male'),
    Filter(name: AppString.female, value: 'Female'),
    Filter(name: AppString.other, value: 'Other'),
  ];

  Filter? selectGenderDropDown;

  void selectGenderDropDownChanged(Filter? newValue) {
    if (newValue == null || selectGenderDropDown == newValue) return;
    selectGenderDropDown = newValue;
    notifyListeners();
  }

  // Gender
  String _selectedGender = "Male";
  String get selectedGender => _selectedGender;
  void setGenderValue(String newValue) {
    _selectedGender = newValue;
    notifyListeners();
  }

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;
  void changeGenderValueIndex(int index) {
    _currentIndex = index;
    if (index == 0) {
      setGenderValue("Male");
    } else if (index == 1) {
      setGenderValue("Female");
    } else if (index == 2) {
      setGenderValue("Other");
    } else {
      setGenderValue("Male");
    }
    notifyListeners();
  }

  bool _loading = true;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  bool postLoading = true;

  setPostLoading(bool loading) {
    postLoading = loading;
    notifyListeners();
  }

  bool _isDetailsSubmit = false;
  bool get isDetailsSubmit => _isDetailsSubmit;
  setDetailsSubmitStatus(bool value) {
    _isDetailsSubmit = value;
    notifyListeners();
  }

  String _storedCustomerUserId = "";
  String get storedCustomerUserId => _storedCustomerUserId;
  setCustomerUserId(String newValue) {
    _storedCustomerUserId = newValue;
    notifyListeners();
  }
  // bool _isImageDisplay = false;
  // bool get isImageDisplay => _isImageDisplay;
  // setImageStatus(bool value) {
  //   _isImageDisplay = value;
  //   notifyListeners();
  // }

  Future checkCustomerUserType({required String customerUserId, required String trainerUserId, required String customerUserType, required BuildContext context}) async {
    if (customerUserType == "Trainer") {
      fetchCommunityProfile(customerUserId: customerUserId, customerUserType: "Trainer", context: context);
    } else if (customerUserType == "Customer") {
      fetchCommunityProfile(customerUserId: customerUserId, customerUserType: "Customer", context: context);
    }
  }

  Future fetchCommunityProfile({required String customerUserId, required String customerUserType, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityProfile,
        params: {
          "ProfileUserId": customerUserId,
          "CustomerUserId": customerUserId,
          "CustomerUserType": customerUserType,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final communityProfileModels = communityProfileModelFromJson(jsonResponse.data!);
        communityProfileModel = communityProfileModels;
        saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", communityProfileModels.customerUserProfilePic);
        saveStringToSharedPreferences("CUSTOMER_EMAIL_ID", communityProfileModels.customerEmailId);
        saveStringToSharedPreferences("CUSTOMER_COVER_PIC", communityProfileModels.customerUserCoverPic);
        saveStringToSharedPreferences("CUSTOMER_FIRST_NAME", communityProfileModels.customerUserName);
        saveStringToSharedPreferences("CUSTOMER_LAST_NAME", '');
        saveStringToSharedPreferences("CUSTOMER_GENDER", communityProfileModels.customerUserGender);
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  String? selectedImageName;
  String? selectedImageExtension;
  Uint8List? selectedImageInBytes;

  Future<void> selectImageFromGalleryOrCamera({required String selectedFileOption, String? customerUserId, String? trainerId, required BuildContext context}) async {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile = await picker.pickImage(source: selectedFileOption == AppString.gallery ? ImageSource.gallery : ImageSource.camera);
    if (pickedFile != null) {
      selectedImageName = pickedFile.name;
      selectedImageInBytes = await pickedFile.readAsBytes();
      selectedImageExtension = getFileExtension(selectedImageName!);
      uploadCustomerProfilePic(customerUserId ?? this.customerUserId, trainerId ?? this.trainerId, context);
      notifyListeners();
    }
  }

  String? selectedCoverPicImageName;
  String? selectedCoverPicImageExtension;
  Uint8List? selectedCoverPicImageInBytes;

  Future<void> selectCoverPicImageFromGalleryOrCamera({required String selectedFileOption, required String customerUserId, required BuildContext context}) async {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile = await picker.pickImage(source: selectedFileOption == AppString.gallery ? ImageSource.gallery : ImageSource.camera);
    if (pickedFile != null) {
      selectedCoverPicImageName = pickedFile.name;
      selectedCoverPicImageInBytes = await pickedFile.readAsBytes();
      selectedCoverPicImageExtension = getFileExtension(selectedCoverPicImageName!);
      uploadCustomerCoverPic(customerUserId, context);
      notifyListeners();
    }
  }

  String getFileExtension(String filename) {
    return filename.split('.').last;
  }

  Future uploadCustomerProfilePic(String customerUserId, String trainerId, BuildContext context) async {
    try {
      Loader.show(context);
      String baseImage = base64Encode(selectedImageInBytes!);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerProfilePicUpload,
        params: {
          "CustomerUserId": customerUserId,
          "ProfilePic": baseImage,
          "Extension": selectedImageExtension!,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        selectedImageName = null;
        selectedImageExtension = null;
        selectedImageInBytes = null;
        Future.wait([
          customerProfileApiCall(customerUserId: customerUserId, trainerId: trainerId, context: context),
          communityProfile(context: context),
        ]);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      Loader.hide(context);
    } catch (e) {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  Future uploadCustomerCoverPic(String customerUserId, BuildContext context) async {
    try {
      String baseImage = base64Encode(selectedCoverPicImageInBytes!);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerCoverPicUpload,
        params: {
          "CustomerUserId": customerUserId,
          "CoverPic": baseImage,
          "Extension": selectedCoverPicImageExtension!,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        /*selectedCoverPicImageInBytes = null;
        selectedCoverPicImageExtension = null;
        selectedCoverPicImageName = null; */
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  Future checkCurrentUser() async {
    String? customerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID");
    setCustomerUserId(customerUserId!);
    notifyListeners();
  }

// -------------------- Edit Customer Profile Section Start -------------------------
  CustomerProfileModel? customerProfileModel;

  Future customerProfileApiCall({required String customerUserId, required String trainerId, required BuildContext context}) async {
    setLoading(true);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().customerProfile,
      params: {
        "CustomerUserId": customerUserId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      final customerProfileModels = customerProfileModelFromJson(jsonResponse.data!);
      customerProfileModel = customerProfileModels;
      notifyListeners();
      mujjafarLog("customerProfilePic: shard: ${customerProfileModel?.customerProfilePic ?? ""}");
      saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", customerProfileModel?.customerProfilePic ?? "");
      saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", customerProfileModel?.customerFirstName ?? "");
      saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", customerProfileModel?.customerUserId ?? "");
      await initializeData();
      setLoading(false);
      notifyListeners();
    } else {
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Error", jsonResponse.message!);
    }
  }

  Future initializeData() async {
    firstNameController.text = customerProfileModel?.customerFirstName ?? "";
    lastNameController.text = customerProfileModel?.customerLastName ?? "";
    birthDateController.text = customerProfileModel?.customerDOB ?? "";
    emailController.text = customerProfileModel?.customerEmail ?? "";
    motivationMsgController.text = customerProfileModel?.motivationStatus ?? "";
    weightController.text = customerProfileModel?.customerWeightKg ?? "";
    heightController.text = customerProfileModel?.customerHeight ?? "";
    address1Controller.text = customerProfileModel?.customerStreetAddr1 ?? "";
    address2Controller.text = customerProfileModel?.customerStreetAddr2 ?? "";
    lankMarkController.text = customerProfileModel?.customerLandmark ?? "";
    cityController.text = customerProfileModel?.customerCity ?? "";
    stateController.text = customerProfileModel?.customerState ?? "";
    countryController.text = customerProfileModel?.customerCountry ?? "";
    pinCodeController.text = customerProfileModel?.customerPincode ?? "";
    contactPersonFirstNameController.text = (customerProfileModel?.customerEmergencyFirstName ?? "").trim();
    contactPersonLastNameController.text = customerProfileModel?.customerEmergencyLastName ?? "";
    contactPersonPhoneController.text = customerProfileModel?.customerEmergencyPhoneNo ?? "";
    contactPersonEmailController.text = customerProfileModel?.customerEmergencyEmail ?? "";
    contactPersonRelationController.text = customerProfileModel?.customerEmergencyRelation ?? "";

    mujjafarLog("WeightController : ${weightController.text}");
    mujjafarLog("HeightController : ${heightController.text}");
    String gender = customerProfileModel?.customerGender ?? "";
    String genderValue = Utils().capitalizeFirstLetter(gender);
    if (genderValue == "Male") {
      changeGenderValueIndex(0);
    } else if (genderValue == "Female") {
      changeGenderValueIndex(1);
    } else {
      changeGenderValueIndex(2);
    }
    setLoading(false);
  }

  Future passUserDetailsApiCall(BuildContext context, String customerUserId) async {
    setDetailsSubmitStatus(true);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().editCustomerProfile,
        params: {
          "CustomerUserId": customerUserId,
          "CustomerFirstName": firstNameController.text,
          "CustomerLastName": lastNameController.text,
          "CustomerDOB": birthDateController.text,
          "MotivationStatus": motivationMsgController.text,
          "CustomerGender": _selectedGender,
          "CustomerEmail": emailController.text,
          "CustomerHeight": heightController.text.replaceAll("ft", "").trim(),
          "CustomerWeight": weightController.text.replaceAll("kg", "").trim(),
          "CustomerStreetAddr1": address1Controller.text,
          "CustomerStreetAddr2": address2Controller.text,
          "CustomerLandmark": lankMarkController.text,
          "CustomerCity": cityController.text,
          "CustomerState": stateController.text,
          "CustomerPincode": pinCodeController.text,
          "CustomerCountry": countryController.text,
          "CustomerEmergencyFirstName": contactPersonFirstNameController.text,
          "CustomerEmergencyLastName": contactPersonLastNameController.text,
          "CustomerEmergencyPhoneNo": contactPersonPhoneController.text,
          "CustomerEmergencyEmail": contactPersonEmailController.text,
          "CustomerEmergencyRelation": contactPersonRelationController.text,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        setDetailsSubmitStatus(false);
        if (context.mounted) Navigator.pop(context);
      } else {
        setDetailsSubmitStatus(false);
        if (context.mounted) Utils().showErrorMessage(context, "Invalid Details", jsonResponse.message!);
      }
    } on PlatformException catch (e) {
      setDetailsSubmitStatus(false);
      if (context.mounted) Utils().showErrorMessage(context, "Message", e.toString());
    }
  }

  detailsValidation(BuildContext context, GlobalKey<FormState> formKey, String customerUserId) {
    final isValid = formKey.currentState!.validate();
    if (isValid) {
      if (firstNameController.text.isNotEmpty || lastNameController.text.isNotEmpty) {
        if (birthDateController.text.isNotEmpty) {
          passUserDetailsApiCall(context, customerUserId);
        } else {
          Utils().showErrorMessage(context, "Invalid Details", "Kindly select date of birth");
        }
      } else {
        Utils().showErrorMessage(context, "Invalid Details", "Kindly enter firstname or lastname");
      }
    } else {
      Utils().showErrorMessage(context, "Invalid Details", "Kindly fill all details correctly");
    }
  }

// -------------------- Edit Customer Profile Section End -------------------------

  void resetCommunityViewModelValues() {
    selectedImageName = null;
    selectedImageExtension = null;
    selectedImageInBytes = null;
    selectedCoverPicImageInBytes = null;
    selectedCoverPicImageExtension = null;
    selectedCoverPicImageName = null;
    titleController.text = "";
    fullNameController.text = "";
    textPostTextController.text = "";
    titleController.text = "";
    periodController.text = "";
  }

  ///-----------------------------------------New UI Of Edit profile ---------------------------------------------------///

  String customerUserId = '';
  String trainerId = '';
  String customerUserType = '';

  void initData({required String customerUserId, required String trainerId, required String customerUserType}) {
    this.customerUserId = customerUserId;
    this.trainerId = trainerId;
    this.customerUserType = customerUserType;
  }

  Future<void> selectDOB(BuildContext context) async {
    final date = await showDatePicker(context: context, firstDate: DateTime(1950), lastDate: DateTime.now(), locale: context.locale);
    if (date != null) {
      birthDateController.text = DateFormat('dd/MM/yyyy').format(date);
      notifyListeners();
    }
  }

  void initFields() {
    fullNameController.text = "${customerProfileModel?.customerFirstName} ${customerProfileModel?.customerLastName}";
    fullNameController.text = fullNameController.text.split(' ').toSet().toList().join(' ');
    birthDateController.text = customerProfileModel?.customerDOB ?? "";
    emailController.text = customerProfileModel?.customerEmail ?? "";
    final h = double.tryParse(customerProfileModel?.customerHeight.replaceAll('ft', '').trim() ?? '') ?? 0.0;
    final height = (h * 30.48).roundToDouble().toStringAsFixed(2);
    heightController.text = height;
    final weight = double.tryParse(customerProfileModel?.customerWeightKg.replaceAll('kg', '').trim() ?? '')?.toStringAsFixed(2) ?? '0.0';
    weightController.text = weight;
    selectGenderDropDown = genderList.firstWhereOrNull((element) => element.value.toLowerCase() == customerProfileModel!.customerGender.toLowerCase());
    address1Controller.text = customerProfileModel?.customerStreetAddr1 ?? "";
    lankMarkController.text = customerProfileModel?.customerLandmark ?? "";
    stateController.text = customerProfileModel?.customerState ?? "";
    pinCodeController.text = customerProfileModel?.customerPincode ?? "";
    contactPersonFirstNameController.text = "${customerProfileModel?.customerEmergencyFirstName} ${customerProfileModel?.customerEmergencyLastName}".trim();
    contactPersonPhoneController.text = customerProfileModel?.customerEmergencyPhoneNo ?? '';
    contactPersonEmailController.text = customerProfileModel?.customerEmergencyEmail ?? '';
    contactPersonRelationController.text = customerProfileModel?.customerEmergencyRelation ?? '';
  }

  Future submitProfileForm(BuildContext context, String customerUserId) async {
    context = navigatorKey.currentContext ?? context;
    if (fullNameController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterFullName, color: Colors.amber);
      return;
    } else if (birthDateController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectBirthDate, color: Colors.amber);
      return;
    } else if (weightController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterWeightMsg, color: Colors.amber);
      return;
    } else if (heightController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, "${AppString.enter} ${AppString.heightInCm}", color: Colors.amber);
      return;
    } else if (emailController.text.trim().isEmpty || !Utils().isEmailValid(emailController.text.trim())) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterEmail, color: Colors.amber);
      return;
    }

    String height = '';
    try {
      var text = double.tryParse(heightController.text) ?? 0.0;
      height = (text / 30.48).toStringAsFixed(2);
    } catch (_) {}

    String firstName = '';
    String lastName = '';
    try {
      var text = fullNameController.text.trim().split(' ');
      firstName = text.first;
      lastName = text.last;
    } catch (_) {}

    Loader.show(context);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().editCustomerProfile,
        params: {
          "CustomerUserId": customerUserId,
          "CustomerFirstName": firstName,
          "CustomerLastName": lastName,
          "CustomerDOB": birthDateController.text,
          "MotivationStatus": motivationMsgController.text,
          "CustomerGender": selectGenderDropDown?.value ?? "Male",
          "CustomerEmail": emailController.text,
          "CustomerHeight": height,
          "CustomerWeight": weightController.text.replaceAll("kg", "").trim(),
          "CustomerStreetAddr1": address1Controller.text,
          "CustomerStreetAddr2": '',
          "CustomerLandmark": lankMarkController.text,
          "CustomerCity": cityController.text,
          "CustomerState": stateController.text,
          "CustomerPincode": pinCodeController.text,
          "CustomerCountry": countryController.text,
          "CustomerEmergencyFirstName": contactPersonFirstNameController.text,
          "CustomerEmergencyLastName": contactPersonLastNameController.text,
          "CustomerEmergencyPhoneNo": contactPersonPhoneController.text,
          "CustomerEmergencyEmail": contactPersonEmailController.text,
          "CustomerEmergencyRelation": contactPersonRelationController.text,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        setDetailsSubmitStatus(false);
        communityProfile(context: context);
        Loader.hide(context);
        if (context.mounted) Navigator.pop(context);
        if (context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      } else {
        Loader.hide(context);
        if (context.mounted) Utils().showErrorMessage(context, "Invalid Details", jsonResponse.message!);
      }
    } on PlatformException catch (e) {
      Loader.hide(context);
      if (context.mounted) Utils().showErrorMessage(context, "Message", e.toString());
    }
  }

  Future communityProfile({required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityProfile,
        params: {
          "ProfileUserId": customerUserId,
          "CustomerUserId": customerUserId,
          "CustomerUserType": customerUserType,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final communityProfileModels = communityProfileModelFromJson(jsonResponse.data!);
        communityProfileModel = communityProfileModels;
        saveStringToSharedPreferences("CUSTOMER_PROFILE_PIC", communityProfileModels.customerUserProfilePic);
        saveStringToSharedPreferences("CUSTOMER_EMAIL_ID", communityProfileModels.customerEmailId);
        saveStringToSharedPreferences("CUSTOMER_COVER_PIC", communityProfileModels.customerUserCoverPic);
        saveStringToSharedPreferences("CUSTOMER_FIRST_NAME", communityProfileModels.customerUserName);
        saveStringToSharedPreferences("CUSTOMER_LAST_NAME", '');
        saveStringToSharedPreferences("CUSTOMER_GENDER", communityProfileModels.customerUserGender);
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  MyTimeLineModel? myTimeLineModel;
  List<AllPost> allPost = [];
  ScrollController controller = ScrollController();
  int pageNo = 1;
  bool isLoadingMore = true;

  setLoadingMore(bool value) {
    isLoadingMore = value;
    notifyListeners();
  }

  ///Api calls
  void parallelApiCall({required BuildContext context}) {
    pageNo = 1;
    allPost.clear();
    setLoadingMore(true);
    Future.wait([
      communityProfile(context: context),
      myTimeLine(context: context),
    ]);
    paginatePosts(context: context);
  }

  void paginatePosts({required BuildContext context}) {
    controller.addListener(() async {
      if (controller.position.pixels == controller.position.maxScrollExtent) {
        pageNo++;
        setLoadingMore(true);
        debugPrint('len====>${int.parse(myTimeLineModel!.totalCount)}');
        debugPrint('len====>${allPost.length}');
        if (myTimeLineModel != null && allPost.length < int.parse(myTimeLineModel!.totalCount)) {
          await myTimeLine(context: context);
        }
        if (myTimeLineModel != null && int.parse(myTimeLineModel!.totalCount) == myTimeLineModel!.allPost.length || myTimeLineModel!.allPost.isEmpty) {
          setLoadingMore(false);
          notifyListeners();
        }
      }
    });
    setLoadingMore(false);
    notifyListeners();
  }

  Future myTimeLine({required BuildContext context}) async {
    try {
      setPostLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().myTimeLine,
        params: {
          "CustomerUserId": customerUserId,
          "ProfileUserId": customerUserId,
          "Filter": "",
          "CustomerUserType": customerUserType.isEmpty ? "Customer" : customerUserType,
          "PageNo": pageNo,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        myTimeLineModel = myTimeLineModelFromJson(jsonResponse.data!);
        allPost.addAll(myTimeLineModel!.allPost);
        setPostLoading(false);
        notifyListeners();
      } else {
        setPostLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setPostLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  Future deletePost({required BuildContext context, required String postId}) async {
    try {
      setPostLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().deletePost,
        params: {
          "PostId": postId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Utils().showSuccessMessage(context, AppString.successMsg, jsonResponse.message!);
        allPost.removeWhere((element) => element.postId == postId);
        setPostLoading(false);
        setLoadingMore(false);
        notifyListeners();
      } else {
        setPostLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setPostLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  //  ------------------Comments Section ----------------
  bool commentLoading = true;

  void setCommentLoading(bool value) {
    commentLoading = value;
    notifyListeners();
  }

  Comment comment = Comment();

  Future<void> commentList(String postId, BuildContext context) async {
    setCommentLoading(true);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityCommentsUrl,
        params: {
          "PageNo": '1',
          "PostId": postId,
          'CustomerUserId': customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        comment = Comment();
        comment = commentFromJson(jsonResponse.data!);
        notifyListeners();
      }
      setCommentLoading(false);
    } catch (e) {
      Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      setCommentLoading(false);
      debugPrint('fetchCommunityCommentsDetails==>$e');
    }
  }

  final commentController = TextEditingController();

  Future<bool> addComment({required String postId, required String commentId, required BuildContext context}) async {
    if (commentController.text.isEmpty) {
      return false;
    }
    setCommentLoading(true);
    try {
      FocusScope.of(context).unfocus();
      await NetworkManager.makeAPICall(
        path: ApiConstants().communityPostCommentUrl,
        params: {
          "PostId": postId,
          "CustomerUserId": customerUserId,
          "Comment": commentController.text.trim(),
          "ParentCommentId": commentId,
        },
      );
      commentController.clear();
      await commentList(postId, context);
      setCommentLoading(false);
      return true;
    } catch (e) {
      Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      setCommentLoading(false);
      debugPrint('communityPostComment==>$e');
      return false;
    }
  }

  Future<void> deleteComment({required String postId, required String commentId, required BuildContext context}) async {
    setCommentLoading(true);
    try {
      FocusScope.of(context).unfocus();
      commentController.clear();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityCommentDeleteUrl,
        params: {
          "CommentId": commentId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        await commentList(postId, context);
        setCommentLoading(false);
        notifyListeners();
      } else {
        Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      }
      setCommentLoading(false);
    } catch (e) {
      Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      setCommentLoading(false);
      debugPrint('communityPostComment==>$e');
    }
  }

  void logout(BuildContext context) {
    clearAllData();
    final workoutModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    workoutModel.cancelTimer();
    workoutModel.markCheckout(context);
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
  }

  Future<void> customerDelete({required String customerUserId, required BuildContext context}) async {
    try {
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerDelete,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        logout(context);
        notifyListeners();
      } else {
        Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      }
      Loader.hide(context);
    } catch (e) {
      Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      Loader.hide(context);
      debugPrint('communityPostComment==>$e');
    }
  }

  Future<void> blockUser({required BuildContext context}) async {
    try {
      FocusScope.of(context).unfocus();
      commentController.clear();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityBlockUser,
        params: {
          "CustomerUserId": customerUserId,
          "ProfileUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        if (response["is_blocked"] == "!") {
          Utils().toastMessage(message: "User blocked", backgroundColor: Colors.green);
        } else {
          Utils().toastMessage(message: "Unable to block", backgroundColor: Colors.red);
        }
        notifyListeners();
      } else {
        Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      }
    } catch (e) {
      Utils().toastMessage(message: AppString.somethingWentWrong, backgroundColor: Colors.red);
      debugPrint('communityPostComment==>$e');
    }
  }
}
