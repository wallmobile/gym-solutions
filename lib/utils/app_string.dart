import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppString {
  //  ------------------------------- Font Family Section  ---------------------------------
  static const String font = "Poppins";

  //  ------------------------------- Flavors  Section Start ---------------------------------

  // Strong Kiddo

  static const String ydlLifePackageName = "com.ydl.ydllifecustomerapp";

  static const String betrFitPackageName = "com.ydl.betrfit";



  static const String betrFitApiKey = "j9AWcxFn7PPhg1DHX8q/pBMOQIDaWVYF92Bd0WkjftQ=";

//  ------------------------------- Flavors Section End ---------------------------------
  static List<Map<String, dynamic>> languageOptions = [
    {"locale": const Locale("en", "US"), "image": AppString.englishImg, "name": AppString.english},
    {"locale": const Locale("th", "TH"), "image": AppString.thaiImg, "name": AppString.thai},
    {"locale": const Locale("id", "ID"), "image": AppString.indonesiaImg, "name": AppString.indonesian},
    {"locale": const Locale("ja", "JP"), "image": AppString.japanImg, "name": AppString.japanese},
    {"locale": const Locale("hi", "IN"), "image": AppString.indiaImg, "name": AppString.hindi},
    {"locale": const Locale("mr", "IN"), "image": AppString.indiaImg, "name": AppString.marathi},
    {"locale": const Locale("gu", "IN"), "image": AppString.indiaImg, "name": AppString.gujarati},
    {"locale": const Locale("ta", "IN"), "image": AppString.indiaImg, "name": AppString.tamil},
    {"locale": const Locale("te", "IN"), "image": AppString.indiaImg, "name": AppString.telugu},
    {"locale": const Locale("pa", "IN"), "image": AppString.indiaImg, "name": AppString.punjabi},
    {"locale": const Locale("kn", "IN"), "image": AppString.indiaImg, "name": AppString.kannada},
    {"locale": const Locale("ml", "IN"), "image": AppString.indiaImg, "name": AppString.malayalam},
    {"locale": const Locale("or", "IN"), "image": AppString.indiaImg, "name": AppString.oriya},
    {"locale": const Locale("fr", "FR"), "image": AppString.frenchImg, "name": AppString.french},
    {"locale": const Locale('ar', 'AE'), "image": AppString.uaeImg, "name": AppString.arabic},
  ];

//  -------------------------------  Language Section Start ---------------------------------

//  -------------------------------  Language Section End ---------------------------------

//  -------------------------------  String Section Start ---------------------------------
  // Don't Convert below Strings in different Languages

  static const String hardCodeAppVersion = ".503";
  static const String hardCodeSoftwareVersion = "1.0.0.503-19.03.25";
  static const String termsAndPrivacyPolicyLink = "https://crm.proultimategyms.in/privacy-policy/";
  static const String referenceDataLink = "https://crm.proultimategyms.in/app-reference-data/";

  static const String report = "Report";
  static const String deletePost = "Delete Post";
  static const String block = "Block";
  static const String readMore = "read more";
  static const String readLess = " read less";

// change below in different Languages

  static const String trackYourWorkoutKey = "trackYourWorkout";
  static String get trackYourWorkout => tr(trackYourWorkoutKey);

  static const String foodNameKey = "foodName";
  static String get foodName => tr(foodNameKey);

  static const String hindiKey = "hindi";
  static String get hindi => tr(hindiKey);

  static const String marathiKey = "marathi";
  static String get marathi => tr(marathiKey);

  static const String gujaratiKey = "gujarati";
  static String get gujarati => tr(gujaratiKey);

  static const String tamilKey = "tamil";
  static String get tamil => tr(tamilKey);

  static const String teluguKey = "telugu";
  static String get telugu => tr(teluguKey);

  static const String punjabiKey = "punjabi";
  static String get punjabi => tr(punjabiKey);

  static const String kannadaKey = "kannada";
  static String get kannada => tr(kannadaKey);

  static const String oriyaKey = "oriya";
  static String get oriya => tr(oriyaKey);

  static const String frenchKey = "french";
  static String get french => tr(frenchKey);

  static const String arabicKey = "arabic";
  static String get arabic => tr(arabicKey);

  static const String malayalamKey = "malayalam";
  static String get malayalam => tr(malayalamKey);

  static const String trackYourDietKey = "trackYourDiet";
  static String get trackYourDiet => tr(trackYourDietKey);

  static const String workoutNameKey = "workoutName";
  static String get workoutName => tr(workoutNameKey);

  static const String dietTKey = "dietT";
  static String get dietT => tr(dietTKey);

  static const String addFoodKey = "addFood";
  static String get addFood => tr(addFoodKey);

  static const String workoutKey = "workout";
  static String get workout => tr(workoutKey);

  static const String habitTrackerKey = "habitTracker";
  static String get habitTracker => tr(habitTrackerKey);

  static const String dailyKey = "daily";
  static String get daily => tr(dailyKey);

  static const String weeklyKey = "weekly";
  static String get weekly => tr(weeklyKey);

  static const String monthlyKey = "monthly";
  static String get monthly => tr(monthlyKey);

  static const String optionalKey = "optional";
  static String get optional => tr(optionalKey);

  static const String durationKey = "duration";
  static String get duration => tr(durationKey);

  static const String colorKey = "color";
  static String get color => tr(colorKey);

  static const String repeatKey = "repeat";
  static String get repeat => tr(repeatKey);

  static const String repeatFrequencyHintKey = "repeatFrequencyHint";
  static String get repeatFrequencyHint => tr(repeatFrequencyHintKey);

  static const String frequencyKey = "frequency";
  static String get frequency => tr(frequencyKey);

  static const String timesAWeekKey = "timesAWeek";
  static String get timesAWeek => tr(timesAWeekKey);

  static const String everyMonthOnKey = "everyMonthOn";
  static String everyMonthOn(String days) => tr(everyMonthOnKey, args: [days]);

  static const String saveKey = "save";
  static String get save => tr(saveKey);

  static const String meditateKey = "meditate";
  static String get meditate => tr(meditateKey);

  static const String pdfLinkNotValidKey = "pdfLinkNotValid";
  static String get pdfLinkNotValid => tr(pdfLinkNotValidKey);

  static const String dietInsightKey = "dietInsight";
  static String get dietInsight => tr(dietInsightKey);

  static const String selectCategoryKey = "selectCategory";
  static String get selectCategory => tr(selectCategoryKey);

  static const String englishKey = "english";
  static String get english => tr(englishKey);

  static const String thaiKey = "thai";
  static String get thai => tr(thaiKey);

  static const String japaneseKey = "japanese";
  static String get japanese => tr(japaneseKey);

  static const String indonesianKey = "indonesian";
  static String get indonesian => tr(indonesianKey);

  static const String changeThemeKey = "changeTheme";
  static String get changeTheme => tr(changeThemeKey);

  static const String comingSoonTitleKey = "comingSoonTitle";
  static String get comingSoonTitle => tr(comingSoonTitleKey);

  static const String comingSoonDescriptionKey = "comingSoonDescription";
  static String get comingSoonDescription => tr(comingSoonDescriptionKey);

  static const String loadingKey = "loading";
  static String get loading => tr(loadingKey);

  static const String enterKey = "enter";
  static String get enter => tr(enterKey);

  static const String kidsGymCenterKey = "kidsGymCenter";
  static String get kidsGymCenter => tr(kidsGymCenterKey);

  static const String loginNowKey = "loginNow";
  static String get loginNow => tr(loginNowKey);

  static const String loginKey = "login";
  static String get login => tr(loginKey);

  static const String signUpKey = "signUp";
  static String get signUp => tr(signUpKey);

  static const String quoteKey = "quote";
  static String get quote => tr(quoteKey);

  static const String quoteAuthKey = "quoteAuth";
  static String get quoteAuth => tr(quoteAuthKey);

  static const String shareKey = "share";
  static String get share => tr(shareKey);

  static const String sendOtpKey = "sendOtp";
  static String get sendOtp => tr(sendOtpKey);

  static const String verifyOtpKey = "verifyOtp";
  static String get verifyOtp => tr(verifyOtpKey);

  static const String appVersionKey = "appVersion";
  static String get appVersion => tr(appVersionKey);

  static const String softwareVersionKey = "softwareVersion";
  static String get softwareVersion => tr(softwareVersionKey);

  static const String homeKey = "home";
  static String get home => tr(homeKey);

  static const String waterKey = "water";
  static String get water => tr(waterKey);

  static const String dailyWaterInMlKey = "dailyWaterInMl";
  static String get dailyWaterInMl => tr(dailyWaterInMlKey);

  static const String waterTargetKey = "waterTarget";
  static String get waterTarget => tr(waterTargetKey);

  static const String weightTrackerKey = "weightTracker";
  static String get weightTracker => tr(weightTrackerKey);

  static const String qrScanKey = "qrScan";
  static String get qrScan => tr(qrScanKey);

  static const String mobileNumberKey = "mobileNumber";
  static String get mobileNumber => tr(mobileNumberKey);

  static const String enterMobileNumberKey = "enterMobileNumber";
  static String get enterMobileNumber => tr(enterMobileNumberKey);

  static const String enterPasswordKey = "enterPassword";
  static String get enterPassword => tr(enterPasswordKey);

  static const String privacyPolicyMessageKey = "privacyPolicyMessage";
  static String get privacyPolicyMessage => tr(privacyPolicyMessageKey);

  static const String getReferenceCodeKey = "getReferenceCode";
  static String get getReferenceCode => tr(getReferenceCodeKey);

  static const String enterOtpKey = "enterOtp";
  static String get enterOtp => tr(enterOtpKey);

  static const String pleaseLoginToContinueKey = "pleaseLoginToContinue";
  static String get pleaseLoginToContinue => tr(pleaseLoginToContinueKey);

  static const String selectFitnessCenterKey = "selectFitnessCenter";
  static String get selectFitnessCenter => tr(selectFitnessCenterKey);

  static const String searchFitnessCenterKey = "searchFitnessCenter";
  static String get searchFitnessCenter => tr(searchFitnessCenterKey);

  static const String noKey = "no";
  static String get no => tr(noKey);

  static const String yesKey = "yes";
  static String get yes => tr(yesKey);

  static const String okayKey = "okay";
  static String get okay => tr(okayKey);

  static const String openKey = "open";
  static String get open => tr(openKey);

  static const String openNowKey = "openNow";
  static String get openNow => tr(openNowKey);

  static const String closedKey = "closed";
  static String get closed => tr(closedKey);

  static const String closesAtKey = "closesAt";
  static String get closesAt => tr(closesAtKey);

  static const String cancelKey = "cancel";
  static String get cancel => tr(cancelKey);

  static const String bookNowKey = "bookNow";
  static String get bookNow => tr(bookNowKey);

  static const String classIsFullKey = "classIsFull";
  static String get classIsFull => tr(classIsFullKey);

  static const String bookedKey = "booked";
  static String get booked => tr(bookedKey);

  static const String cookedKey = "cooked";
  static String get cooked => tr(cookedKey);

  static const String rawKey = "raw";
  static String get raw => tr(rawKey);

  static const String letsGoSocialKey = "letsGoSocial";
  static String get letsGoSocial => tr(letsGoSocialKey);

  static const String socialLinksKey = "socialLinks";
  static String get socialLinks => tr(socialLinksKey);

  static const String facilitiesKey = "facilities";
  static String get facilities => tr(facilitiesKey);

  static const String classesKey = "classes";
  static String get classes => tr(classesKey);

  static const String totalClassesCompletedKey = "totalClassesCompleted";
  static String get totalClassesCompleted => tr(totalClassesCompletedKey);

  static const String galleryKey = "gallery";
  static String get gallery => tr(galleryKey);

  static const String addDiaryKey = "addDiary";
  static String get addDiary => tr(addDiaryKey);

  static const String editDiaryKey = "editDiary";
  static String get editDiary => tr(editDiaryKey);

  static const String challengeDescriptionKey = "challengeDescription";
  static String get challengeDescription => tr(challengeDescriptionKey);

  static const String challengesKey = "challenges";
  static String get challenges => tr(challengesKey);

  static const String recipesKey = "recipes";
  static String get recipes => tr(recipesKey);

  static const String allRecipesKey = "allRecipes";
  static String get allRecipes => tr(allRecipesKey);

  static const String minKey = "min";
  static String get min => tr(minKey);

  static const String kcalKey = "kcal";
  static String get kcal => tr(kcalKey);

  static const String caloriesKey = "calories";
  static String get calories => tr(caloriesKey);

  static const String proteinsKey = "proteins";
  static String get proteins => tr(proteinsKey);

  static const String carbsKey = "carbs";
  static String get carbs => tr(carbsKey);

  static const String fatsKey = "fats";
  static String get fats => tr(fatsKey);

  static const String fiberKey = "fiber";
  static String get fiber => tr(fiberKey);

  static const String gmKey = "gm";
  static String get gm => tr(gmKey);

  static const String transformationsKey = "transformations";
  static String get transformations => tr(transformationsKey);

  static const String certificatesKey = "certificates";
  static String get certificates => tr(certificatesKey);

  static const String awardsKey = "awards";
  static String get awards => tr(awardsKey);

  static const String discoverKey = "discover";
  static String get discover => tr(discoverKey);

  static const String specialityKey = "speciality";
  static String get speciality => tr(specialityKey);

  static const String paymentDetailsKey = "paymentDetails";
  static String get paymentDetails => tr(paymentDetailsKey);

  static const String checkKey = "check";
  static String get check => tr(checkKey);

  static const String checkThemOutKey = "checkThemOut";
  static String get checkThemOut => tr(checkThemOutKey);

  static const String youHaveWonKey = "youHaveWon";
  static String get youHaveWon => tr(youHaveWonKey);

  static const String browsePersonalisedPlansKey = "browsePersonalisedPlans";
  static String get browsePersonalisedPlans => tr(browsePersonalisedPlansKey);

  static const String noTransformationsKey = "noTransformations";
  static String get noTransformations => tr(noTransformationsKey);

  static const String maintainYourDiaryKey = "maintainYourDiary";
  static String get maintainYourDiary => tr(maintainYourDiaryKey);

  static const String myCoachKey = "myCoach";
  static String get myCoach => tr(myCoachKey);

  static const String beneficiaryNameKey = "beneficiaryName";
  static String get beneficiaryName => tr(beneficiaryNameKey);

  static const String bankNameKey = "bankName";
  static String get bankName => tr(bankNameKey);

  static const String branchNameKey = "branchName";
  static String get branchName => tr(branchNameKey);

  static const String accountNumberKey = "accountNumber";
  static String get accountNumber => tr(accountNumberKey);

  static const String ifscCodeKey = "ifscCode";
  static String get ifscCode => tr(ifscCodeKey);

  static const String upiIdKey = "upiId";
  static String get upiId => tr(upiIdKey);

  static const String scheduleByKey = "scheduleBy";
  static String get scheduleBy => tr(scheduleByKey);

  static const String liveSessionKey = "liveSession";
  static String get liveSession => tr(liveSessionKey);

  static const String homeWorkKey = "homeWork";
  static String get homeWork => tr(homeWorkKey);

  static const String areYouSureKey = "areYouSure";
  static String get areYouSure => tr(areYouSureKey);

  static const String areYouSureBlockingUserKey = "areYouSureBlockingUser";
  static String get areYouSureBlockingUser => tr(areYouSureBlockingUserKey);

  static const String areYouSureToDeletePostKey = "areYouSureToDeletePost";
  static String get areYouSureToDeletePost => tr(areYouSureToDeletePostKey);

  static const String areYouSureToTrackTaskKey = "areYouSureToTrackTask";
  static String get areYouSureToTrackTask => tr(areYouSureToTrackTaskKey);

  static const String programMessageKey = "programMessage";
  static String get programMessage => tr(programMessageKey);

  static const String areYouSureToDeleteNoteKey = "areYouSureToDeleteNote";
  static String get areYouSureToDeleteNote => tr(areYouSureToDeleteNoteKey);

  static const String messageKey = "message";
  static String get message => tr(messageKey);

  static const String invalidLinkKey = "invalidLink";
  static String get invalidLink => tr(invalidLinkKey);

  static const String otpNotMatchKey = "otpNotMatch";
  static String get otpNotMatch => tr(otpNotMatchKey);

  static const String logOutKey = "logOut";
  static String get logOut => tr(logOutKey);

  static const String logOutAppKey = "logOutApp";
  static String get logOutApp => tr(logOutAppKey);

  static const String currentLevelKey = "currentLevel";
  static String get currentLevel => tr(currentLevelKey);

  static const String viewClassesScheduleKey = "viewClassesSchedule";
  static String get viewClassesSchedule => tr(viewClassesScheduleKey);

  static const String viewImageKey = "viewImage";
  static String get viewImage => tr(viewImageKey);

  static const String viewVideoKey = "viewVideo";
  static String get viewVideo => tr(viewVideoKey);

  static const String nextLevelKey = "nextLevel";
  static String get nextLevel => tr(nextLevelKey);

  static const String legendLevelKey = "legendLevel";
  static String get legendLevel => tr(legendLevelKey);

  static const String homeWorkTasksKey = "homeWorkTasks";
  static String get homeWorkTasks => tr(homeWorkTasksKey);

  static const String classesNotAvailableKey = "classesNotAvailable";
  static String get classesNotAvailable => tr(classesNotAvailableKey);

  static const String seeAllKey = "seeAll";
  static String get seeAll => tr(seeAllKey);

  static const String homeWorkTask1Key = "homeWorkTask1";
  static String get homeWorkTask1 => tr(homeWorkTask1Key);

  static const String viewTaskKey = "viewTask";
  static String get viewTask => tr(viewTaskKey);

  static const String gallerySectionKey = "gallerySection";
  static String get gallerySection => tr(gallerySectionKey);

  static const String checkYourActivityUpdatesKey = "checkYourActivityUpdates";
  static String get checkYourActivityUpdates => tr(checkYourActivityUpdatesKey);

  static const String ourFundamentalAspectsKey = "ourFundamentalAspects";
  static String get ourFundamentalAspects => tr(ourFundamentalAspectsKey);

  static const String scanQrCodeKey = "scanQrCode";
  static String get scanQrCode => tr(scanQrCodeKey);

  static const String currentLevelUpperCaseKey = "currentLevelUpperCase";
  static String get currentLevelUpperCase => tr(currentLevelUpperCaseKey);

  static const String tasksKey = "tasks";
  static String get tasks => tr(tasksKey);

  static const String invalidKey = "invalid";
  static String get invalid => tr(invalidKey);

  static const String taskIsAlreadyCompletedKey = "taskIsAlreadyCompleted";
  static String get taskIsAlreadyCompleted => tr(taskIsAlreadyCompletedKey);

  static const String referenceCodeKey = "referenceCode";
  static String get referenceCode => tr(referenceCodeKey);

  static const String enterReferenceCodeKey = "enterReferenceCode";
  static String get enterReferenceCode => tr(enterReferenceCodeKey);

  static const String rankKey = "rank";
  static String get rank => tr(rankKey);

  static const String startFitnessGoalKey = "startFitnessGoal";
  static String get startFitnessGoal => tr(startFitnessGoalKey);

  static const String trackNowKey = "trackNow";
  static String get trackNow => tr(trackNowKey);

  static const String pointsKey = "points";
  static String get points => tr(pointsKey);

  static const String leaderboardKey = "leaderboard";
  static String get leaderboard => tr(leaderboardKey);

  static const String uploadedOnKey = "uploadedOn";
  static String get uploadedOn => tr(uploadedOnKey);

  static const String playerOfTheDayKey = "playerOfTheDay";
  static String get playerOfTheDay => tr(playerOfTheDayKey);

  static const String postsKey = "posts";
  static String get posts => tr(postsKey);

  static const String postKey = "post";
  static String get post => tr(postKey);

  static const String notificationsKey = "notifications";
  static String get notifications => tr(notificationsKey);

  static const String myProfileFormKey = "myProfileForm";
  static String get myProfileForm => tr(myProfileFormKey);

  static const String myCheckUpsKey = "myCheckUps";
  static String get myCheckUps => tr(myCheckUpsKey);

  static const String myProgramsKey = "myPrograms";
  static String get myPrograms => tr(myProgramsKey);

  static const String membershipPlansKey = "membershipPlans";
  static String get membershipPlans => tr(membershipPlansKey);

  static const String resetMyGoalsKey = "resetMyGoals";
  static String get resetMyGoals => tr(resetMyGoalsKey);

  static const String coachProfileKey = "coachProfile";
  static String get coachProfile => tr(coachProfileKey);

  static const String startYourSessionKey = "startYourSession";
  static String get startYourSession => tr(startYourSessionKey);

  static const String viewMyProfileKey = "viewMyProfile";
  static String get viewMyProfile => tr(viewMyProfileKey);

  static const String aboutUsKey = "aboutUs";
  static String get aboutUs => tr(aboutUsKey);

  static const String termsAndPrivacyPolicyKey = "termsAndPrivacyPolicy";
  static String get termsAndPrivacyPolicy => tr(termsAndPrivacyPolicyKey);

  static const String directionKey = "direction";
  static String get direction => tr(directionKey);

  static const String contactUsKey = "contactUs";
  static String get contactUs => tr(contactUsKey);

  static const String webViewKey = "webView";
  static String get webView => tr(webViewKey);

  static const String refreshAppKey = "refreshApp";
  static String get refreshApp => tr(refreshAppKey);

  static const String shareAppKey = "shareApp";
  static String get shareApp => tr(shareAppKey);

  static const String contactUsDescriptionKey = "contactUsDescription";
  static String get contactUsDescription => tr(contactUsDescriptionKey);

  static const String postLinkKey = "postLink";
  static String get postLink => tr(postLinkKey);

  static const String descriptionKey = "description";
  static String get description => tr(descriptionKey);

  static const String motivationStatusKey = "motivationStatus";
  static String get motivationStatus => tr(motivationStatusKey);

  static const String writeHereKey = "writeHere";
  static String get writeHere => tr(writeHereKey);

  static const String likeKey = "like";
  static String get like => tr(likeKey);

  static const String commentKey = "comment";
  static String get comment => tr(commentKey);

  static const String selectOptionKey = "selectOption";
  static String get selectOption => tr(selectOptionKey);

  static const String photoKey = "photo";
  static String get photo => tr(photoKey);

  static const String addPhotoKey = "addPhoto";
  static String get addPhoto => tr(addPhotoKey);

  static const String likesKey = "likes";
  static String get likes => tr(likesKey);

  static const String communityKey = "community";
  static String get community => tr(communityKey);

  static const String addNewPostKey = "addNewPost";
  static String get addNewPost => tr(addNewPostKey);

  static const String addPostKey = "addPost";
  static String get addPost => tr(addPostKey);

  static const String myTimeLineKey = "myTimeLine";
  static String get myTimeLine => tr(myTimeLineKey);

  static const String myDiaryKey = "myDiary";
  static String get myDiary => tr(myDiaryKey);

  static const String videoKey = "video";
  static String get video => tr(videoKey);

  static const String addVideoKey = "addVideo";
  static String get addVideo => tr(addVideoKey);

  static const String cameraKey = "camera";
  static String get camera => tr(cameraKey);

  static const String qrScannerKey = "qrScanner";
  static String get qrScanner => tr(qrScannerKey);

  static const String commentsKey = "comments";
  static String get comments => tr(commentsKey);

  static const String typeCommentKey = "typeComment";
  static String get typeComment => tr(typeCommentKey);

  static const String pleaseTypeCommentKey = "pleaseTypeComment";
  static String get pleaseTypeComment => tr(pleaseTypeCommentKey);

  static const String replyKey = "reply";
  static String get reply => tr(replyKey);

  static const String deleteKey = "delete";
  static String get delete => tr(deleteKey);

  static const String deleteClientKey = "deleteClient";
  static String get deleteClient => tr(deleteClientKey);

  static const String deletingClientKey = "deletingClient";
  static String get deletingClient => tr(deletingClientKey);

  static const String unableToBookClassKey = "unableToBookClass";
  static String get unableToBookClass => tr(unableToBookClassKey);

  static const String subscriptionExpiredKey = "subscriptionExpired";
  static String get subscriptionExpired => tr(subscriptionExpiredKey);

  static const String profileKey = "profile";
  static String get profile => tr(profileKey);

  static const String editProfileKey = "editProfile";
  static String get editProfile => tr(editProfileKey);

  static const String editKey = "edit";
  static String get edit => tr(editKey);

  static const String firstNameKey = "firstName";
  static String get firstName => tr(firstNameKey);

  static const String lastNameKey = "lastName";
  static String get lastName => tr(lastNameKey);

  static const String weightKey = "weight";
  static String get weight => tr(weightKey);

  static const String heightKey = "height";
  static String get height => tr(heightKey);

  static const String cityKey = "city";
  static String get city => tr(cityKey);

  static const String updateWeightKey = "updateWeight";
  static String get updateWeight => tr(updateWeightKey);

  static const String addWaterKey = "addWater";
  static String get addWater => tr(addWaterKey);

  static const String countryKey = "country";
  static String get country => tr(countryKey);

  static const String enterFirstNameKey = "enterFirstName";
  static String get enterFirstName => tr(enterFirstNameKey);

  static const String enterLastNameKey = "enterLastName";
  static String get enterLastName => tr(enterLastNameKey);

  static const String selectBirthDateKey = "selectBirthDate";
  static String get selectBirthDate => tr(selectBirthDateKey);

  static const String selectDateKey = "selectDate";
  static String get selectDate => tr(selectDateKey);

  static const String birthDateKey = "birthDate";
  static String get birthDate => tr(birthDateKey);

  static const String totalExperienceKey = "totalExperience";
  static String get totalExperience => tr(totalExperienceKey);

  static const String termsAndConditionsKey = "termsAndConditions";
  static String get termsAndConditions => tr(termsAndConditionsKey);

  static const String viewChallengeKey = "viewChallenge";
  static String get viewChallenge => tr(viewChallengeKey);

  static const String genderKey = "gender";
  static String get gender => tr(genderKey);

  static const String birthdayKey = "birthday";
  static String get birthday => tr(birthdayKey);

  static const String emailIdKey = "emailId";
  static String get emailId => tr(emailIdKey);

  static const String phoneNumberKey = "phoneNumber";
  static String get phoneNumber => tr(phoneNumberKey);

  static const String saveDetailsKey = "saveDetails";
  static String get saveDetails => tr(saveDetailsKey);

  static const String saveMeasurementKey = "saveMeasurement";
  static String get saveMeasurement => tr(saveMeasurementKey);

  static const String addWeightKey = "addWeight";
  static String get addWeight => tr(addWeightKey);

  static const String seeReviewsKey = "seeReviews";
  static String get seeReviews => tr(seeReviewsKey);

  static const String enterYourEmailIdKey = "enterYourEmailId";
  static String get enterYourEmailId => tr(enterYourEmailIdKey);

  static const String enterYourMobileNumberKey = "enterYourMobileNumber";
  static String get enterYourMobileNumber => tr(enterYourMobileNumberKey);

  static const String experienceInYearsKey = "experienceInYears";
  static String get experienceInYears => tr(experienceInYearsKey);

  static const String somethingToShareKey = "somethingToShare";
  static String get somethingToShare => tr(somethingToShareKey);

  static const String writeDescriptionHereKey = "writeDescriptionHere";
  static String get writeDescriptionHere => tr(writeDescriptionHereKey);

  static const String addPhotoVideoKey = "addPhotoVideo";
  static String get addPhotoVideo => tr(addPhotoVideoKey);

  static const String enterDescriptionKey = "enterDescription";
  static String get enterDescription => tr(enterDescriptionKey);

  static const String writeMessageKey = "writeMessage";
  static String get writeMessage => tr(writeMessageKey);

  static const String uploadPostKey = "uploadPost";
  static String get uploadPost => tr(uploadPostKey);

  static const String addressLine1Key = "addressLine1";
  static String get addressLine1 => tr(addressLine1Key);

  static const String addressLine2Key = "addressLine2";
  static String get addressLine2 => tr(addressLine2Key);

  static const String landmarkKey = "landmark";
  static String get landmark => tr(landmarkKey);

  static const String stateKey = "state";
  static String get state => tr(stateKey);

  static const String pinCodeKey = "pinCode";
  static String get pinCode => tr(pinCodeKey);

  static const String addressKey = "address";
  static String get address => tr(addressKey);

  static const String emergencyContactDetailsKey = "emergencyContactDetails";
  static String get emergencyContactDetails => tr(emergencyContactDetailsKey);

  static const String diaryFileKey = "diaryFile";
  static String get diaryFile => tr(diaryFileKey);

  static const String viewFileKey = "viewFile";
  static String get viewFile => tr(viewFileKey);

  static const String communityFeedKey = "communityFeed";
  static String get communityFeed => tr(communityFeedKey);

  static const String dietAndRecallKey = "dietAndRecall";
  static String get dietAndRecall => tr(dietAndRecallKey);

  static const String signAndSymptomsKey = "signAndSymptoms";
  static String get signAndSymptoms => tr(signAndSymptomsKey);

  static const String foodAllowAndNotAllowKey = "foodAllowAndNotAllow";
  static String get foodAllowAndNotAllow => tr(foodAllowAndNotAllowKey);

  static const String medicineAndReportKey = "medicineAndReport";
  static String get medicineAndReport => tr(medicineAndReportKey);

  static const String miscellaneousNotesKey = "miscellaneousNotes";
  static String get miscellaneousNotes => tr(miscellaneousNotesKey);

  static const String contactPersonFirstNameKey = "contactPersonFirstName";
  static String get contactPersonFirstName => tr(contactPersonFirstNameKey);

  static const String contactPersonLastNameKey = "contactPersonLastName";
  static String get contactPersonLastName => tr(contactPersonLastNameKey);

  static const String contactPersonPhoneNumberKey = "contactPersonPhoneNumber";
  static String get contactPersonPhoneNumber => tr(contactPersonPhoneNumberKey);

  static const String contactPersonEmailKey = "contactPersonEmail";
  static String get contactPersonEmail => tr(contactPersonEmailKey);

  static const String relationContactPersonKey = "relationContactPerson";
  static String get relationContactPerson => tr(relationContactPersonKey);

  static const String checkInternetConnectionKey = 'checkInternetConnection';
  static String get checkInternetConnection => tr(checkInternetConnectionKey);

  static const String somethingWentWrongKey = "somethingWentWrong";
  static String get somethingWentWrong => tr(somethingWentWrongKey);

  static const String pleaseContactAdminKey = "pleaseContactAdmin";
  static String get pleaseContactAdmin => tr(pleaseContactAdminKey);

  static const String addNewMeasurementKey = "addNewMeasurement";
  static String get addNewMeasurement => tr(addNewMeasurementKey);

  static const String addNotesKey = "addNotes";
  static String get addNotes => tr(addNotesKey);

  static const String addNoteKey = "addNote";
  static String get addNote => tr(addNoteKey);

  static const String measurementTrackerKey = "measurementTracker";
  static String get measurementTracker => tr(measurementTrackerKey);

  static const String graphKey = "graph";
  static String get graph => tr(graphKey);

  static const String logsKey = "logs";
  static String get logs => tr(logsKey);

  static const String myMeasurementKey = "myMeasurement";
  static String get myMeasurement => tr(myMeasurementKey);

  static const String progressAnalysisKey = "progressAnalysis";
  static String get progressAnalysis => tr(progressAnalysisKey);

  static const String anniversaryKey = "anniversary";
  static String get anniversary => tr(anniversaryKey);

  static const String balanceDueKey = "balanceDue";
  static String get balanceDue => tr(balanceDueKey);

  static const String enquiryKey = "enquiry";
  static String get enquiry => tr(enquiryKey);

  static const String followUpKey = "followUp";
  static String get followUp => tr(followUpKey);

  static const String feedbackKey = "feedback";
  static String get feedback => tr(feedbackKey);

  static const String freezeKey = "freeze";
  static String get freeze => tr(freezeKey);

  static const String renewalMembershipKey = "renewalMembership";
  static String get renewalMembership => tr(renewalMembershipKey);

  static const String measurementKey = "measurement";
  static String get measurement => tr(measurementKey);

  static const String measurementAddedKey = "measurementAdded";
  static String get measurementAdded => tr(measurementAddedKey);

  static const String measurementUpdatedKey = "measurementUpdated";
  static String get measurementUpdated => tr(measurementUpdatedKey);

  static const String quickActionsKey = "quickActions";
  static String get quickActions => tr(quickActionsKey);

  static const String enterNoteKey = "enterNote";
  static String get enterNote => tr(enterNoteKey);

  static const String feetAndInchesKey = "feetAndInches";
  static String get feetAndInches => tr(feetAndInchesKey);

  static const String cmKey = "cm";
  static String get cm => tr(cmKey);

  static const String inchesKey = "inches";
  static String get inches => tr(inchesKey);

  static const String ftKey = "ft";
  static String get ft => tr(ftKey);

  static const String feetKey = "feet";
  static String get feet => tr(feetKey);

  static const String kgKey = "kg";
  static String get kg => tr(kgKey);

  static const String inKey = "inWord";
  static String get inWord => tr(inKey);

  static const String inchKey = "inch";
  static String get inch => tr(inchKey);

  static const String bpmKey = "bpm";
  static String get bpm => tr(bpmKey);

  static const String mmHgKey = "mmHg";
  static String get mmHg => tr(mmHgKey);

  static const String lbsKey = "Lbs";
  static String get lbs => tr(lbsKey);

  static const String measurementUnitKey = "measurementUnit";
  static String get measurementUnit => tr(measurementUnitKey);

  static const String bodyWeightKey = "bodyWeight";
  static String get bodyWeight => tr(bodyWeightKey);

  static const String bodyFatKey = "bodyFat";
  static String get bodyFat => tr(bodyFatKey);

  static const String hipsKey = "hips";
  static String get hips => tr(hipsKey);

  static const String chestKey = "chest";
  static String get chest => tr(chestKey);

  static const String midWayKey = "midWay";
  static String get midWay => tr(midWayKey);

  static const String thighsKey = "thighs";
  static String get thighs => tr(thighsKey);

  static const String kneesKey = "knees";
  static String get knees => tr(kneesKey);

  static const String calvesKey = "calves";
  static String get calves => tr(calvesKey);

  static const String upperArmKey = "upperArm";
  static String get upperArm => tr(upperArmKey);

  static const String joinNowKey = "joinNow";
  static String get joinNow => tr(joinNowKey);

  static const String foreArmKey = "foreArm";
  static String get foreArm => tr(foreArmKey);

  static const String neckKey = "neck";
  static String get neck => tr(neckKey);

  static const String shoulderKey = "shoulder";
  static String get shoulder => tr(shoulderKey);

  static const String wristKey = "wrist";
  static String get wrist => tr(wristKey);

  static const String bodyMetabolicAgeKey = "bodyMetabolicAge";
  static String get bodyMetabolicAge => tr(bodyMetabolicAgeKey);

  static const String bodyMetabolicAgeSecondKey = "BodyMetabolicAge";
  static String get bodyMetabolicAge2 => tr(bodyMetabolicAgeSecondKey);

  static const String upperAbdKey = "upperAbd";
  static String get upperAbd => tr(upperAbdKey);

  static const String lowerAbdKey = "lowerAbd";
  static String get lowerAbd => tr(lowerAbdKey);

  static const String waistKey = "waist";
  static String get waist => tr(waistKey);

  static const String addMeasurementKey = "addMeasurement";
  static String get addMeasurement => tr(addMeasurementKey);

  static const String updateMeasurementKey = "updateMeasurement";
  static String get updateMeasurement => tr(updateMeasurementKey);

  static const String selectMeasurementNoteKey = "selectMeasurementNote";
  static String get selectMeasurementNote => tr(selectMeasurementNoteKey);

  static const String pTRenewalKey = "pTRenewal";
  static String get pTRenewal => tr(pTRenewalKey);

  static const String pTTrailKey = "pTTrail";
  static String get pTTrail => tr(pTTrailKey);

  static const String irregularKey = "irregular";
  static String get irregular => tr(irregularKey);

  static const String assignTrialKey = "assignTrial";
  static String get assignTrial => tr(assignTrialKey);

  static const String otherKey = "other";
  static String get other => tr(otherKey);

  static const String commitmentKey = "commitment";
  static String get commitment => tr(commitmentKey);

  static const String referralKey = "referral";
  static String get referral => tr(referralKey);

  static const String transferKey = "transfer";
  static String get transfer => tr(transferKey);

  static const String massageKey = "massage";
  static String get massage => tr(massageKey);

  static const String upgradeKey = "upgrade";
  static String get upgrade => tr(upgradeKey);

  static const String claimProductKey = "claimProduct";
  static String get claimProduct => tr(claimProductKey);

  static const String onlineProspectKey = "onlineProspect";
  static String get onlineProspect => tr(onlineProspectKey);

  static const String onlineTrainingKey = "onlineTraining";
  static String get onlineTraining => tr(onlineTrainingKey);

  static const String trialOnlinePTKey = "trialOnlinePT";
  static String get trialOnlinePT => tr(trialOnlinePTKey);

  static const String trialOnlinePTFeedbackKey = "trialOnlinePTFeedback";
  static String get trialOnlinePTFeedback => tr(trialOnlinePTFeedbackKey);

  static const String waistInCmKey = "waistInCm";
  static String get waistInCm => tr(waistInCmKey);

  static const String heightInFeetKey = "heightInFeet";
  static String get heightInFeet => tr(heightInFeetKey);

  static const String heightInCmKey = "heightInCm";
  static String get heightInCm => tr(heightInCmKey);

  static const String heartRateKey = "heartRate";
  static String get heartRate => tr(heartRateKey);

  static const String bpKey = "bp";
  static String get bp => tr(bpKey);

  static const String visceralFatKey = "visceralFat";
  static String get visceralFat => tr(visceralFatKey);

  static const String subCutaneousKey = "subCutaneous";
  static String get subCutaneous => tr(subCutaneousKey);

  static const String muscleMassKey = "muscleMass";
  static String get muscleMass => tr(muscleMassKey);

  static const String bustKey = "bust";
  static String get bust => tr(bustKey);

  static const String weightInKgKey = "weightInKg";
  static String get weightInKg => tr(weightInKgKey);

  static const String bmiKey = "bmi";
  static String get bmi => tr(bmiKey);

  static const String bmrKey = "bmr";
  static String get bmr => tr(bmrKey);

  static const String goalKey = "goal";
  static String get goal => tr(goalKey);

  static const String levelKey = "level";
  static String get level => tr(levelKey);

  static const String enterEmailKey = "enterEmail";
  static String get enterEmail => tr(enterEmailKey);

  static const String transformationPeriodKey = "transformationPeriod";
  static String get transformationPeriod => tr(transformationPeriodKey);

  static const String periodKey = "period";
  static String get period => tr(periodKey);

  static const String titleNameKey = "titleName";
  static String get titleName => tr(titleNameKey);

  static const String addNewNotesKey = "addNewNotes";
  static String get addNewNotes => tr(addNewNotesKey);

  static const String addAnyFileKey = "addAnyFile";
  static String get addAnyFile => tr(addAnyFileKey);

  static const String saveNotesKey = "saveNotes";
  static String get saveNotes => tr(saveNotesKey);

  static const String logWaterIntakeKey = "logWaterIntake";
  static String get logWaterIntake => tr(logWaterIntakeKey);

  static const String logDailyWaterIntakeKey = "logDailyWaterIntake";
  static String get logDailyWaterIntake => tr(logDailyWaterIntakeKey);

  static const String setWaterTargetKey = "setWaterTarget";
  static String get setWaterTarget => tr(setWaterTargetKey);

  static const String enterWaterIntakeTargetKey = "enterWaterIntakeTarget";
  static String get enterWaterIntakeTarget => tr(enterWaterIntakeTargetKey);

  static const String enterWeightInKgKey = "enterWeightInKg";
  static String get enterWeightInKg => tr(enterWeightInKgKey);

  static const String enterWaterIntakeKey = "enterWaterIntake";
  static String get enterWaterIntake => tr(enterWaterIntakeKey);

  static const String dailyWaterIntakeKey = "dailyWaterIntake";
  static String get dailyWaterIntake => tr(dailyWaterIntakeKey);

  static const String lastDayKey = "lastDay";
  static String get lastDay => tr(lastDayKey);

  static const String customKey = "custom";
  static String get custom => tr(customKey);

  static const String totalConsumptionKey = "totalConsumption";
  static String get totalConsumption => tr(totalConsumptionKey);

  static const String noChartsAvailableKey = "noChartsAvailable";
  static String get noChartsAvailable => tr(noChartsAvailableKey);

  static const String submitKey = "submit";
  static String get submit => tr(submitKey);

  static const String submitDetailsKey = "submitDetails";
  static String get submitDetails => tr(submitDetailsKey);

  static const String titleKey = "title";
  static String get title => tr(titleKey);

  static const String enterTitleKey = "enterTitle";
  static String get enterTitle => tr(enterTitleKey);

  static const String pleaseSelectDataKey = "pleaseSelectData";
  static String get pleaseSelectData => tr(pleaseSelectDataKey);

  static const String enterNoteOKey = "enterNoteO";
  static String get enterNoteO => tr(enterNoteOKey);

  static const String dietKey = "diet";
  static String get diet => tr(dietKey);

  static const String enterDietKey = "enterDiet";
  static String get enterDiet => tr(enterDietKey);

  static const String signKey = "sign";
  static String get sign => tr(signKey);

  static const String signInKey = "signIn";
  static String get signIn => tr(signInKey);

  static const String enterSignKey = "enterSign";
  static String get enterSign => tr(enterSignKey);

  static const String foodKey = "food";
  static String get food => tr(foodKey);

  static const String enterFoodKey = "enterFood";
  static String get enterFood => tr(enterFoodKey);

  static const String medicineKey = "medicine";
  static String get medicine => tr(medicineKey);

  static const String enterMedicineKey = "enterMedicine";
  static String get enterMedicine => tr(enterMedicineKey);

  static const String miscKey = "misc";
  static String get misc => tr(miscKey);

  static const String enterMiscKey = "enterMisc";
  static String get enterMisc => tr(enterMiscKey);

  static const String viewFitnessFormKey = "viewFitnessForm";
  static String get viewFitnessForm => tr(viewFitnessFormKey);

  static const String dietFollowingQuestionKey = "dietFollowingQuestion";
  static String get dietFollowingQuestion => tr(dietFollowingQuestionKey);

  static const String currentExerciseQuestingKey = "currentExerciseQuesting";
  static String get currentExerciseQuesting => tr(currentExerciseQuestingKey);

  static const String drugsQuestionKey = "drugsQuestion";
  static String get drugsQuestion => tr(drugsQuestionKey);

  static const String partQKey = "partQ";
  static String get partQ => tr(partQKey);

  static const String heartConditionQuestionKey = "heartConditionQuestion";
  static String get heartConditionQuestion => tr(heartConditionQuestionKey);

  static const String anyPainQuestionKey = "anyPainQuestion";
  static String get anyPainQuestion => tr(anyPainQuestionKey);

  static const String chestQuestionKey = "chestQuestion";
  static String get chestQuestion => tr(chestQuestionKey);

  static const String balanceQuestionKey = "balanceQuestion";
  static String get balanceQuestion => tr(balanceQuestionKey);

  static const String boneQuestionKey = "boneQuestion";
  static String get boneQuestion => tr(boneQuestionKey);

  static const String bloodQuestionKey = "bloodQuestion";
  static String get bloodQuestion => tr(bloodQuestionKey);

  static const String anyOtherQuestionKey = "anyOtherQuestion";
  static String get anyOtherQuestion => tr(anyOtherQuestionKey);

  static const String additionalInformationKey = "additionalInformation";
  static String get additionalInformation => tr(additionalInformationKey);

  static const String smokingKey = "smoking";
  static String get smoking => tr(smokingKey);

  static const String alcoholKey = "alcohol";
  static String get alcohol => tr(alcoholKey);

  static const String anyMedicineQuestionKey = "anyMedicineQuestion";
  static String get anyMedicineQuestion => tr(anyMedicineQuestionKey);

  static const String anySurgeryQuestionKey = "anySurgeryQuestion";
  static String get anySurgeryQuestion => tr(anySurgeryQuestionKey);

  static const String injuryQuestionKey = "injuryQuestion";
  static String get injuryQuestion => tr(injuryQuestionKey);

  static const String clientNameKey = "clientName";
  static String get clientName => tr(clientNameKey);

  static const String fullNameKey = "fullName";
  static String get fullName => tr(fullNameKey);

  static const String enterFullNameKey = "enterFullName";
  static String get enterFullName => tr(enterFullNameKey);

  static const String dateOfBirthKey = "dateOfBirth";
  static String get dateOfBirth => tr(dateOfBirthKey);

  static const String ltrKey = "ltr";
  static String get ltr => tr(ltrKey);

  static const String litreKey = "litre";
  static String get litre => tr(litreKey);

  static const String mlKey = "ml";
  static String get ml => tr(mlKey);

  static const String yrKey = "Yr";
  static String get yr => tr(yrKey);

  static const String yourDailyGoalKey = "yourDailyGoal";
  static String get yourDailyGoal => tr(yourDailyGoalKey);

  static const String myProgressChartKey = "myProgressChart";
  static String get myProgressChart => tr(myProgressChartKey);

  static const String historyKey = "history";
  static String get history => tr(historyKey);

  static const String currentWeightKey = "currentWeight";
  static String get currentWeight => tr(currentWeightKey);

  static const String targetWeightKey = "targetWeight";
  static String get targetWeight => tr(targetWeightKey);

  static const String uploadVideoKey = "uploadVideo";
  static String get uploadVideo => tr(uploadVideoKey);

  static const String uploadPhotoKey = "uploadPhoto";
  static String get uploadPhoto => tr(uploadPhotoKey);

  static const String uploadCoverPicKey = "uploadCoverPic";
  static String get uploadCoverPic => tr(uploadCoverPicKey);

  static const String uploadVideoQuestionKey = "uploadVideoQuestion";
  static String get uploadVideoQuestion => tr(uploadVideoQuestionKey);

  static const String uploadPhotoQuestionKey = "uploadPhotoQuestion";
  static String get uploadPhotoQuestion => tr(uploadPhotoQuestionKey);

  static const String uploadPicQuestionKey = "uploadPicQuestion";
  static String get uploadPicQuestion => tr(uploadPicQuestionKey);

  static const String newToKey = "newTo";
  static String get newTo => tr(newToKey);

  static const String signUpNowKey = "signUpNow";
  static String get signUpNow => tr(signUpNowKey);

  static const String selectLanguageKey = "selectLanguage";
  static String get selectLanguage => tr(selectLanguageKey);

  static const String cancelBefore2HoursKey = "cancelBefore2Hours";
  static String get cancelBefore2Hours => tr(cancelBefore2HoursKey);

  static const String requestStatusKey = "requestStatus";
  static String get requestStatus => tr(requestStatusKey);

  static const String richLimitKey = "richLimit";
  static String get richLimit => tr(richLimitKey);

  static const String referenceKey = "reference";
  static String get reference => tr(referenceKey);

  static const String referralNameKey = "referralName";
  static String get referralName => tr(referralNameKey);

  static const String enterReferralNameKey = "enterReferralName";
  static String get enterReferralName => tr(enterReferralNameKey);

  static const String referralNeedsKey = "referralNeeds";
  static String get referralNeeds => tr(referralNeedsKey);

  static const String selectReferralNeedsKey = "selectReferralNeeds";
  static String get selectReferralNeeds => tr(selectReferralNeedsKey);

  static const String referralMobileNumberKey = "referralMobileNumber";
  static String get referralMobileNumber => tr(referralMobileNumberKey);

  static const String enterReferralMobileNumberKey = "enterReferralMobileNumber";
  static String get enterReferralMobileNumber => tr(enterReferralMobileNumberKey);

  static const String relationWithReferralKey = "relationWithReferral";
  static String get relationWithReferral => tr(relationWithReferralKey);

  static const String enterRelationWithReferralKey = "enterRelationWithReferral";
  static String get enterRelationWithReferral => tr(enterRelationWithReferralKey);

  static const String referralAddressKey = "referralAddress";
  static String get referralAddress => tr(referralAddressKey);

  static const String enterReferralAddressKey = "enterReferralAddress";
  static String get enterReferralAddress => tr(enterReferralAddressKey);

  static const String pleaseFillAllDetailsCorrectlyKey = "pleaseFillAllDetailsCorrectly";
  static String get pleaseFillAllDetailsCorrectly => tr(pleaseFillAllDetailsCorrectlyKey);

  static const String skipKey = "skip";
  static String get skip => tr(skipKey);

  static const String nextKey = "next";
  static String get next => tr(nextKey);

  static const String whatsYourKey = "whatsYour";
  static String get whatsYour => tr(whatsYourKey);

  static const String setGenderSubTitleKey = "setGenderSubTitle";
  static String get setGenderSubTitle => tr(setGenderSubTitleKey);

  static const String maleKey = "male";
  static String get male => tr(maleKey);

  static const String femaleKey = "female";
  static String get female => tr(femaleKey);

  static const String ageKey = "age";
  static String get age => tr(ageKey);

  static const String setAgeSubTitleKey = "setAgeSubTitle";
  static String get setAgeSubTitle => tr(setAgeSubTitleKey);

  static const String setHeightOrBodyFatSubTitleKey = "setHeightOrBodyFatSubTitle";
  static String get setHeightOrBodyFatSubTitle => tr(setHeightOrBodyFatSubTitleKey);

  static const String setGoalSubTitleKey = "setGoalSubTitle";
  static String get setGoalSubTitle => tr(setGoalSubTitleKey);

  static const String yourTargetWeightShouldBeKey = "yourTargetWeightShouldBe";
  static String get yourTargetWeightShouldBe => tr(yourTargetWeightShouldBeKey);

  static const String selectWeightBelowToProceedKey = "selectWeightBelowToProceed";
  static String get selectWeightBelowToProceed => tr(selectWeightBelowToProceedKey);

  static const String paceKey = "pace";
  static String get pace => tr(paceKey);

  static const String selectYourKey = "selectYour";
  static String get selectYour => tr(selectYourKey);

  static const String setPeaceSubTitleKey = "setPeaceSubTitle";
  static String get setPeaceSubTitle => tr(setPeaceSubTitleKey);

  static const String activityLevelKey = "activityLevel";
  static String get activityLevel => tr(activityLevelKey);

  static const String setActivityLevelSubTitleKey = "setActivityLevelSubTitle";
  static String get setActivityLevelSubTitle => tr(setActivityLevelSubTitleKey);

  static const String noOfDaysYouArePlanningToKey = "noOfDaysYouArePlanningTo";
  static String get noOfDaysYouArePlanningTo => tr(noOfDaysYouArePlanningToKey);

  static const String setWorkoutSubTitleKey = "setWorkoutSubTitle";
  static String get setWorkoutSubTitle => tr(setWorkoutSubTitleKey);

  static const String weightMuscleGainKey = "weightMuscleGain";
  static String get weightMuscleGain => tr(weightMuscleGainKey);

  static const String weightLossKey = "weightLoss";
  static String get weightLoss => tr(weightLossKey);

  static const String weightMaintenanceKey = "weightMaintenance";
  static String get weightMaintenance => tr(weightMaintenanceKey);

  static const String paceZeroPointFiveKey = "paceZeroPointFive";
  static String get paceZeroPointFive => tr(paceZeroPointFiveKey);

  static const String paceOneKey = "paceOne";
  static String get paceOne => tr(paceOneKey);

  static const String sedentaryKey = "sedentary";
  static String get sedentary => tr(sedentaryKey);

  static const String sedentarySubTitleKey = "sedentarySubTitle";
  static String get sedentarySubTitle => tr(sedentarySubTitleKey);

  static const String lightlyActiveKey = "lightlyActive";
  static String get lightlyActive => tr(lightlyActiveKey);

  static const String lightlyActiveSubTitleKey = "lightlyActiveSubTitle";
  static String get lightlyActiveSubTitle => tr(lightlyActiveSubTitleKey);

  static const String moderatelyActiveKey = "moderatelyActive";
  static String get moderatelyActive => tr(moderatelyActiveKey);

  static const String moderatelyActiveSubTitleKey = "moderatelyActiveSubTitle";
  static String get moderatelyActiveSubTitle => tr(moderatelyActiveSubTitleKey);

  static const String veryActiveKey = "veryActive";
  static String get veryActive => tr(veryActiveKey);

  static const String veryActiveSubTitleKey = "veryActiveSubTitle";
  static String get veryActiveSubTitle => tr(veryActiveSubTitleKey);

  static const String extremelyActiveKey = "extremelyActive";
  static String get extremelyActive => tr(extremelyActiveKey);

  static const String extremelyActiveSubTitleKey = "extremelyActiveSubTitle";
  static String get extremelyActiveSubTitle => tr(extremelyActiveSubTitleKey);

  static const String vegKey = "veg";
  static String get veg => tr(vegKey);

  static const String nonVegKey = "nonVeg";
  static String get nonVeg => tr(nonVegKey);

  static const String veganKey = "vegan";
  static String get vegan => tr(veganKey);

  static const String eggeterianKey = "eggeterian";
  static String get eggeterian => tr(eggeterianKey);

  static const String calculatedAsPerYourWorkoutScheduleKey = "calculatedAsPerYourWorkoutSchedule";
  static String get calculatedAsPerYourWorkoutSchedule => tr(calculatedAsPerYourWorkoutScheduleKey);

  static const String startTrackingKey = "startTracking";
  static String get startTracking => tr(startTrackingKey);

  static const String basedOnTheCalculationsKey = "basedOnTheCalculations";
  static String get basedOnTheCalculations => tr(basedOnTheCalculationsKey);

  static const String trackYourGoalKey = "trackYourGoal";
  static String get trackYourGoal => tr(trackYourGoalKey);

  static const String isKey = "is";
  static String get isLabel => tr(isKey);

  static const String bmiUnitKey = "bmiUnit";
  static String get bmiUnit => tr(bmiUnitKey);

  static const String yourKey = "your";
  static String get your => tr(yourKey);

  static const String caloriesPerDayKey = "caloriesPerDay";
  static String get caloriesPerDay => tr(caloriesPerDayKey);

  static const String tdeeKey = "tdee";
  static String get tdee => tr(tdeeKey);

  static const String vegnonKey = "vegNonVeg";
  static String get vegnon => tr(vegnonKey);

  static const String dailyCaloriesIntakesShouldBeKey = "dailyCaloriesIntakesShouldBe";
  static String get dailyCaloriesIntakesShouldBe => tr(dailyCaloriesIntakesShouldBeKey);

  static const String youNeedToBurnAtLeastKey = "youNeedToBurnAtLeast";
  static String get youNeedToBurnAtLeast => tr(youNeedToBurnAtLeastKey);

  static const String yourWeeklyTargetWillBeKey = "yourWeeklyTargetWillBe";
  static String get yourWeeklyTargetWillBe => tr(yourWeeklyTargetWillBeKey);

  static const String weeklyCaloriesConsumedKey = "weeklyCaloriesConsumed";
  static String get weeklyCaloriesConsumed => tr(weeklyCaloriesConsumedKey);

  static const String perWeekKey = "perWeek";
  static String get perWeek => tr(perWeekKey);

  static const String weeklyCaloriesBurntKey = "weeklyCaloriesBurnt";
  static String get weeklyCaloriesBurnt => tr(weeklyCaloriesBurntKey);

  static const String foodPreferenceKey = "foodPreference";
  static String get foodPreference => tr(foodPreferenceKey);

  static const String selectYourFoodChoiceKey = "selectYourFoodChoice";
  static String get selectYourFoodChoice => tr(selectYourFoodChoiceKey);

  static const String customerFitnessGoalStoreSuccessfullyKey = "customerFitnessGoalStoreSuccessfully";
  static String get customerFitnessGoalStoreSuccessfully => tr(customerFitnessGoalStoreSuccessfullyKey);

  static const String searchKey = "search";
  static String get search => tr(searchKey);

  static const String pickQuantityKey = "pickQuantity";
  static String get pickQuantity => tr(pickQuantityKey);

  static const String notesetgoalKey = "notesetgoal";
  static String get notesetgoal => tr(notesetgoalKey);

  static const String trackFoodKey = "trackFood";
  static String get trackFood => tr(trackFoodKey);

  static const String deleteFoodKey = "deleteFood";
  static String get deleteFood => tr(deleteFoodKey);

  static const String foodTypeKey = "foodType";
  static String get foodType => tr(foodTypeKey);

  static const String foodSubTypeKey = "foodSubType";
  static String get foodSubType => tr(foodSubTypeKey);

  static const String categoryKey = "category";
  static String get category => tr(categoryKey);

  static const String primarySourceKey = "primarySource";
  static String get primarySource => tr(primarySourceKey);

  static const String selectPrimarySourceKey = "selectPrimarySource";
  static String get selectPrimarySource => tr(selectPrimarySourceKey);

  static const String foodQuantityKey = "foodQuantity";
  static String get foodQuantity => tr(foodQuantityKey);

  static const String enterQuantityKey = "enterQuantity";
  static String get enterQuantity => tr(enterQuantityKey);

  static const String selectUnitsKey = "selectUnits";
  static String get selectUnits => tr(selectUnitsKey);

  static const String enterOneQuantityKey = "enterOneQuantity";
  static String get enterOneQuantity => tr(enterOneQuantityKey);

  static const String proteinInGramKey = "proteinInGram";
  static String get proteinInGram => tr(proteinInGramKey);

  static const String proteinKey = "protein";
  static String get protein => tr(proteinKey);

  static const String carbsInGramKey = "carbsInGram";
  static String get carbsInGram => tr(carbsInGramKey);

  static const String fatsInGramKey = "fatsInGram";
  static String get fatsInGram => tr(fatsInGramKey);

  static const String fibreInGramKey = "fibreInGram";
  static String get fibreInGram => tr(fibreInGramKey);

  static const String fibreKey = "fibre";
  static String get fibre => tr(fibreKey);

  static const String caloriesInGramKey = "caloriesInGram";
  static String get caloriesInGram => tr(caloriesInGramKey);

  static const String foodAddedSuccessfullyKey = "foodAddedSuccessfully";
  static String get foodAddedSuccessfully => tr(foodAddedSuccessfullyKey);

  static const String okKey = "ok";
  static String get ok => tr(okKey);

  static const String pleaseFillRequiredDataKey = "pleaseFillRequiredData";
  static String get pleaseFillRequiredData => tr(pleaseFillRequiredDataKey);

  static const String weeklyCaloriesAnalysisKey = "weeklyCaloriesAnalysis";
  static String get weeklyCaloriesAnalysis => tr(weeklyCaloriesAnalysisKey);

  static const String addMealKey = "addMeal";
  static String get addMeal => tr(addMealKey);

  static const String editMealKey = "editMeal";
  static String get editMeal => tr(editMealKey);

  static const String mealNameKey = "mealName";
  static String get mealName => tr(mealNameKey);

  static const String enterMealTimeKey = "enterMealTime";
  static String get enterMealTime => tr(enterMealTimeKey);

  static const String changeMealImageKey = "changeMealImage";
  static String get changeMealImage => tr(changeMealImageKey);

  static const String removeMealImageKey = "removeMealImage";
  static String get removeMealImage => tr(removeMealImageKey);

  static const String removeClientNotesKey = "removeClientNotes";
  static String get removeClientNotes => tr(removeClientNotesKey);

  static const String addMealImageKey = "addMealImage";
  static String get addMealImage => tr(addMealImageKey);

  static const String grabABiteKey = "grabABite";
  static String get grabABite => tr(grabABiteKey);

  static const String qtyKey = "qty";
  static String get qty => tr(qtyKey);

  static const String myNoteKey = "myNote";
  static String get myNote => tr(myNoteKey);

  static const String addYourMealNotesKey = "addYourMealNotes";
  static String get addYourMealNotes => tr(addYourMealNotesKey);

  static const String writeNotesKey = "writeNotes";
  static String get writeNotes => tr(writeNotesKey);

  static const String clickHereToUploadAnImageKey = "clickHereToUploadAnImage";
  static String get clickHereToUploadAnImage => tr(clickHereToUploadAnImageKey);

  static const String plusAddNotesSlashPicturesKey = "plusAddNotesSlashPictures";
  static String get plusAddNotesSlashPictures => tr(plusAddNotesSlashPicturesKey);

  static const String viewAlternateFoodKey = "viewAlternateFood";
  static String get viewAlternateFood => tr(viewAlternateFoodKey);

  static const String clickHereToLogKey = "clickHereToLog";
  static String get clickHereToLog => tr(clickHereToLogKey);

  // Last 7 Days
  static const String last7DaysKey = "last7Days";
  static String get last7Days => tr(last7DaysKey);

  static const String chestAndTricepsKey = 'chestAndTriceps';
  static String get chestAndTriceps => tr(chestAndTricepsKey);

  // Localized strings getters
  static const String timeInHoursKey = "timeInHours";
  static String get timeInHours => tr(timeInHoursKey);

  static const String timeInMinutesKey = "timeInMinutes";
  static String get timeInMinutes => tr(timeInMinutesKey);

  static const String bodyWeightInKgsKey = "bodyWeightInKgs";
  static String get bodyWeightInKgs => tr(bodyWeightInKgsKey);

  static const String enterCaloriesBurntKey = "enterCaloriesBurnt";
  static String get enterCaloriesBurnt => tr(enterCaloriesBurntKey);

  static const String hrsKey = "hrs";
  static String get hrs => tr(hrsKey);

  static const String calKey = "cal";
  static String get cal => tr(calKey);

  static const String orKey = "or";
  static String get or => tr(orKey);

  static const String selectIntensityKey = "selectIntensity";
  static String get selectIntensity => tr(selectIntensityKey);

  static const String warningKey = "warning";
  static String get warning => tr(warningKey);

  static const String caloriesOrWeightTimeMsgKey = "caloriesOrWeightTimeMsg";
  static String get caloriesOrWeightTimeMsg => tr(caloriesOrWeightTimeMsgKey);

  static const String enterTimeMsgKey = "enterTimeMsg";
  static String get enterTimeMsg => tr(enterTimeMsgKey);

  static const String enterWeightMsgKey = "enterWeightMsg";
  static String get enterWeightMsg => tr(enterWeightMsgKey);

  static const String selectIntensityMsgKey = "selectIntensityMsg";
  static String get selectIntensityMsg => tr(selectIntensityMsgKey);

  static const String successMsgKey = "successMsg";
  static String get successMsg => tr(successMsgKey);

  static const String caloriesAddedMsgKey = "caloriesAddedMsg";
  static String get caloriesAddedMsg => tr(caloriesAddedMsgKey);

  static const String averagePerDayKey = "averagePerDay";
  static String get averagePerDay => tr(averagePerDayKey);

  static const String weeklyTotalKey = "weeklyTotal";
  static String get weeklyTotal => tr(weeklyTotalKey);

  static const String kcalWeekKey = "kcalWeek";
  static String get kcalWeek => tr(kcalWeekKey);

  static const String workoutReminderKey = "workoutReminder";
  static String get workoutReminder => tr(workoutReminderKey);

  // static const String notificationTimeKey = "notificationTime";
  // static String get notificationTime => tr(notificationTimeKey);

  static const String burntApproxKey = 'burntApprox';
  static String get burntApprox => tr(burntApproxKey);

  static const String intensityKey = 'intensity';
  static String get intensity => tr(intensityKey);

  static const String spentTodayKey = 'spentToday';
  static String get spentToday => tr(spentTodayKey);

  static const String enterOneKey = "enterOne";
  static String get enterOne => tr(enterOneKey);

  static const String pleaseSelectKey = "pleaseSelect";
  static String get pleaseSelect => tr(pleaseSelectKey);

  static const String completedKey = "completed";
  static String get completed => tr(completedKey);

  static const String failedKey = "failed";
  static String get failed => tr(failedKey);

  static const String successRateKey = "successRate";
  static String get successRate => tr(successRateKey);

  static const String walk30MinutesKey = "walk30Minutes";
  static String get walk30Minutes => tr(walk30MinutesKey);

  static const String quickWorkoutKey = "quickWorkout";
  static String get quickWorkout => tr(quickWorkoutKey);

  static const String read10PagesKey = "read10Pages";
  static String get read10Pages => tr(read10PagesKey);

  static const String mealPreparationKey = "mealPreparation";
  static String get mealPreparation => tr(mealPreparationKey);

  static const String breathingSessionKey = "breathingSession";
  static String get breathingSession => tr(breathingSessionKey);

  static const String meditationKey = "meditation";
  static String get meditation => tr(meditationKey);

  static const String wakeupEarlyKey = "wakeupEarly";
  static String get wakeupEarly => tr(wakeupEarlyKey);

  static const String todayKey = "today";
  static String get today => tr(todayKey);

  static const String overallKey = "overall";
  static String get overall => tr(overallKey);

  static const String addNewHabitKey = "addNewHabit";
  static String get addNewHabit => tr(addNewHabitKey);

  static const String doneKey = "done";
  static String get done => tr(doneKey);

  static const String last30DaysKey = "last30Days";
  static String get last30Days => tr(last30DaysKey);

  static const String timeKey = "time"; // If this is not dynamic
  static String get time => tr(timeKey);

  // static const String trashKey = "trash"; // Assuming 'trash' is an asset name or a string key
  // static String get trash => tr(trashKey);

  static const String quantityKey = "quantity";
  static String get quantity => tr(quantityKey);

  // Macronutrients BreakDown
  static const String macronutrientsBreakDownKey = "macronutrientsBreakDown";
  static String get macronutrientsBreakDown => tr(macronutrientsBreakDownKey);

  // Pro Tip
  static const String proTipKey = "proTip";
  static String get proTip => tr(proTipKey);

  static const String viewReportKey = "viewReport";
  static String get viewReport => tr(viewReportKey);

  static const String soYouAreKey = "soYouAre";
  static String get soYouAre => tr(soYouAreKey);

  static const String proTipMessageKey = "proTipMessage";
  static String get proTipMessage => tr(proTipMessageKey);

  static const String repsKey = "reps";
  static String get reps => tr(repsKey);

  static const String kmKey = "km";
  static String get km => tr(kmKey);

  static const String xKey = "x";
  static String get x => tr(xKey);

  static const String workoutIntensityKey = "workoutIntensity";
  static String get workoutIntensity => tr(workoutIntensityKey);

  static const String workoutTrackerKey = "workoutTracker";
  static String get workoutTracker => tr(workoutTrackerKey);

  static const String selectBodyPartKey = "selectBodyPart";
  static String get selectBodyPart => tr(selectBodyPartKey);

  static const String chooseKey = "choose";
  static String get choose => tr(chooseKey);

  static const String suitsMostKey = "suitsMost";
  static String get suitsMost => tr(suitsMostKey);

  static const String whatKey = "what";
  static String get what => tr(whatKey);

  static const String areasKey = "areas";
  static String get areas => tr(areasKey);

  static const String wouldYouLikeKey = "wouldYouLike";
  static String get wouldYouLike => tr(wouldYouLikeKey);

  static const String myWorkoutPlanKey = "myWorkoutPlan";
  static String get myWorkoutPlan => tr(myWorkoutPlanKey);

  static const String workoutPlanKey = "workoutPlan";
  static String get workoutPlan => tr(workoutPlanKey);

  static const String exerciseLibraryKey = "exerciseLibrary";
  static String get exerciseLibrary => tr(exerciseLibraryKey);

  static const String selectExerciseKey = "selectExercise";
  static String get selectExercise => tr(selectExerciseKey);

  static const String searchAnyExerciseKey = "searchAnyExercise";
  static String get searchAnyExercise => tr(searchAnyExerciseKey);

  static const String frequentlyTrackedExerciseKey = "frequentlyTrackedExercise";
  static String get frequentlyTrackedExercise => tr(frequentlyTrackedExerciseKey);

  static const String exerciseAnalysisKey = "exerciseAnalysis";
  static String get exerciseAnalysis => tr(exerciseAnalysisKey);

  static const String workoutAnalysisKey = "workoutAnalysis";
  static String get workoutAnalysis => tr(workoutAnalysisKey);

  static const String lastWorkoutsKey = "lastWorkouts";
  static String get lastWorkouts => tr(lastWorkoutsKey);

  static const String pushUpsKey = "pushUps";
  static String get pushUps => tr(pushUpsKey);

  static const String runningKey = "running";
  static String get running => tr(runningKey);

  static const String cardioKey = "cardio";
  static String get cardio => tr(cardioKey);

  static const String setKey = "set";
  static String get set => tr(setKey);

  static const String dayKey = "day";
  static String get day => tr(dayKey);

  static const String daysKey = "days";
  static String get days => tr(daysKey);

  static const String workoutIncludedKey = "workoutIncluded";
  static String get workoutIncluded => tr(workoutIncludedKey);

  static const String checkoutKey = "checkout";
  static String get checkout => tr(checkoutKey);

  static const String addMoreSetsKey = "addMoreSets";
  static String get addMoreSets => tr(addMoreSetsKey);

  static const String addNewSetsKey = "addNewSets";
  static String get addNewSets => tr(addNewSetsKey);

  static const String greatJobKey = "greatJob";
  static String get greatJob => tr(greatJobKey);

  static const String myReportKey = "myReport";
  static String get myReport => tr(myReportKey);

  static const String wishKey = "wish";
  static String get wish => tr(wishKey);

  static const String changeWorkoutKey = "changeWorkout";
  static String get changeWorkout => tr(changeWorkoutKey);

  static const String uploadVideosKey = "uploadVideos";
  static String get uploadVideos => tr(uploadVideosKey);

  static const String friendlyReminderKey = "friendlyReminder";
  static String get friendlyReminder => tr(friendlyReminderKey);

  static const String startWorkoutKey = "startWorkout";
  static String get startWorkout => tr(startWorkoutKey);

  static const String viewMoreKey = "viewMore";
  static String get viewMore => tr(viewMoreKey);

  static const String goToWorkoutAnalysisKey = "goToWorkoutAnalysis";
  static String get goToWorkoutAnalysis => tr(goToWorkoutAnalysisKey);

  static const String workoutTimeKey = "workoutTime";
  static String get workoutTime => tr(workoutTimeKey);

  static const String skipMessageKey = "skipMessage";
  static String get skipMessage => tr(skipMessageKey);

  static const String goodWorkChampKey = "goodWorkChamp";
  static String get goodWorkChamp => tr(goodWorkChampKey);

  static const String reportMessageKey = "reportMessage";
  static String get reportMessage => tr(reportMessageKey);

  static const String shareFriendsKey = "shareFriends";
  static String get shareFriends => tr(shareFriendsKey);

  static const String noteKey = "note";
  static String get note => tr(noteKey);

  static const String totalWorkoutKey = "totalWorkout";
  static String get totalWorkout => tr(totalWorkoutKey);

  static const String totalSetsKey = "totalSets";
  static String get totalSets => tr(totalSetsKey);

  static const String totalRepsKey = "totalReps";
  static String get totalReps => tr(totalRepsKey);

  static const String workoutInsightsKey = "workoutInsights";
  static String get workoutInsights => tr(workoutInsightsKey);

  static const String additionalSetMessageKey = "additionalSetMessage";
  static String get additionalSetMessage => tr(additionalSetMessageKey);

  static const String basedBodyPartKey = "basedBodyPart";
  static String get basedBodyPart => tr(basedBodyPartKey);

  static const String basedOnExerciseCategoryKey = "basedOnExerciseCategory";
  static String get basedOnExerciseCategory => tr(basedOnExerciseCategoryKey);

  static const String dailyCaloriesBurnedKey = "dailyCaloriesBurned";
  static String get dailyCaloriesBurned => tr(dailyCaloriesBurnedKey);

  static const String lastKey = "last";
  static String get last => tr(lastKey);

  static const String checkInCalendarKey = "checkInCalendar";
  static String get checkInCalendar => tr(checkInCalendarKey);

  static const String recentWorkoutSessionsKey = "recentWorkoutSessions";
  static String get recentWorkoutSessions => tr(recentWorkoutSessionsKey);

  static const String workoutSessionsKey = "workoutSessions";
  static String get workoutSessions => tr(workoutSessionsKey);

  static const String applyFilterKey = "applyFilter";
  static String get applyFilter => tr(applyFilterKey);

  static const String applyKey = "apply";
  static String get apply => tr(applyKey);

  static const String noWorkoutPlanMessageKey = "noWorkoutPlanMessage";
  static String get noWorkoutPlanMessage => tr(noWorkoutPlanMessageKey);

  static const String noExerciseMessageKey = "noExerciseMessage";
  static String get noExerciseMessage => tr(noExerciseMessageKey);

  static const String browsePlanKey = "browsePlan";
  static String get browsePlan => tr(browsePlanKey);

  static const String trackOwnWorkoutKey = "trackOwnWorkout";
  static String get trackOwnWorkout => tr(trackOwnWorkoutKey);

  static const String selectKey = "select";
  static String get select => tr(selectKey);

  static const String startWorkoutMessageKey = "startWorkoutMessage";
  static String get startWorkoutMessage => tr(startWorkoutMessageKey);

  static const String frontKey = "front";
  static String get front => tr(frontKey);

  static const String backKey = "back";
  static String get back => tr(backKey);

  static const String selectActivityKey = "selectActivity";
  static String get selectActivity => tr(selectActivityKey);

  static const String deleteSetMessageKey = "deleteSetMessage";
  static String get deleteSetMessage => tr(deleteSetMessageKey);

  static const String deleteSetKey = "deleteSet";
  static String get deleteSet => tr(deleteSetKey);

  static const String frequentlyTrackedActivityKey = "frequentlyTrackedActivity";
  static String get frequentlyTrackedActivity => tr(frequentlyTrackedActivityKey);

  static const String trackActivityKey = "trackActivity";
  static String get trackActivity => tr(trackActivityKey);

  static const String backToWorkoutKey = "backToWorkout";
  static String get backToWorkout => tr(backToWorkoutKey);

  static const String enterWeightKey = "enterWeight";
  static String get enterWeight => tr(enterWeightKey);

  static const String bodyWeightInBottomKey = "bodyWeightInBottom";
  static String get bodyWeightInBottom => tr(bodyWeightInBottomKey);

  static const String selectDateRangeKey = "selectDateRange";
  static String get selectDateRange => tr(selectDateRangeKey);

  static const String caloriesBurntKey = "caloriesBurnt";
  static String get caloriesBurnt => tr(caloriesBurntKey);

  static const String caloriesConsumedKey = "caloriesConsumed";
  static String get caloriesConsumed => tr(caloriesConsumedKey);

  static const String ofKey = "of";
  static String get of => tr(ofKey);

  static const String walkingKey = "walking";
  static String get walking => tr(walkingKey);

  static const String cyclingKey = "cycling";
  static String get cycling => tr(cyclingKey);

  static const String yogaKey = "yoga";
  static String get yoga => tr(yogaKey);

  static const String weightTrainingKey = "weightTraining";
  static String get weightTraining => tr(weightTrainingKey);

  static const String recordNotAvailableKey = "recordNotAvailable";
  static String get recordNotAvailable => tr(recordNotAvailableKey);

  static const String hereIsFeedbackKey = "hereIsFeedback";
  static String get hereIsFeedback => tr(hereIsFeedbackKey);

  static const String yourWeeklyTargetKey = "yourWeeklyTarget";
  static String get yourWeeklyTarget => tr(yourWeeklyTargetKey);

  static const String yourWeeklyConsumeTargetKey = "yourWeeklyConsumeTarget";
  static String get yourWeeklyConsumeTarget => tr(yourWeeklyConsumeTargetKey);

  static const String weekAndKey = "weekAnd";
  static String get weekAnd => tr(weekAndKey);

  static const String weekAndConsumedKey = "weekAndConsumed";
  static String get weekAndConsumed => tr(weekAndConsumedKey);

  static const String theTargetCaloriesKey = "theTargetCalories";
  static String get theTargetCalories => tr(theTargetCaloriesKey);

  static const String errorTextDatePickerKey = "errorTextDatePicker";
  static String get errorTextDatePicker => tr(errorTextDatePickerKey);

  static const String mondayKey = "monday";
  static String get monday => tr(mondayKey);

  static const String tuesdayKey = "tuesday";
  static String get tuesday => tr(tuesdayKey);

  static const String wednesdayKey = "wednesday";
  static String get wednesday => tr(wednesdayKey);

  static const String thursdayKey = "thursday";
  static String get thursday => tr(thursdayKey);

  static const String fridayKey = "friday";
  static String get friday => tr(fridayKey);

  static const String saturdayKey = "saturday";
  static String get saturday => tr(saturdayKey);

  static const String sundayKey = "sunday";
  static String get sunday => tr(sundayKey);

  static const String lowIntensityKey = "lowIntensity";
  static String get lowIntensity => tr(lowIntensityKey);

  static const String mediumIntensityKey = "mediumIntensity";
  static String get mediumIntensity => tr(mediumIntensityKey);

  static const String highIntensityKey = "highIntensity";
  static String get highIntensity => tr(highIntensityKey);

  static const String screenShotErrorKey = "screenShotError";
  static String get screenShotError => tr(screenShotErrorKey);

  static const String ratingsKey = "ratings";
  static String get ratings => tr(ratingsKey);

  static const String allKey = "all";
  static String get all => tr(allKey);

  static const String frequentlyTrackedKey = "frequentlyTracked";
  static String get frequentlyTracked => tr(frequentlyTrackedKey);

  static const String favouritesKey = "favourites";
  static String get favourites => tr(favouritesKey);

  static const String lessThanKey = "lessThan";
  static String get lessThan => tr(lessThanKey);

  static const String moreThanKey = "moreThan";
  static String get moreThan => tr(moreThanKey);

  static const String noCommunityKey = "noCommunity";
  static String get noCommunity => tr(noCommunityKey);

  static const String noPostKey = "noPost";
  static String get noPost => tr(noPostKey);

  static const String otpSentKey = "otpSent";
  static String get otpSent => tr(otpSentKey);

  static const String deleteDiaryKey = "deleteDiary";
  static String get deleteDiary => tr(deleteDiaryKey);

  static const String weeksKey = "weeks";
  static String get weeks => tr(weeksKey);

  static const String monthsKey = "months";
  static String get months => tr(monthsKey);

  static const String habitTileErrorKey = "habitTileError";
  static String get habitTileError => tr(habitTileErrorKey);

  static const String habitDurationErrorKey = "habitDurationError";
  static String get habitDurationError => tr(habitDurationErrorKey);

  static const String selectAllKey = "selectAll";
  static String get selectAll => tr(selectAllKey);

  static const String selectDaysKey = "selectDays";
  static String get selectDays => tr(selectDaysKey);

  static const String selectDaysErrorsKey = "selectDaysError";
  static String get selectDaysError => tr(selectDaysErrorsKey);

  static const String lastDaysKey = "lastDays";
  static String lastDays(int days) {
    return tr(lastDaysKey, namedArgs: {'days': days.toString()});
  }

  static const String futureDateKey = "futureDate";
  static String get futureDate => tr(futureDateKey);

  static const String noDataFoundKey = "noDataFound";
  static String get noDataFound => tr(noDataFoundKey);

  static const String toLoseKey = "toLose";
  static String get toLose => tr(toLoseKey);

  static const String toGainKey = "toGain";
  static String get toGain => tr(toGainKey);

  static const String caloriesPerWorkoutKey = "caloriesPerWorkout";
  static String get caloriesPerWorkout => tr(caloriesPerWorkoutKey);

  static const String skippedKey = "skipped";
  static String get skipped => tr(skippedKey);

  static const String toKey = "to";
  static String get to => tr(toKey);

  static const String viewMealImageKey = "viewMealImage";
  static String get viewMealImage => tr(viewMealImageKey);

  static const String deleteHabitSuccessMsgKey = "deleteHabitSuccessMsg";
  static String get deleteHabitSuccessMsg => tr(deleteHabitSuccessMsgKey);

  static const String deleteHabitTitleMsgKey = "deleteHabitTitleMsg";
  static String get deleteHabitTitleMsg => tr(deleteHabitTitleMsgKey);

  static const String deleteHabitSubTitleMsgKey = "deleteHabitSubTitleMsg";
  static String get deleteHabitSubTitleMsg => tr(deleteHabitSubTitleMsgKey);

  static const String completeKey = "complete";
  static String get complete => tr(completeKey);

  static const String showCompleteKey = "showComplete";
  static String get showComplete => tr(showCompleteKey);

  static const String showSkippedKey = "showSkipped";
  static String get showSkipped => tr(showSkippedKey);

  static const String habitErrorOneKey = "habitErrorOne";
  static String get habitErrorOne => tr(habitErrorOneKey);

  static const String habitErrorTwoKey = "habitErrorTwo";
  static String get habitErrorTwo => tr(habitErrorTwoKey);

  static const String guideKey = "guide";
  static String get guide => tr(guideKey);

  static const String swipeRightKey = "swipeRight";
  static String get swipeRight => tr(swipeRightKey);

  static const String swipeLeftKey = "swipeLeft";
  static String get swipeLeft => tr(swipeLeftKey);

  static const String gamingKey = "gaming";
  static String get gaming => tr(gamingKey);

  static const String lightShadeKey = "lightShade";
  static String get lightShade => tr(lightShadeKey);

  static const String darkShadeKey = "darkShade";
  static String get darkShade => tr(darkShadeKey);

  static const String pendingShadeKey = "pendingShade";
  static String get pendingShade => tr(pendingShadeKey);

  static const String deleteNotesKey = "deleteNotes";
  static String get deleteNotes => tr(deleteNotesKey);

  static const String youWantToDeleteNotesKey = "youWantToDeleteNotes";
  static String get youWantToDeleteNotes => tr(youWantToDeleteNotesKey);

  static const String myMealImageKey = "myMealImage";
  static String get myMealImage => tr(myMealImageKey);

  static const String deleteMealPhotoKey = "deleteMealPhoto";
  static String get deleteMealPhoto => tr(deleteMealPhotoKey);

  static const String youWantToDeleteMealPhotoKey = "youWantToDeleteMealPhoto";
  static String get youWantToDeleteMealPhoto => tr(youWantToDeleteMealPhotoKey);

  static const String plusAddNotesKey = "plusAddNotes";
  static String get plusAddNotes => tr(plusAddNotesKey);

  static const String plusAddMealPhotoKey = "plusAddMealPhoto";
  static String get plusAddMealPhoto => tr(plusAddMealPhotoKey);

  static const String replaceImageKey = "replaceImage";
  static String get replaceImage => tr(replaceImageKey);

  static const String clickHereToUploadTheMealImageKey = "clickHereToUploadTheMealImage";
  static String get clickHereToUploadTheMealImage => tr(clickHereToUploadTheMealImageKey);

  static const String replaceMealImageKey = "replaceMealImage";
  static String get replaceMealImage => tr(replaceMealImageKey);

  static const String selectValidDaysKey = "selectValidDays";
  static String get selectValidDays => tr(selectValidDaysKey);

  static const String todaysKey = "todays";
  static String get todays => tr(todaysKey);

  static const String currentWeekKey = "currentWeek";
  static String get currentWeek => tr(currentWeekKey);

  static const String deleteWeightKey = "deleteWeight";
  static String get deleteWeight => tr(deleteWeightKey);

  static const String deleteWeightMsgKey = "deleteWeightMsg";
  static String get deleteWeightMsg => tr(deleteWeightMsgKey);

  static const String currentMonthKey = "currentMonth";
  static String get currentMonth => tr(currentMonthKey);

  static const String lastWeekKey = "lastWeek";
  static String get lastWeek => tr(lastWeekKey);

  static const String lastMonthKey = "lastMonth";
  static String get lastMonth => tr(lastMonthKey);

  static const String exerciseGraphKey = "exerciseGraph";
  static String get exerciseGraph => tr(exerciseGraphKey);

  static const String caloriesBurnedMsgKey = "caloriesBurnedMsg";
  static String caloriesBurnedMsg(int calorie) {
    return tr(caloriesBurnedMsgKey, namedArgs: {'calorie': calorie.toString()});
  }

  static const String gKey = "g";
  static String get g => tr(gKey);

  static const String setMyGoalsKey = "setMyGoals";
  static String get setMyGoals => tr(setMyGoalsKey);

  static const String personalRecordKey = "personalRecord";
  static String get personalRecord => tr(personalRecordKey);

  static const String bodyPartKey = "bodyPart";
  static String get bodyPart => tr(bodyPartKey);

  static const String dailyCaloriesConsumedKey = "dailyCaloriesConsumed";
  static String get dailyCaloriesConsumed => tr(dailyCaloriesConsumedKey);

  static const String dailyCaloriesBurnedToBeKey = "dailyCaloriesBurnedToBe";
  static String get dailyCaloriesBurnedToBe => tr(dailyCaloriesBurnedToBeKey);

  static const String fitnessGoalKey = "fitnessGoal";
  static String get fitnessGoal => tr(fitnessGoalKey);

  static const String selectPrimaryGoalKey = "selectPrimaryGoal";
  static String get selectPrimaryGoal => tr(selectPrimaryGoalKey);

  static const String enterTargetWeightKey = "enterTargetWeight";
  static String get enterTargetWeight => tr(enterTargetWeightKey);

  static const String selectNumberOfDaysKey = "selectNumberOfDays";
  static String get selectNumberOfDays => tr(selectNumberOfDaysKey);

  static const String selectPreferenceKey = "selectPreference";
  static String get selectPreference => tr(selectPreferenceKey);

  static const String myExerciseKey = "myExercise";
  static String get myExercise => tr(myExerciseKey);

  static const String trainersExerciseKey = "trainersExercise";
  static String get trainersExercise => tr(trainersExerciseKey);

  static const String addedByTrainerKey = "addedByTrainer";
  static String get addedByTrainer => tr(addedByTrainerKey);

  static const String recentlyTrackedKey = "recentlyTracked";
  static String get recentlyTracked => tr(recentlyTrackedKey);

  static const String addExerciseKey = "addExercise";
  static String get addExercise => tr(addExerciseKey);

  static const String addOwnExerciseKey = "addOwnExercise";
  static String get addOwnExercise => tr(addOwnExerciseKey);

  static const String exerciseNameKey = "exerciseName";
  static String get exerciseName => tr(exerciseNameKey);

  static const String enterExerciseNameKey = "enterExerciseName";
  static String get enterExerciseName => tr(enterExerciseNameKey);

  static const String selectSetTypeKey = "selectSetType";
  static String get selectSetType => tr(selectSetTypeKey);

  static const String addImageVideoKey = "addImageVideo";
  static String get addImageVideo => tr(addImageVideoKey);

  static const String clickHereKey = "clickHere";
  static String get clickHere => tr(clickHereKey);

  static const String addVideoLinkKey = "addVideoLink";
  static String get addVideoLink => tr(addVideoLinkKey);

  static const String uploadImageVideoKey = "uploadImageVideo";
  static String get uploadImageVideo => tr(uploadImageVideoKey);

  static const String goalAndPreferenceKey = "goalAndPreference";
  static String get goalAndPreference => tr(goalAndPreferenceKey);

  static const String enterCaloriesKey = "enterCalories";
  static String get enterCalories => tr(enterCaloriesKey);

  static const String selectYourPreferenceKey = "selectYourPreference";
  static String get selectYourPreference => tr(selectYourPreferenceKey);

  static const String workoutDaysPlanningKey = "workoutDaysPlanning";
  static String get workoutDaysPlanning => tr(workoutDaysPlanningKey);

  static const String crossfitKey = "crossfit";
  static String get crossfit => tr(crossfitKey);

  static const String functionalKey = "functional";
  static String get functional => tr(functionalKey);

  static const String freeBodyKey = "freeBody";
  static String get freeBody => tr(freeBodyKey);

  static const String coreKey = "core";
  static String get core => tr(coreKey);

  static const String strengthTrainingKey = "strengthTraining";
  static String get strengthTraining => tr(strengthTrainingKey);

  static const String aerobicTrainingKey = "aerobicTraining";
  static String get aerobicTraining => tr(aerobicTrainingKey);

  static const String abdominalKey = "abdominal";
  static String get abdominal => tr(abdominalKey);

  static const String hamstringsKey = "hamstrings";
  static String get hamstrings => tr(hamstringsKey);

  static const String tricepsKey = "triceps";
  static String get triceps => tr(tricepsKey);

  static const String absKey = "abs";
  static String get abs => tr(absKey);

  static const String bicepsKey = "biceps";
  static String get biceps => tr(bicepsKey);

  static const String fullLegsKey = "fullLegs";
  static String get fullLegs => tr(fullLegsKey);

  static const String quadricepsKey = "quadriceps";
  static String get quadriceps => tr(quadricepsKey);

  static const String setType1Key = "setType1";
  static String get setType1 => tr(setType1Key);

  static const String setType2Key = "setType2";
  static String get setType2 => tr(setType2Key);

  static const String setType3Key = "setType3";
  static String get setType3 => tr(setType3Key);

  static const String setType4Key = "setType4";
  static String get setType4 => tr(setType4Key);

  static const String supportedFormatsNoteKey = "supportedFormatsNote";
  static String get supportedFormatsNote => tr(supportedFormatsNoteKey);

  static const String selectFitnessGoalKey = "selectFitnessGoal";
  static String get selectFitnessGoal => tr(selectFitnessGoalKey);

  static const String enterCaloriesMsgKey = "enterCaloriesMsg";
  static String get enterCaloriesMsg => tr(enterCaloriesMsgKey);

  static const String deleteExerciseKey = "deleteExercise";
  static String get deleteExercise => tr(deleteExerciseKey);

  static const String deleteExerciseMsgKey = "deleteExerciseMsg";
  static String get deleteExerciseMsg => tr(deleteExerciseMsgKey);

  static const String deleteExerciseSuccessMsgKey = "deleteExerciseSuccessMsg";
  static String get deleteExerciseSuccessMsg => tr(deleteExerciseSuccessMsgKey);

  static const String searchWorkoutPlanKey = "searchWorkoutPlan";
  static String get searchWorkoutPlan => tr(searchWorkoutPlanKey);

  static const String inOrderToLoseKey = "inOrderToLose";
  static String get inOrderToLose => tr(inOrderToLoseKey);

  static const String inOrderToGainKey = "inOrderToGain";
  static String get inOrderToGain => tr(inOrderToGainKey);

  static const String youNeedToConsumeKey = "youNeedToConsume";
  static String get youNeedToConsume => tr(youNeedToConsumeKey);

  static const String youNeedToBurnAtleastKey = "youNeedToBurnAtleast";
  static String get youNeedToBurnAtleast => tr(youNeedToBurnAtleastKey);

  static const String toAchieveYourDesiredGoalInKey = "toAchieveYourDesiredGoalIn";
  static String get toAchieveYourDesiredGoalIn => tr(toAchieveYourDesiredGoalInKey);

  static const String caloriesToBeConsumedKey = "caloriesToBeConsumed";
  static String get caloriesToBeConsumed => tr(caloriesToBeConsumedKey);

  static const String caloriesToBeBurntKey = "caloriesToBeBurnt";
  static String get caloriesToBeBurnt => tr(caloriesToBeBurntKey);

  static const String setMyCaloriesGoalKey = "setMyCaloriesGoal";
  static String get setMyCaloriesGoal => tr(setMyCaloriesGoalKey);

  static const String startDateKey = "startDate";
  static String get startDate => tr(startDateKey);

  static const String setMyCaloriesConsumptionGoalOfKey = "setMyCaloriesConsumptionGoalOf";
  static String get setMyCaloriesConsumptionGoalOf => tr(setMyCaloriesConsumptionGoalOfKey);

  static const String setMyCaloriesBurnGoalOfKey = "setMyCaloriesBurnGoalOf";
  static String get setMyCaloriesBurnGoalOf => tr(setMyCaloriesBurnGoalOfKey);

  static const String numberOfDaysKey = "numberOfDays";
  static String get numberOfDays => tr(numberOfDaysKey);

  static const String kcalPerDayKey = "kcalPerDay";
  static String get kcalPerDay => tr(kcalPerDayKey);

  static const String chooseImageKey = "chooseImage";
  static String get chooseImage => tr(chooseImageKey);

  static const String resetKey = "reset";
  static String get reset => tr(resetKey);

  static const String dietTypeKey = "dietType";
  static String get dietType => tr(dietTypeKey);

  static const String exerciseTypeKey = "exerciseType";
  static String get exerciseType => tr(exerciseTypeKey);

  static const String changeDietPlanKey = "changeDietPlan";
  static String get changeDietPlan => tr(changeDietPlanKey);

  static const String changeWorkoutPlanKey = "changeWorkoutPlan";
  static String get changeWorkoutPlan => tr(changeWorkoutPlanKey);

  static const String changePlanMsgKey = "changePlanMsg";
  static String get changePlanMsg => tr(changePlanMsgKey);

  /// ----------------------------My Profile --------------------------///

  static const String myProfileKey = "myProfile";
  static String get myProfile => tr(myProfileKey);

  static const String basicInformationKey = "basicInformation";
  static String get basicInformation => tr(basicInformationKey);

  /// ---------------------------- Recipe --------------------------///

  static const String addRecipeKey = "addRecipe";
  static String get addRecipe => tr(addRecipeKey);

  static const String recipeNameKey = "recipeName";
  static String get recipeName => tr(recipeNameKey);

  static const String nameOfYourRecipeKey = "nameOfYourRecipe";
  static String get nameOfYourRecipe => tr(nameOfYourRecipeKey);

  static const String writeIngredientsInstructionsKey = "writeIngredientsInstructions";
  static String get writeIngredientsInstructions => tr(writeIngredientsInstructionsKey);

  static const String totalCaloriesKey = "totalCalories";
  static String get totalCalories => tr(totalCaloriesKey);

  static const String caloriesInKcalKey = "caloriesInKcal";
  static String get caloriesInKcal => tr(caloriesInKcalKey);

  static const String prepTimeKey = "prepTime";
  static String get prepTime => tr(prepTimeKey);

  static const String searchAnyRecipeKey = "searchAnyRecipe";
  static String get searchAnyRecipe => tr(searchAnyRecipeKey);

  static const String newlyAddedThisWeekKey = "newlyAddedThisWeek";
  static String get newlyAddedThisWeek => tr(newlyAddedThisWeekKey);

  static const String ingredientsKey = "ingredients";
  static String get ingredients => tr(ingredientsKey);

  static const String instructionsKey = "instructions";
  static String get instructions => tr(instructionsKey);

  static const String newestKey = "newest";
  static String get newest => tr(newestKey);

  static const String noRecipeMsgKey = "noRecipeMsg";
  static String get noRecipeMsg => tr(noRecipeMsgKey);

  static const String noIngredientsMsgKey = "noIngredientsMsg";
  static String get noIngredientsMsg => tr(noIngredientsMsgKey);

  static const String selectOptionMsgKey = "selectOptionMsg";
  static String get selectOptionMsg => tr(selectOptionMsgKey);

  static const String tryOutKey = "tryOut";
  static String get tryOut => tr(tryOutKey);

  static const String countPlusKey = "countPlus";
  static String countPlus(String count) {
    return tr(countPlusKey, namedArgs: {'count': count});
  }

  static const String variousMsgKey = "variousMsg";
  static String get variousMsg => tr(variousMsgKey);

  static const String habitAddedMsgKey = "habitAddedMsg";
  static String get habitAddedMsg => tr(habitAddedMsgKey);

  static const String exploreKey = "explore";
  static String get explore => tr(exploreKey);

  static const String checkYourOffersKey = "checkYourOffers";
  static String get checkYourOffers => tr(checkYourOffersKey);

  static const String expiryKey = "expiry";
  static String get expiry => tr(expiryKey);

  static const String redeemKey = "redeem";
  static String get redeem => tr(redeemKey);

  static const String chooseOptionKey = "chooseOption";
  static String get chooseOption => tr(chooseOptionKey);

  static const String skipAndSetLaterKey = "skipAndSetLater";
  static String get skipAndSetLater => tr(skipAndSetLaterKey);

  static const String setManuallyKey = "setManually";
  static String get setManually => tr(setManuallyKey);

  static const String setYourGoalManuallyKey = "setYourGoalManually";
  static String get setYourGoalManually => tr(setYourGoalManuallyKey);

  static const String continueWordKey = "continueWord";
  static String get continueWord => tr(continueWordKey);

  static const String foodTrackedMsgKey = "foodTrackedMsg";
  static String get foodTrackedMsg => tr(foodTrackedMsgKey);

  static const String weightAddedMsgKey = "weightAddedMsg";
  static String get weightAddedMsg => tr(weightAddedMsgKey);

  static const String noOfDaysRemainedPart1Key = "noOfDaysRemainedPart1";
  static String get noOfDaysRemainedPart1 => tr(noOfDaysRemainedPart1Key);

  static const String noOfDaysRemainedPart2Key = "noOfDaysRemainedPart2";
  static String get noOfDaysRemainedPart2 => tr(noOfDaysRemainedPart2Key);

  static const String goalEndedKey = "goalEnded";
  static String get goalEnded => tr(goalEndedKey);

  static const String goalEndedPart2Key = "goalEndedPart2";
  static String get goalEndedPart2 => tr(goalEndedPart2Key);

  static const String clickHereWordKey = "clickHereWord";
  static String get clickHereWord => tr(clickHereWordKey);

  static const String allDataBaseKey = "allDataBase";
  static String get allDataBase => tr(allDataBaseKey);

  static const String dietPlanKey = "dietPlan";
  static String get dietPlan => tr(dietPlanKey);

  static const String dietPlanAssignedKey = "dietPlanAssigned";
  static String get dietPlanAssigned => tr(dietPlanAssignedKey);

  static const String searchDietPlanKey = "searchDietPlan";
  static String get searchDietPlan => tr(searchDietPlanKey);

  static const String congratulationsKey = "congratulations";
  static String get congratulations => tr(congratulationsKey);

  static const String upcomingPlansKey = "upcomingPlans";
  static String get upcomingPlans => tr(upcomingPlansKey);

  static const String planWillStartOnKey = "planWillStartOn";
  static String get planWillStartOn => tr(planWillStartOnKey);

  static const String planWasStartOnKey = "planWasStartOn";
  static String get planWasStartOn => tr(planWasStartOnKey);

  static const String tryOurStandardPlansKey = "tryOurStandardPlans";
  static String get tryOurStandardPlans => tr(tryOurStandardPlansKey);

  static const String planHistoryKey = "planHistory";
  static String get planHistory => tr(planHistoryKey);

  static const String progressChartKey = "progressChart";
  static String get progressChart => tr(progressChartKey);

  static const String weightDeletedMsgKey = "weightDeletedMsg";
  static String get weightDeletedMsg => tr(weightDeletedMsgKey);

  static const String deleteMeasurementKey = "deleteMeasurement";
  static String get deleteMeasurement => tr(deleteMeasurementKey);

  static const String deleteMeasurementMesKey = "deleteMeasurementMes";
  static String get deleteMeasurementMes => tr(deleteMeasurementMesKey);

  static const String selecteFitnessLevelKey = "selecteFitnessLevel";
  static String get selecteFitnessLevel => tr(selecteFitnessLevelKey);

  static const String fitnessLevelKey = "fitnessLevel";
  static String get fitnessLevel => tr(fitnessLevelKey);

  static const String addFullBodyMeasureKey = "addFullBodyMeasure";
  static String get addFullBodyMeasure => tr(addFullBodyMeasureKey);

  static const String selectFitnessGoalAndLevelKey = "selectFitnessGoalAndLevel";
  static String get selectFitnessGoalAndLevel => tr(selectFitnessGoalAndLevelKey);

  static const String invalidCustomerNameSpacesKey = "invalidCustomerNameSpaces";
  static String get invalidCustomerNameSpaces => tr(invalidCustomerNameSpacesKey);

  static const String invalidCustomerNameNumbersKey = "invalidCustomerNameNumbers";
  static String get invalidCustomerNameNumbers => tr(invalidCustomerNameNumbersKey);

  static const String internalServerErrorKey = "internalServerError";
  static String get internalServerError => tr(internalServerErrorKey);

  static const String internalServerErrorMsgKey = "internalServerErrorMsg";
  static String get internalServerErrorMsg => tr(internalServerErrorMsgKey);

  static const String noInternetConnectionKey = "noInternetConnection";
  static String get noInternetConnection => tr(noInternetConnectionKey);

  static const String tryAgainKey = "tryAgain";
  static String get tryAgain => tr(tryAgainKey);

  static const String confirmKey = "confirm";
  static String get confirm => tr(confirmKey);

  static const String continueToGoalKey = "continueToGoal";
  static String get continueToGoal => tr(continueToGoalKey);

  static const String confirmGoalKey = "confirmGoal";
  static String get confirmGoal => tr(confirmGoalKey);

  static const String startYourJourneyKey = "startYourJourney";
  static String get startYourJourney => tr(startYourJourneyKey);

  static const String searchMembershipPlanKey = "searchMembershipPlan";
  static String get searchMembershipPlan => tr(searchMembershipPlanKey);

  static const String membershipPlanKey = "membershipPlan";
  static String get membershipPlan => tr(membershipPlanKey);

  static const String buyNowKey = "buyNow";
  static String get buyNow => tr(buyNowKey);

  static const String planDetailsKey = "planDetails";
  static String get planDetails => tr(planDetailsKey);

  static const String planNameKey = "planName";
  static String get planName => tr(planNameKey);

  static const String billingDetailsKey = "billingDetails";
  static String get billingDetails => tr(billingDetailsKey);

  static const String planPriceKey = "planPrice";
  static String get planPrice => tr(planPriceKey);

  static const String gstAmountKey = "gstAmount";
  static String get gstAmount => tr(gstAmountKey);

  static const String billingDateKey = "billingDate";
  static String get billingDate => tr(billingDateKey);

  static const String totalPayablePriceKey = "totalPayablePrice";
  static String get totalPayablePrice => tr(totalPayablePriceKey);

  static const String discountKey = "discount";
  static String get discount => tr(discountKey);

  static const String trainerKey = "trainer";
  static String get trainer => tr(trainerKey);

  static const String makePaymentKey = "makePayment";
  static String get makePayment => tr(makePaymentKey);

  static const String enterCouponCodeKey = "enterCouponCode";
  static String get enterCouponCode => tr(enterCouponCodeKey);

  static const String couponCodeAppliedKey = "couponCodeApplied";
  static String get couponCodeApplied => tr(couponCodeAppliedKey);

  static const String purchasedMemberShipKey = "purchasedMemberShip";
  static String get purchasedMemberShip => tr(purchasedMemberShipKey);

  static const String purchasedMemberShipMsgKey = "purchasedMemberShipMsg";
  static String get purchasedMemberShipMsg => tr(purchasedMemberShipMsgKey);

  static const String ourTrainerKey = "ourTrainer";
  static String get ourTrainer => tr(ourTrainerKey);

  static const String exitAppKey = "exitApp";
  static String get exitApp => tr(exitAppKey);

  static const String exitAppMsgKey = "exitAppMsg";
  static String get exitAppMsg => tr(exitAppMsgKey);

  static const String weightTrainingLibraryKey = "weightTrainingLibrary";
  static String get weightTrainingLibrary => tr(weightTrainingLibraryKey);

  static const String outOfKey = "outOf";
  static String get outOf => tr(outOfKey);

  static const String viewMyMeasurementsKey = "viewMyMeasurements";
  static String get viewMyMeasurements => tr(viewMyMeasurementsKey);

  static const String logHistoryKey = "logHistory";
  static String get logHistory => tr(logHistoryKey);

  static const String viewRecipeKey = "viewRecipe";
  static String get viewRecipe => tr(viewRecipeKey);

  static const String burnedCalculatorKey = "burnedCalculator";
  static String get burnedCalculator => tr(burnedCalculatorKey);

  static const String offersKey = "offers";
  static String get offers => tr(offersKey);

  static const String aboutTheOfferKey = "aboutTheOffer";
  static String get aboutTheOffer => tr(aboutTheOfferKey);

  static const String offerDetailsKey = "offerDetails";
  static String get offerDetails => tr(offerDetailsKey);

  static const String howToRedeemKey = "howToRedeem";
  static String get howToRedeem => tr(howToRedeemKey);

  static const String totalDaysKey = "totalDays";
  static String get totalDays => tr(totalDaysKey);

  static const String workoutSessionsPerWeekKey = "workoutSessionsPerWeek";
  static String get workoutSessionsPerWeek => tr(workoutSessionsPerWeekKey);

  static const String myFitnessGoalKey = "myFitnessGoal";
  static String get myFitnessGoal => tr(myFitnessGoalKey);

  static const String moreDetailsKey = "moreDetails";
  static String get moreDetails => tr(moreDetailsKey);

  static const String toBurntPerWorkoutKey = "toBurntPerWorkout";
  static String get toBurntPerWorkout => tr(toBurntPerWorkoutKey);

  static const String endDateKey = "endDate";
  static String get endDate => tr(endDateKey);

  static const String myGoalDetailsKey = "myGoalDetails";
  static String get myGoalDetails => tr(myGoalDetailsKey);

  static const String goalTrackingAnalysisKey = "goalTrackingAnalysis";
  static String get goalTrackingAnalysis => tr(goalTrackingAnalysisKey);

  static const String consumePerDayKey = "consumePerDay";
  static String get consumePerDay => tr(consumePerDayKey);

  static const String viewAnalysisKey = "viewAnalysis";
  static String get viewAnalysis => tr(viewAnalysisKey);

  static const String workoutReferenceNoteKey = "workoutReferenceNote";
  static String get workoutReferenceNote => tr(workoutReferenceNoteKey);

  static const String referenceDataKey = "referenceData";
  static String get referenceData => tr(referenceDataKey);

  static const String appReferenceInfoKey = "appReferenceInfo";
  static String get appReferenceInfo => tr(appReferenceInfoKey);

  ///Articles
  static const String readFromKey = "readFrom";
  static String get readFrom => tr(readFromKey);

  static const String variousArticlesKey = "variousArticles";
  static String get variousArticles => tr(variousArticlesKey);

  static const String curatedForYouKey = "curatedForYou";
  static String get curatedForYou => tr(curatedForYouKey);

  static const String searchAnyArticleKey = "searchAnyArticle";
  static String get searchAnyArticle => tr(searchAnyArticleKey);

  static const String popularKey = "popular";
  static String get popular => tr(popularKey);

  static const String emailAddressKey = "emailAddress";
  static String get emailAddress => tr(emailAddressKey);

  static const String confirmYourPasswordKey = "confirmYourPassword";
  static String get confirmYourPassword => tr(confirmYourPasswordKey);

  static const String usernameEmailKey = "usernameEmail";
  static String get usernameEmail => tr(usernameEmailKey);

  static const String workoutStartedAtKey = "workoutStartedAt";
  static String get workoutStartedAt => tr(workoutStartedAtKey);

  static const String startWorkoutActivityKey = "startWorkoutActivity";
  static String get startWorkoutActivity => tr(startWorkoutActivityKey);

  static const String totalWorkoutTimeKey = "totalWorkoutTime";
  static String get totalWorkoutTime => tr(totalWorkoutTimeKey);

  static const String youCheckedIndAtKey = "youCheckedIndAt";
  static String get youCheckedIndAt => tr(youCheckedIndAtKey);

  static const String selectYourFitnessKey = "selectYourFitness";
  static String get selectYourFitness => tr(selectYourFitnessKey);

  static const String averagePerWorkoutKey = "averagePerWorkout";
  static String get averagePerWorkout => tr(averagePerWorkoutKey);

  static const String suitableKey = "suitable";
  static String get suitable => tr(suitableKey);

  static const String fromBelowKey = "fromBelow";
  static String get fromBelow => tr(fromBelowKey);

  static const String inOrderToMaintainKey = "inOrderToMaintain";
  static String get inOrderToMaintain => tr(inOrderToMaintainKey);

  static const String youLooseKey = "youLoose";
  static String get youLoose => tr(youLooseKey);

  static const String youGainKey = "youGain";
  static String get youGain => tr(youGainKey);

  static const String goalOfKey = "goalOf";
  static String get goalOf => tr(goalOfKey);

  static const String isSetKey = "isSet";
  static String get isSet => tr(isSetKey);

  static const String recordWorkoutKey = "recordWorkout";
  static String get recordWorkout => tr(recordWorkoutKey);

  static const String articlesKey = "articles";
  static String get articles => tr(articlesKey);

  static const String exerciseAddedKey = "exerciseAdded";
  static String get exerciseAdded => tr(exerciseAddedKey);

  static const String editNoteKey = "editNote";
  static String get editNote => tr(editNoteKey);

  static const String clickHereToReplaceImageKey = "clickHereToReplaceImage";
  static String get clickHereToReplaceImage => tr(clickHereToReplaceImageKey);

  static const String accountSettingsKey = "accountSettings";
  static String get accountSettings => tr(accountSettingsKey);

  static const String dateJoinedKey = "dateJoined";
  static String get dateJoined => tr(dateJoinedKey);

  static const String registeredPhoneNumberKey = "registeredPhoneNumber";
  static String get registeredPhoneNumber => tr(registeredPhoneNumberKey);

  static const String registeredEmailIdKey = "registeredEmailId";
  static String get registeredEmailId => tr(registeredEmailIdKey);

  static const String deleteAccountKey = "deleteAccount";
  static String get deleteAccount => tr(deleteAccountKey);

  static const String deleteAccountMsgKey = "deleteAccountMsg";
  static String get deleteAccountMsg => tr(deleteAccountMsgKey);

  static const String deleteYourAccountKey = "deleteYourAccount";
  static String get deleteYourAccount => tr(deleteYourAccountKey);

  static const String deleteAccountSureMsgKey = "deleteAccountSureMsg";
  static String get deleteAccountSureMsg => tr(deleteAccountSureMsgKey);

  static const String proceedKey = "proceed";
  static String get proceed => tr(proceedKey);

  static const String greatJob2Key = "greatJob2";
  static String get greatJob2 => tr(greatJob2Key);

  static const String keepUpAmazingWorkKey = "keepUpAmazingWork";
  static String get keepUpAmazingWork => tr(keepUpAmazingWorkKey);

  static const String reportPostMsgKey = "reportPostMsg";
  static String get reportPostMsg => tr(reportPostMsgKey);
  static const String callNewSvg = 'assets/svg/call_new.svg';
  static const String dateNewSvg = 'assets/svg/date_new.svg';
  static const String emailNewSvg = 'assets/svg/email_new.svg';

  static const String fbsKey = "fbs";
  static String get fbs => tr(fbsKey);

  static const String preBreakfastKey = "preBreakfast";
  static String get preBreakfast => tr(preBreakfastKey);

  static const String postBreakfastKey = "postBreakfast";
  static String get postBreakfast => tr(postBreakfastKey);

  static const String preLunchKey = "preLunch";
  static String get preLunch => tr(preLunchKey);

  static const String postLunchKey = "postLunch";
  static String get postLunch => tr(postLunchKey);

  static const String preDinnerKey = "preDinner";
  static String get preDinner => tr(preDinnerKey);

  static const String postDinnerKey = "postDinner";
  static String get postDinner => tr(postDinnerKey);

  static const String rbsRandomBloodSugarKey = "rbsRandomBloodSugar";
  static String get rbsRandomBloodSugar => tr(rbsRandomBloodSugarKey);

  static const String glucoseTrackerKey = "glucoseTracker";
  static String get glucoseTracker => tr(glucoseTrackerKey);

  static const String analysisKey = "analysis";
  static String get analysis => tr(analysisKey);

  static const String graphContentKey = "Glucose Graph Content Goes Here";
  static String get graphContent => tr(graphContentKey);

  static const String glucoseGraphKey = "glucoseGraph";
  static String get glucoseGraph => tr(glucoseGraphKey);

  static const String myGlucoseHistoryKey = "myGlucoseHistory";
  static String get myGlucoseHistory => tr(myGlucoseHistoryKey);

  static const String editGlucoseKey = "editGlucose";
  static String get editGlucose => tr(editGlucoseKey);

  static const String deleteGlucoseKey = "deleteGlucose";
  static String get deleteGlucose => tr(deleteGlucoseKey);

  static const String underWeightKey = "underWeight";
  static String get underWeight => tr(underWeightKey);

  static const String normalKey = "normal";
  static String get normal => tr(normalKey);

  static const String overWeightKey = "overWeight";
  static String get overWeight => tr(overWeightKey);

  static const String obeseKey = "obese";
  static String get obese => tr(obeseKey);

  static const String extremelyObeseKey = "extremelyObese";
  static String get extremelyObese => tr(extremelyObeseKey);

  static const String mySubscriptionsKey = "mySubscriptions";
  static String get mySubscriptions => tr(mySubscriptionsKey);

  static const String personalTrainingKey = "personalTraining";
  static String get personalTraining => tr(personalTrainingKey);

  static const String pTSubscriptionValidTillKey = "pTSubscriptionValidTill";
  static String get pTSubscriptionValidTill => tr(pTSubscriptionValidTillKey);

  static const String recordedSessionsKey = "recordedSessions";
  static String get recordedSessions => tr(recordedSessionsKey);

  static const String pendingSessionsKey = "pendingSessions";
  static String get pendingSessions => tr(pendingSessionsKey);

  static const String totalSessionsKey = "totalSessions";
  static String get totalSessions => tr(totalSessionsKey);

  static const String noShowKey = "noShow";
  static String get noShow => tr(noShowKey);

  static const String sessionRequestsKey = "sessionRequests";
  static String get sessionRequests => tr(sessionRequestsKey);

  static const String sessionTopicKey = "sessionTopic";
  static String get sessionTopic => tr(sessionTopicKey);

  static const String scheduledAtKey = "scheduledAt";
  static String get scheduledAt => tr(scheduledAtKey);

  static const String noActionWarningKey = "noActionWarning";
  static String get noActionWarning => tr(noActionWarningKey);

  static const String acceptKey = "accept";
  static String get accept => tr(acceptKey);

  static const String installmentKey = "installment";
  static String get installment => tr(installmentKey);

  static const String paidAmountKey = "paidAmount";
  static String get paidAmount => tr(paidAmountKey);

  static const String balanceAmountKey = "balanceAmount";
  static String get balanceAmount => tr(balanceAmountKey);

  static const String dateKey = "date";
  static String get date => tr(dateKey);

  static const String statusKey = "status";
  static String get status => tr(statusKey);

  static const String ptKey = "pt";
  static String get pt => tr(ptKey);

  static const String feedbackOrComplaintsKey = "feedbackOrComplaints";
  static String get feedbackOrComplaints => tr(feedbackOrComplaintsKey);

  static const String feedbackOrComplaintKey = "feedbackOrComplaint";
  static String get feedbackOrComplaint => tr(feedbackOrComplaintKey);

  static const String feedBackScreenMsgKey = "feedBackScreenMsg";
  static String get feedBackScreenMsg => tr(feedBackScreenMsgKey);

  static const String questionMsgKey = "questionMsg";
  static String get questionMsg => tr(questionMsgKey);

  static const String howAreWeDoingKey = "howAreWeDoing";
  static String get howAreWeDoing => tr(howAreWeDoingKey);

  static const String liveGymTrafficKey = "liveGymTraffic";
  static String get liveGymTraffic => tr(liveGymTrafficKey);

  static const String peopleWorkingOutKey = "peopleWorkingOut";
  static String get peopleWorkingOut => tr(peopleWorkingOutKey);

  static const String liveGymTrafficNoteKey = "liveGymTrafficNote";
  static String get liveGymTrafficNote => tr(liveGymTrafficNoteKey);

  static const String lastWeeksTrafficKey = "lastWeeksTraffic";
  static String get lastWeeksTraffic => tr(lastWeeksTrafficKey);

  static const String allTimeKey = "allTime";
  static String get allTime => tr(allTimeKey);

  static const String morningKey = "morning";
  static String get morning => tr(morningKey);

  static const String afternoonKey = "afternoon";
  static String get afternoon => tr(afternoonKey);

  static const String eveningKey = "evening";
  static String get evening => tr(eveningKey);

  static const String inviteContactsKey = "inviteContacts";
  static String get inviteContacts => tr(inviteContactsKey);

  static const String shareReferralDetailsKey = "shareReferralDetails";
  static String get shareReferralDetails => tr(shareReferralDetailsKey);

  static const String referNowKey = "referNow";
  static String get referNow => tr(referNowKey);

  static const String myCouponKey = "myCoupon";
  static String get myCoupon => tr(myCouponKey);

  static const String browseCouponsKey = "browseCoupons";
  static String get browseCoupons => tr(browseCouponsKey);

  //  -------------------------------  String Section End ---------------------------------

  //--------------------Glucose Monitor Screen----------------------------------
  static const String appleSvg = "assets/svg/apple.svg";
  static const String calenderSvg = "assets/svg/calender.svg";
  static const String preBreakfastSvg = "assets/svg/pre_breakfast.svg";
  static const String preDinnerSvg = "assets/svg/pre_dinner.svg";
  static const String preLunchSvg = "assets/svg/pre_lunch.svg";
  static const String postBreakfastSvg = "assets/svg/post_breakfast.svg";
  static const String postLunchSvg = "assets/svg/post_lunch.svg";
  static const String postDinnerSvg = "assets/svg/post_dinner.svg";
  static const String rbsSugarSvg = "assets/svg/rbs_sugar.svg";
  static const String glucose = "assets/images/glucose.png";

//  -------------------------------  Image Section Start ---------------------------------
  static const String languagePath = "assets/languages";
  static const String noProfileImg = "assets/images/no_profile.png";
  static const String menuImg = "assets/images/menu.png";
  static const String starImg = "assets/images/star.png";
  static const String bannerImg = "assets/images/banner.png";
  static const String aspect1Img = "assets/images/aspect1.png";
  static const String aspect2Img = "assets/images/aspect2.png";
  static const String aspect3Img = "assets/images/aspect3.png";
  static const String homeworkImg = "assets/images/homeworkImg.png";
  static const String videoImg = "assets/images/videoImg.png";
  static const String activityImg = "assets/images/activity.png";
  static const String clappingImg = "assets/images/clapping.png";
  static const String addImg = "assets/images/add.png";
  static const String communityImg = "assets/images/community.png";
  static const String noChallengeImg = "assets/images/no_challenge_image.png";
  static const String noImageFound = "assets/images/no_image_found.png";
  static const String blankImg = "assets/images/blank_img.png";
  static const String noProfileBoxImg = "assets/images/no-profile-img.png";
  static const String flashImg = "assets/images/flash.png";
  static const String errorScreenImg = "assets/images/error_screen.jpg";
  static const String clapsImg = "assets/images/claps.png";
  static const String leaderBoardImg = "assets/images/leader_board.png";
  static const String rankImg = "assets/images/rank.png";
  static const String postImg = "assets/images/post.png";
  static const String indiaImg = "assets/images/india_flag.jpg";
  static const String frenchImg = "assets/images/french.jpg";
  static const String uaeImg = "assets/images/uae.png";
  static const String crownImg = "assets/images/crown.png";
  static const String level0Img = "assets/images/level0.jpeg";
  static const String level1Img = "assets/images/rookie.jpeg";
  static const String level2Img = "assets/images/fighter.jpeg";
  static const String level3Img = "assets/images/warrior.jpeg";
  static const String level4Img = "assets/images/champion.jpeg";
  static const String level5Img = "assets/images/hero.jpeg";
  static const String level6Img = "assets/images/legend.png";
  static const String videoImage = "assets/images/video.png";
  static const String pdfImg = "assets/images/pdf.png";
  static const String notesImage = "assets/images/miscellaneous.png";
  static const String medicineImage = "assets/images/pills.png";
  static const String fastFoodImage = "assets/images/fast-food.png";
  static const String dietImage = "assets/images/diet.png";
  static const String symptomsImage = "assets/images/symptoms.png";
  static const String frontMeasureWebImg = "assets/images/new_front_measure_icon.webp";
  static const String backMeasureWebImg = "assets/images/new_back_measure_icon.png";
  static const String sideMeasureWebImg = "assets/images/new_side_measure_icon.webp";
  static const String measurementsImg = "assets/images/measurements.png";
  static const String checkUpsImg = "assets/images/check-ups.png";
  static const String heightImg = "assets/images/height.png";
  static const String cmImg = "assets/images/ruler.png";
  static const String lbsImg = "assets/images/lose-weight.png";
  static const String kgImg = "assets/images/dumbbell.png";
  static const String measureImg = "assets/images/meas.png";
  static const String bmiImg = "assets/images/bmi.png";
  static const String liveImg = "assets/images/live.png";
  static const String giftImg = "assets/images/gift.png";
  static const String glassImg = "assets/images/glass.png";
  static const String weightImg = "assets/images/weight.png";
  static const String diaryImg = "assets/images/diary.png";
  static const String workoutImg = "assets/images/workout.png";
  static const String trackYourDietImg = "assets/images/track_your_diet.png";
  static const String dietImg = "assets/images/diet_plan.png";
  static const String fileImage = "assets/images/file.png";
  static const String addAnyFileImage = "assets/images/add-file.png";
  static const String bottle1Image = "assets/images/bottle1.png";
  static const String bottle2Image = "assets/images/bottle2.png";
  static const String bottle3Image = "assets/images/mineral-water.png";
  static const String programsImg = "assets/images/programs.png";
  static const String membershipBgImg = "assets/images/wave1.png";
  static const String membership2BgImg = "assets/images/wave2.png";
  static const String browseImg = "assets/images/browse.png";
  static const String membershipImg = "assets/images/membership.png";
  static const String nonVegImg = "assets/images/non-veg.png";
  static const String vegImg = "assets/images/veg.png";
  static const String timeImg = "assets/images/time.png";
  static const String kcalImg = "assets/images/kcal.png";
  static const String fiberImg = "assets/images/fiber.png";
  static const String fatsImg = "assets/images/fats.png";
  static const String proteinsImg = "assets/images/proteins.png";
  static const String carbsImg = "assets/images/carbs.png";
  static const String referImg = "assets/images/refer.png";
  static const String thumbImg = "assets/images/thumb.png";
  static const String englishImg = "assets/images/english.png";
  static const String thaiImg = "assets/images/thai.png";
  static const String indonesiaImg = "assets/images/indonesia.png";
  static const String japanImg = "assets/images/japan.png";
  static const String leftArrowImg = "assets/images/left_arrow.png";
  static const String rightArrowImg = "assets/images/right_arrow.png";
  static const String maleImg = "assets/images/male.png";
  static const String femaleImg = "assets/images/female.png";
  static const String maleEightPercentBodyFatImg = "assets/images/male_eight_body_fat.png";
  static const String maleTenPercentBodyFatImg = "assets/images/male_ten_body_fat.png";
  static const String maleFifteenPercentBodyFatImg = "assets/images/male_fifteen_body_fat.png";
  static const String maleTwentyPercentBodyFatImg = "assets/images/male_twenty_body_fat.png";
  static const String maleTwentyFivePercentBodyFatImg = "assets/images/male_twenty_five_body_fat.png";
  static const String maleThirtyPercentBodyFatImg = "assets/images/male_thirty_body_fat.png";
  static const String maleThirtyFivePercentBodyFatImg = "assets/images/male_thirty_five_body_fat.png";
  static const String maleFortyPercentBodyFatImg = "assets/images/male_forty_body_fat.png";
  static const String femaleTwelvePercentBodyFatImg = "assets/images/female_twelve_body_fat.png";
  static const String femaleFifteenPercentBodyFatImg = "assets/images/female_fifteen_body_fat.png";
  static const String femaleTwentyPercentBodyFatImg = "assets/images/female_twenty_body_fat.png";
  static const String femaleTwentyFivePercentBodyFatImg = "assets/images/female_twenty_five_body_fat.png";
  static const String femaleThirtyPercentBodyFatImg = "assets/images/female_thirty_body_fat.png";
  static const String femaleThirtyFivePercentBodyFatImg = "assets/images/female_thirty_five_body_fat.png";
  static const String femaleFortyPercentBodyFatImg = "assets/images/female_forty_body_fat.png";
  static const String femaleFortyFivePercentBodyFatImg = "assets/images/female_forty_five_body_fat.png";
  static const String bmiMetterImg = "assets/images/bmi_metter.png";
  static const String weeklyTargetImg = "assets/images/weekly_target.png";
  static const String resetGoalPng = "assets/images/reset.png";
  static const String downArrowPng = "assets/images/down_arrow.png";
  static const String bmiMeterSvg = "assets/svg/bmi_meter.svg";
  static const String bmiPointerSvg = "assets/svg/bmi_pointer.svg";
  static const String articlesImg = "assets/images/articles.jpg";
  static const String referralImg = "assets/images/referral.png";
  static const String qrBorder = "assets/images/qr_border.png";

  //  -------------------------------  Image Section End  ---------------------------------

  //  ------------------------------- SVG Image Section  Start ---------------------------------
  static const String photoSvg = "assets/svg/photo.svg";
  static const String videoSvg = "assets/svg/video.svg";
  static const String addClientSvg = "assets/svg/add_client.svg";
  static const String cameraSvg = "assets/svg/camera.svg";
  static const String userSvg = "assets/svg/user.svg";
  static const String homeSvg = "assets/svg/home.svg";
  static const String communitySvg = "assets/svg/community.svg";
  static const String qrCodeSvg = "assets/svg/qr-code.svg";
  static const String personalTrainingSvg = "assets/svg/personal_training.svg";
  static const String dropdownSvg = "assets/svg/dropdown.svg";
  static const String selectedFood = "assets/svg/selected_food.svg";
  static const String uploadSvg = "assets/svg/upload.svg";
  static const String photographSvg = "assets/svg/photograph.svg";
  static const String downArrowSvg = "assets/svg/down_arrow.svg";
  static const String workoutArrowSvg = "assets/svg/workout_arrow.svg";
  static const String consumedSpoonSvg = "assets/svg/consumed_spoon.svg";
  static const String calorieSvg = "assets/svg/calories.svg";
  static const String adjustmentSvg = "assets/svg/adjustments.svg";
  static const String twoSpoonSvg = "assets/svg/twospoons.svg";
  static const String measurementSvg = "assets/svg/measurement.svg";
  static const String greyBeansSvg = "assets/svg/greybeans.svg";
  static const String greyCalorySvg = "assets/svg/greycalory.svg";
  static const String greyCarbsSvg = "assets/svg/greycarbs.svg";
  static const String greyFatssSvg = "assets/svg/greyfats.svg";
  static const String timeSvg = "assets/svg/time.svg";
  static const String beansSvg = "assets/svg/beans.svg";
  static const String grainSvg = "assets/svg/grain.svg";
  static const String juiceSvg = "assets/svg/juice.svg";
  static const String ingredientSvg = "assets/svg/ingredient.svg";
  static const String couponSvg = "assets/svg/coupon.svg";
  static const String infoSvg = "assets/svg/info.svg";

  // Measurements
  static const String bmiSvg = "assets/svg/bmi.svg";
  static const String bmrSvg = "assets/svg/bmr.svg";
  static const String bodyWeightSvg = "assets/svg/body_weight.svg";
  static const String bodyMetabolicAgeSvg = "assets/svg/age.svg";
  static const String chestSvg = "assets/svg/chest.svg";
  static const String waistSvg = "assets/svg/waist.svg";
  static const String stomachSvg = "assets/svg/stomach.svg";
  static const String hipSvg = "assets/svg/hip.svg";
  static const String bodyFatSvg = "assets/svg/body-fat.svg";
  static const String slimBodySvg = "assets/svg/slim-body.svg";
  static const String heightSvg = "assets/svg/height.svg";
  static const String legsSvg = "assets/svg/legs.svg";
  static const String bodySvg = "assets/svg/body.svg";
  static const String thigstSvg = "assets/svg/thighs.svg";
  static const String femaleSvg = "assets/svg/female.svg";
  static const String footSvg = "assets/svg/foot.svg";
  static const String medicalSvg = "assets/svg/medical.svg";
  static const String heartBeatSvg = "assets/svg/heart-beat.svg";
  static const String muscleSvg = "assets/svg/muscle.svg";
  static const String wristSvg = "assets/svg/wrist.svg";
  static const String shoulderSvg = "assets/svg/shoulder.svg";
  static const String neckSvg = "assets/svg/neck.svg";
  static const String armSvg = "assets/svg/arm.svg";
  static const String kneeSvg = "assets/svg/knee.svg";
  static const String graphSvg = "assets/svg/graph.svg";
  static const String quoteSvg = "assets/svg/quote.svg";
  static const String kcalsPng = "assets/svg/kcals.svg";
  static const String kcalsGreyPng = "assets/svg/kcals_grey.svg";
  static const String noDataSvg = "assets/svg/no_data.svg";
  static const String copySvg = "assets/svg/copy.svg";
  static const String commentRoundedSvg = "assets/svg/comment-rounded.svg";
  static const String likedUsersSvg = "assets/svg/liked_users.svg";
  static const String stateSvg = "assets/svg/state.svg";
  static const String landmarkSvg = "assets/svg/landmark.svg";
  static const String pinSvg = "assets/svg/pin.svg";
  static const String relationSvg = "assets/svg/relation.svg";
  static const String pinCircularSvg = "assets/svg/pin_circular.svg";
  static const String pdgSvg = "assets/svg/pdf.svg";
  static const String upcomingPlanSvg = "assets/svg/upcoming_plans.svg";
  static const String planHistorySvg = "assets/svg/plan_history.svg";
  static const String nutritionSvg = "assets/svg/nutrition.svg";
  static const String myWeightSvg = "assets/svg/my_weight.svg";
  static const String myHeightSvg = "assets/svg/my_height.svg";
  static const String internalServerSvg = 'assets/svg/internal_server.svg';
  static const String noInternetConnectionSvg = 'assets/svg/no_internet_connection.svg';
  static const String successCheckSvg = 'assets/svg/success_check.svg';

  //  ------------------------------- SVG Image Section End ---------------------------------

//  -------------------------------  Animation Section Start  ---------------------------------
  static const String comingSoonAnimation = "assets/animations/coming_soon.json";
  static const String loadingAnimation = "assets/animations/loading.json";
  static const String playAnimation = "assets/animations/play.json";
  static const String successAnimation = "assets/animations/success.json";
//  -------------------------------  Animation Section End  ---------------------------------


  static const String offersAndCouponsKey = "offersAndCouponsKey";
  static String get offersAndCoupons => tr(offersAndCouponsKey);


  ///Mujjafar Workout Plan
  /// --------------------------------- images ------------------------------------------- ///

  static const String dumbbell = "assets/svg/dumb_bell.svg";
  static const String chartBar = "assets/svg/chart_bar.svg";
  static const String lockDumbbell = "assets/svg/lock_dumbbell.svg";
  static const String searchBarChart = "assets/svg/search_bar_chart.svg";
  static const String myWorkPlan = "assets/svg/my_work_plan.svg";
  static const String clockSvg = "assets/svg/clock.svg";
  static const String pushUpSvg = "assets/svg/push_ups.svg";
  static const String runningSvg = "assets/svg/running.svg";
  static const String filterSvg = "assets/svg/filter.svg";
  static const String filterAppliedSvg = "assets/svg/filter_applied.svg";
  static const String forward = "assets/svg/back.svg";
  static const String calendar = "assets/svg/calendar.svg";
  static const String checkInCalenderSvg = "assets/svg/check_in_calender.svg";
  static const String commentSvg = "assets/svg/comment.svg";
  static const String scaleSvg = "assets/svg/scale.svg";
  static const String deleteSvg = "assets/svg/delete.svg";
  static const String editSvg = "assets/svg/edit.svg";
  static const String noWorkoutPlanSvg = "assets/svg/no_workout_plan.svg";
  static const String emptyDumbbellSvg = "assets/svg/empty_dumbbell.svg";
  static const String dumbbellFill = "assets/images/dumbell_fill.png";
  static const String pushUpPng = "assets/images/push_ups.png";
  static const String ballPushUpPng = "assets/images/ball_push_up.png";
  static const String lightBulb = "assets/images/lightbulb.png";
  static const String runningPng = "assets/images/running.png";
  static const String decorationPng = "assets/images/decoration.png";
  static const String adBanner = "assets/images/ad_banner.png";

//--------------------------------- Habit Tracker Images---------------------------------------
  static const String gymDumbell = "assets/images/dumbells.png";
  static const String restaurent = "assets/images/restaurent.png";
  static const String graphIcon = "assets/images/graph.png";
  static const String kcals = "assets/images/kcals.png";
  static const String trashImg = "assets/images/trash.png";
  static const String nutritionLogoSvg = "assets/svg/nutrition_logo.svg";
  static const String workoutLogoSvg = "assets/svg/workout_logo.svg";
  static const String homeDecorSvg = "assets/svg/home_decor.svg";
  static const String doubleArrowSvg = "assets/svg/double_arrow.svg";
  static const String menuAltSvg = "assets/svg/menu_alt.svg";

  static const String ydlNew = "YourDigitalLift";
  static const String ydlNewPackageName = "com.ydl.customeruniversal";
  // static const String ydlNewApiKey = "Fv14sMRkz8uYqd3VMbKy5RWMISnTooWGuC0bphwYN44=";
  static const String ydlNewApiKey = "wDgmH6BS0B5s/tcOmfAqtc2VuV9PpiulxB20/v4a0q0=";
  static const String ydlNewLogoAsset = "assets/app_icon/ydl_logo.png";

  // --------------------------- Universal FLAVOR DETAILS-------------------------


  static const String universal = "My Gym Solution";
  static const String universalPackageName = "com.gyms.proultimateuniversalapp";
  // static const String ydlNewApiKey = "Fv14sMRkz8uYqd3VMbKy5RWMISnTooWGuC0bphwYN44=";
  static const String universalApiKey = "9DDQJXqtMB7zoa8HMYtSUn6JeDcHBIIe5WZ6AuErCgs=";
  static const String universalLogoAsset = "assets/app_icon/ydl_logo.png";

  // --------------------------- Pro Ultimate Gym FLAVOR DETAILS-------------------------
  static const String proUltimateGym = "Pro Ultimate Gym";
  static const String proUltimateGymPackageName = "com.ydl.proultimategyms";
  static const String proUltimateGymApiKey = "9DDQJXqtMB7zoa8HMYtSUn6JeDcHBIIe5WZ6AuErCgs=";
  static const String proUltimateGymLogoAsset = "assets/app_icon/pug.png";
}

