// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import 'package:strong_kiddo/utils/app_colors.dart';
// import 'package:strong_kiddo/utils/app_string.dart';
// import 'package:strong_kiddo/utils/common_widgets.dart';
// import 'package:strong_kiddo/utils/utils.dart';
// import 'package:strong_kiddo/view/widgets/shimmer_widgets/profile_shimmer_widget.dart';
// import 'package:strong_kiddo/view_model/community/community_profile_view_model.dart';
//
// class EditProfileScreen extends StatefulWidget {
//   final String trainerId, customerUserType, customerUserId;
//   const EditProfileScreen({
//     super.key,
//     required this.trainerId,
//     required this.customerUserType,
//     required this.customerUserId,
//   });
//
//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends State<EditProfileScreen> {
//   final mobileViewFormKey = GlobalKey<FormState>();
//   final webViewFormKey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initCall();
//     });
//   }
//
//   Future initCall() async {
//     final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
//     communityProfileViewModel.customerProfileApiCall(customerUserId: widget.customerUserId, trainerId: widget.trainerId, context: context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
//
//     return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
//       if (constraints.maxWidth >= 600) {
//         return const Scaffold(
//           body: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text("Community Edit Profile"),
//                 Text("This page is coming soon! For now, please visit this page on a mobile device"),
//               ],
//             ),
//           ),
//         );
//       } else {
//         return Scaffold(
//           appBar: appBarWidget(
//             context: context,
//             mainWidget: textWidget(title: AppString.editProfile, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600),
//             elevation: 0,
//             centerTitle: true,
//             icon: Icons.arrow_back_ios_rounded,
//             onPressed: () {
//               navigateToPreviousScreen(context);
//             },
//           ),
//           body: Column(
//             children: [
//               Expanded(
//                 child: communityProfileViewModel.loading
//                     ? ProfileShimmerWidget(widthRatio: screenWidth, heightRatio: 45)
//                     : SingleChildScrollView(
//                         child: Form(
//                           key: mobileViewFormKey,
//                           child: Container(
//                             margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(title: AppString.firstName, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                           const SizedBox(height: 8),
//                                           textFormFieldBorderWidget(
//                                             hintText: AppString.enterFirstName,
//                                             prefixWidget: const Icon(Icons.account_circle),
//                                             textEditingController: communityProfileViewModel.firstNameController,
//                                             fontSize: screenWidth * 0.033,
//                                             keyboardType: TextInputType.text,
//                                             inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z]+$'))],
//                                             context: context,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 5,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(title: AppString.lastName, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                           const SizedBox(height: 5),
//                                           textFormFieldBorderWidget(
//                                             hintText: AppString.enterLastName,
//                                             prefixWidget: const Icon(Icons.account_circle),
//                                             textEditingController: communityProfileViewModel.lastNameController,
//                                             fontSize: screenWidth * 0.033,
//                                             keyboardType: TextInputType.text,
//                                             inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z]+$'))],
//                                             context: context,
//                                           ),
//                                         ],
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(title: AppString.weight, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                           const SizedBox(height: 8),
//                                           textFormFieldBorderWidget(
//                                             hintText: AppString.weight,
//                                             prefixWidget: const Icon(Icons.line_weight),
//                                             textEditingController: communityProfileViewModel.weightController,
//                                             fontSize: screenWidth * 0.033,
//                                             keyboardType: const numberKeyboard,
//                                             inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9.,]+'))],
//                                             // inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
//                                             // keyboardType: TextInputType.number,
//                                             context: context,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(width: 5),
//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(title: AppString.height, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                           const SizedBox(height: 5),
//                                           textFormFieldBorderWidget(
//                                             hintText: AppString.height,
//                                             prefixWidget: const Icon(Icons.height),
//                                             textEditingController: communityProfileViewModel.heightController,
//                                             fontSize: screenWidth * 0.033,
//                                             maxLength: 4,
//                                             inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
//                                             keyboardType: const numberKeyboard,
//                                             context: context,
//                                           ),
//                                         ],
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(title: AppString.birthDate, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                           const SizedBox(height: 8),
//                                           textFormFieldBorderWidget(
//                                             hintText: AppString.selectBirthDate,
//                                             readOnly: true,
//                                             prefixWidget: const Icon(Icons.calendar_month_rounded),
//                                             textEditingController: communityProfileViewModel.birthDateController,
//                                             onTapped: () async {
//                                               communityProfileViewModel.birthDateController.text = await Utils().datePicker(context: context, firstDate: DateTime(1950), lastDate: DateTime.now());
//                                             },
//                                             fontSize: screenWidth * 0.033,
//                                             keyboardType: TextInputType.text,
//                                             context: context,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 5,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(title: AppString.city, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                           const SizedBox(height: 8),
//                                           Row(
//                                             children: [
//                                               Expanded(
//                                                 child: textFormFieldBorderWidget(
//                                                   hintText: AppString.city,
//                                                   prefixWidget: const Icon(Icons.location_city),
//                                                   textEditingController: communityProfileViewModel.cityController,
//                                                   fontSize: screenWidth * 0.033,
//                                                   inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z,.-]+$'))],
//                                                   keyboardType: TextInputType.text,
//                                                   context: context,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.gender, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(
//                                   height: 3,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: SizedBox(
//                                         height: 30,
//                                         child: GestureDetector(
//                                           onTap: () {
//                                             communityProfileViewModel.changeGenderValueIndex(0);
//                                           },
//                                           child: Container(
//                                               decoration: BoxDecoration(
//                                                   borderRadius: BorderRadius.circular(50),
//                                                   border: communityProfileViewModel.currentIndex == 0
//                                                       ? Border.all(color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, width: 2)
//                                                       : Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor, width: 2)),
//                                               child: Center(child: textWidget(title: AppString.male, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal))),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 5),
//                                     Expanded(
//                                       child: SizedBox(
//                                         height: 30,
//                                         child: GestureDetector(
//                                           onTap: () {
//                                             communityProfileViewModel.changeGenderValueIndex(1);
//                                           },
//                                           child: Container(
//                                               decoration: BoxDecoration(
//                                                   borderRadius: BorderRadius.circular(50),
//                                                   border: communityProfileViewModel.currentIndex == 1
//                                                       ? Border.all(color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, width: 2)
//                                                       : Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor, width: 2)),
//                                               child: Center(child: textWidget(title: AppString.female, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal))),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 5),
//                                     Expanded(
//                                       child: SizedBox(
//                                         height: 30,
//                                         child: GestureDetector(
//                                           onTap: () {
//                                             communityProfileViewModel.changeGenderValueIndex(2);
//                                           },
//                                           child: Container(
//                                               decoration: BoxDecoration(
//                                                   borderRadius: BorderRadius.circular(50),
//                                                   border: communityProfileViewModel.currentIndex == 2
//                                                       ? Border.all(color: isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, width: 2)
//                                                       : Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor, width: 2)),
//                                               child: Center(child: textWidget(title: AppString.other, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal))),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.emailId, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.enterYourEmailId,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.emailController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.email_outlined),
//                                   validator: (value) {
//                                     if (value != null && value.isNotEmpty) {
//                                       if (!Utils().isEmailValid(value)) {
//                                         return 'Please enter a valid email address';
//                                       }
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.motivationStatus, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   textEditingController: communityProfileViewModel.motivationMsgController,
//                                   inputFormatters: [],
//                                   maxLines: 5,
//                                   maxLength: null,
//                                   keyboardType: TextInputType.text,
//                                   hintText: AppString.motivationStatus,
//                                   icon: null,
//                                   context: context,
//                                   fontSize: screenWidth * 0.033,
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.address, fontSize: screenWidth * 0.038, fontWeight: FontWeight.w600),
//                                 const SizedBox(height: 8),
//                                 textWidget(title: AppString.addressLine1, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.addressLine1,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.address1Controller,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.person_pin_circle_outlined),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.addressLine2, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.addressLine2,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.address2Controller,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.person_pin_circle_outlined),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.landmark, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.landmark,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.lankMarkController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.camera_outdoor_rounded),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.state, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.state,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.stateController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.account_balance),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.pinCode, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.pinCode,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.pinCodeController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.pin_drop_outlined),
//                                 ),
//                                 const SizedBox(height: 20),
//                                 textWidget(title: AppString.emergencyContactDetails, fontSize: screenWidth * 0.038, fontWeight: FontWeight.w600),
//                                 const SizedBox(height: 8),
//                                 textWidget(title: AppString.contactPersonFirstName, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.contactPersonFirstName,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.contactPersonFirstNameController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.account_circle),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.contactPersonLastName, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.contactPersonLastName,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.contactPersonLastNameController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.account_circle),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.contactPersonPhoneNumber, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.contactPersonPhoneNumber,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.contactPersonPhoneController,
//                                   keyboardType: TextInputType.number,
//                                   inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9]"))],
//                                   prefixWidget: const Icon(Icons.phone),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.contactPersonEmail, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.contactPersonEmail,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.contactPersonEmailController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.email_outlined),
//                                   validator: (value) {
//                                     if (value != null && value.isNotEmpty) {
//                                       if (!Utils().isEmailValid(value)) {
//                                         return 'Please enter a valid email address';
//                                       }
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 15),
//                                 textWidget(title: AppString.relationContactPerson, fontSize: screenWidth * 0.033, fontWeight: FontWeight.normal),
//                                 const SizedBox(height: 8),
//                                 textFormFieldBorderWidget(
//                                   context: context,
//                                   hintText: AppString.relationContactPerson,
//                                   fontSize: screenWidth * 0.033,
//                                   textEditingController: communityProfileViewModel.contactPersonRelationController,
//                                   keyboardType: TextInputType.text,
//                                   prefixWidget: const Icon(Icons.recent_actors_outlined),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//               ),
//               communityProfileViewModel.isDetailsSubmit
//                   ? loadingWidgetMaker(height: 50)
//                   : Container(
//                       width: screenWidth,
//                       height: 45,
//                       margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                       child: customElevatedButton(
//                           label: AppString.saveDetails,
//                           context: context,
//                           textColor: AppColors.whiteColor,
//                           backgroundColor: AppColors.primaryLightColor,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
//                           fontWeight: FontWeight.w600,
//                           onPressed: () {
//                             communityProfileViewModel.detailsValidation(context, mobileViewFormKey, widget.customerUserId);
//                           }),
//                     ),
//             ],
//           ),
//         );
//       }
//     });
//   }
// }
