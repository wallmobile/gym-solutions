
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:provider/provider.dart';
// import '../../../model/dashboard/referral_needs_model.dart';
// import '../../../utils/app_colors.dart';
// import '../../../utils/app_string.dart';
// import '../../../utils/common_widgets.dart';
// import '../../../view_model/dashboard/home_screen_view_model.dart';
// import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';
//
// class ReferenceScreen extends StatefulWidget {
//   final String customerUserId;
//   const ReferenceScreen({super.key,required this.customerUserId});
//
//   @override
//   State<ReferenceScreen> createState() => _ReferenceScreenState();
// }
//
// class _ReferenceScreenState extends State<ReferenceScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initCall();
//     });
//   }
//
//   Future initCall() async {
//     final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
//     await homeScreenViewModel.getReferralNeeds(customerUserId: widget.customerUserId,context:context);
//   }
//   final mobileViewRefFormKey =GlobalKey<FormState>();
//
//
//   @override
//   Widget build(BuildContext context) {
//     final homeScreenViewModel = context.watch<HomeScreenViewModel>();
//
//     return LayoutBuilder(
//         builder: (BuildContext ctx, BoxConstraints constraints) {
//       if (constraints.maxWidth >= 600) {
//         return const Scaffold(
//           body: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text("Reference Screen"),
//                 Text("This page is coming soon! For now, please visit this page on a mobile device"),
//               ],
//             ),
//           ),
//         );
//       }else{
//         return Scaffold(
//           appBar: AppBar(
//             automaticallyImplyLeading: false,
//             leading:  GestureDetector(
//                 onTap: (){
//                   Navigator.pop(context);
//                 },
//                 child: const Icon(Icons.arrow_back_ios,)
//             ),
//             title: textWidget(title: AppString.reference, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
//             centerTitle: true,
//           ),
//           body: homeScreenViewModel.loading ? const ChallengeDescriptionWidget():
//           Column(
//             children: [
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
//                     child: Form(
//                       key: mobileViewRefFormKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           textWidget(title: AppString.referralName, fontSize: screenWidth(context) * 0.039,fontWeight: FontWeight.w500),
//                           const SizedBox(height: 6),
//                           textFormFieldBorderWidget(
//                             labelText: AppString.enterReferralName,
//                             textEditingController: homeScreenViewModel.referralNameController,
//                               autoValidateMode: AutovalidateMode.onUserInteraction,
//                             validator: (value){
//                               if(value == null || value.isEmpty){
//                                 return AppString.enterReferralName;
//                               }
//                               return null;
//                             },
//                             context: context,
//                             fontSize: screenWidth(context) * 0.038,
//                             keyboardType: TextInputType.text,
//                             initialValue: null, maxLines: 1,
//                             prefixWidget: const Icon(Icons.account_circle)
//                           ),
//                           const SizedBox(height: 10),
//                           textWidget(title: AppString.referralNeeds, fontSize: screenWidth(context) * 0.039,fontWeight: FontWeight.w500),
//                           const SizedBox(height: 6),
//                           DropdownButtonHideUnderline(
//                             child: DropdownButton2<GiveReferralNeedList>(
//                               isExpanded: true,
//                               items: homeScreenViewModel.referralNeedsModel?.giveReferralNeedList.map((GiveReferralNeedList referralNeed) {
//                                 return DropdownMenuItem<GiveReferralNeedList>(
//                                   value: referralNeed,
//                                   child:  textWidget(title: referralNeed.referralNeedTitle,fontSize: screenWidth(context) * 0.037,fontWeight: FontWeight.normal,overflow: TextOverflow.ellipsis,),
//                                 );
//                               }).toList(),
//                               value: homeScreenViewModel.giveReferralNeedList,
//                               onChanged: (GiveReferralNeedList? value) {
//                                 setState(() {
//                                   homeScreenViewModel.giveReferralNeedList = value;
//                                 });
//                                 homeScreenViewModel.referralId = homeScreenViewModel.giveReferralNeedList?.referralNeedId ?? "";
//                               },
//                               buttonStyleData: ButtonStyleData(
//                                 height: 45,
//                                 padding: const EdgeInsets.only(left: 14, right: 14),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   border: Border.all(
//                                     width: 1.0,
//                                     color: isLightMode(context) ? AppColors.textFormFieldBorderColor : AppColors.secondaryDarkColor
//                                   ),
//                                   color:   isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor
//                                 ),
//                                 // elevation: 2,
//                               ),
//                               iconStyleData: const IconStyleData(
//                                 iconSize: 17,
//                                 icon: FaIcon(FontAwesomeIcons.caretDown),
//                                 iconDisabledColor: Colors.grey,
//                               ),
//                               dropdownStyleData: DropdownStyleData(
//                                 maxHeight: 300,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(6),
//                                   color: AppColors.primaryLightColor
//                                 ),
//                                 // offset: const Offset(-20, 0),
//                                 scrollbarTheme: ScrollbarThemeData(
//                                   radius: const Radius.circular(20),
//                                   thumbVisibility: WidgetStateProperty.all(true),
//                                 ),
//                               ),
//                               menuItemStyleData: const MenuItemStyleData(
//                                 height: 30,
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 15),
//                           textWidget(title: AppString.referralMobileNumber, fontSize: screenWidth(context) * 0.039,fontWeight: FontWeight.w500),
//                           const SizedBox(height: 6),
//                           textFormFieldBorderWidget(
//                               labelText: AppString.enterReferralMobileNumber,
//                               maxLength: 10,
//                               textEditingController: homeScreenViewModel.referralMobileNumberController,
//                               validator: (value){
//                                 if(value == null || value.isEmpty || value.length != 10){
//                                   return AppString.enterReferralMobileNumber;
//                                 }
//                                 return null;
//                               },
//                               context: context,
//                               fontSize: screenWidth(context) * 0.038,
//                               keyboardType: TextInputType.number,
//                               autoValidateMode: AutovalidateMode.onUserInteraction,
//                               initialValue: null, maxLines: 1,
//                               prefixWidget: const Icon(Icons.phone)
//                           ),
//                           const SizedBox(height: 15),
//                           textWidget(title: AppString.relationWithReferral, fontSize: screenWidth(context) * 0.039,fontWeight: FontWeight.w500),
//                           const SizedBox(height: 6),
//                           textFormFieldBorderWidget(
//                               labelText: AppString.enterRelationWithReferral,
//                               textEditingController: homeScreenViewModel.relationWithReferralController,
//                               validator: (value){
//                                 if(value == null || value.isEmpty){
//                                   return AppString.enterRelationWithReferral;
//                                 }
//                                 return null;
//                               },
//                               context: context,
//                               fontSize: screenWidth(context) * 0.038,
//                               autoValidateMode: AutovalidateMode.onUserInteraction,
//                               keyboardType: TextInputType.text,
//                               initialValue: null, maxLines: 1,
//                               prefixWidget: const Icon(Icons.people_alt_outlined)
//                           ),
//                           const SizedBox(height: 15),
//                           textWidget(title: AppString.referralAddress, fontSize: screenWidth(context) * 0.039,fontWeight: FontWeight.w500),
//                           const SizedBox(height: 6),
//                           textFormFieldBorderWidget(
//                               labelText: AppString.enterReferralAddress,
//                               textEditingController: homeScreenViewModel.referralAddressController,
//                               autoValidateMode: AutovalidateMode.onUserInteraction,
//                               context: context,
//                               fontSize: screenWidth(context) * 0.038,
//                               keyboardType: TextInputType.text,
//                               initialValue: null, maxLines: 1,
//                               prefixWidget: const Icon(Icons.location_on_outlined)
//                           ),
//                           const SizedBox(height: 15),
//
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Container(
//                 margin: const EdgeInsets.only(bottom: 10),
//                 height: 50,
//                 width: screenWidth(context) * 0.9,
//                 child:  homeScreenViewModel.isDetailsPass ? loadingWidgetMaker() :  customElevatedButtonIcon(
//                     context: context,
//                     label: AppString.submitDetails,
//                     onPressed: () async{
//                       final valid = mobileViewRefFormKey.currentState!.validate();
//                       if(valid){
//                         homeScreenViewModel.submitReferralForm(customerUserId: widget.customerUserId,context: context);
//                       }
//                     },
//                     backgroundColor: AppColors.primaryLightColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)), fontWeight: FontWeight.normal,
//                     icon: Icons.save,
//                     iconColor: AppColors.whiteColor,
//                     textColor: AppColors.whiteColor
//                 ),
//               ),
//             ],
//           ),
//         );
//       }}
//     );
//   }
// }
