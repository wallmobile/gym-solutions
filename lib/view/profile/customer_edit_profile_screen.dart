import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/profile/widgets/circular_avatar.dart';
import 'package:strong_kiddo/view/widgets/copy_button.dart';
import 'package:strong_kiddo/view/widgets/drop_down_with_title.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/community/community_profile_view_model.dart';
import '../dashboard/new_workout/widgets/square_filled_button.dart';
import '../widgets/shimmer_widgets/profile_shimmer_widget.dart';

class CustomerEditProfileScreen extends StatefulWidget {
  final String trainerId, customerUserId, customerUserType;
  const CustomerEditProfileScreen({
    super.key,
    required this.trainerId,
    required this.customerUserId,
    required this.customerUserType,
  });

  @override
  State<CustomerEditProfileScreen> createState() => _CustomerEditProfileScreenState();
}

class _CustomerEditProfileScreenState extends State<CustomerEditProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
    communityProfileViewModel.initData(customerUserId: widget.customerUserId, customerUserType: widget.customerUserType, trainerId: widget.trainerId);
    communityProfileViewModel.customerProfileApiCall(context: context, customerUserId: widget.customerUserId, trainerId: widget.trainerId).then(
      (value) {
        communityProfileViewModel.initFields();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Text(
            AppString.editProfile,
            style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          ),
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: communityProfileViewModel.loading
              ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EditCircularAvatar(),
                    const SizedBox(height: 24),
                    Text(
                      AppString.basicInformation,
                      style: textStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 10),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.fullNameController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Icon(Icons.person_2_outlined, color: AppColors.instance.antiScaffoldColor, size: 22),
                      hintText: AppString.enterFullName,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.birthDateController,
                      title: '',
                      showTitle: false,
                      onTap: () {
                        communityProfileViewModel.selectDOB(context);
                      },
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Icon(Icons.date_range_outlined, color: AppColors.instance.antiScaffoldColor, size: 22),
                      hintText: AppString.birthDate,
                      onlyNumbersAllowed: false,
                      readOnly: true,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextfieldWithUnit(
                            controller: communityProfileViewModel.weightController,
                            title: '',
                            showTitle: false,
                            isUnitVisble: true,
                            unit: AppString.kg,
                            padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                            contentPadding: const EdgeInsets.only(top: 14),
                            prefix: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: SvgPicture.asset(
                                AppString.myWeightSvg,
                                colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                              ),
                            ),
                            hintText: AppString.weight,
                            onlyNumbersAllowed: false,
                            keyboardType: TextInputType.text,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextfieldWithUnit(
                            controller: communityProfileViewModel.heightController,
                            title: '',
                            showTitle: false,
                            isUnitVisble: true,
                            unit: AppString.cm,
                            padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                            contentPadding: const EdgeInsets.only(top: 14),
                            prefix: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: SvgPicture.asset(
                                AppString.myHeightSvg,
                                colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                              ),
                            ),
                            hintText: AppString.height,
                            onlyNumbersAllowed: false,
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TitleDropDown(
                      list: communityProfileViewModel.genderList,
                      title: '',
                      dropDownValue: communityProfileViewModel.selectGenderDropDown,
                      showTitle: false,
                      hintText: AppString.gender,
                      onChanged: (p0) {
                        communityProfileViewModel.selectGenderDropDownChanged(p0);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.emailController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Icon(Icons.email_outlined, color: AppColors.instance.textColor, size: 22),
                      hintText: AppString.enterEmail,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    /* Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CountryCodePicker(
                          onChanged: (code) {
                            setState(() {
                              communityProfileViewModel.countryController.text = code.code ?? "+91";
                            });
                          },
                          padding: EdgeInsets.zero,
                          showFlagDialog: true,
                          textStyle: textStyle(),
                          initialSelection: 'IN',
                          favorite: const ['+91', 'IN'],
                          showCountryOnly: false,
                          showFlag: false,
                          showOnlyCountryWhenClosed: false,
                          alignLeft: false,
                        ),
                        Icon(Icons.keyboard_arrow_down_rounded,color: AppColors.instance.antiScaffoldColor,size: 16),
                        const SizedBox(width: 4)
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: communityProfileViewModel.mobileNumber,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 6),
                      hintText: AppString.enterMobileNumber,
                    ),
                  ),
                ],
              ),*/
                    const SizedBox(height: 16),
                    TextFormField(
                      onChanged: (v) {},
                      cursorColor: AppColors.instance.antiScaffoldColor,
                      autofocus: false,
                      readOnly: true,
                      style: textStyle(),
                      autocorrect: true,
                      initialValue: '${communityProfileViewModel.communityProfileModel?.customerMemberId}',
                      decoration: InputDecoration(
                        hintText: AppString.referenceCode,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        label: Text(
                          AppString.referenceCode,
                          style: textStyle(color: AppColors.primaryLightColor),
                        ),
                        suffix: CopyButton(text: '${communityProfileViewModel.communityProfileModel?.customerMemberId}', height: 24),
                        contentPadding: const EdgeInsets.all(10),
                        hintStyle: textStyle(color: Colors.grey, fontWeight: FontWeight.w400),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppString.address,
                      style: textStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 10),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.address1Controller,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(11.0),
                        child: SvgPicture.asset(
                          AppString.pinSvg,
                          colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                        ),
                      ),
                      hintText: AppString.address,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.lankMarkController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(11.0),
                        child: SvgPicture.asset(
                          AppString.landmarkSvg,
                          colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                        ),
                      ),
                      hintText: AppString.landmark,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.stateController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(11.0),
                        child: SvgPicture.asset(
                          AppString.stateSvg,
                          colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                        ),
                      ),
                      hintText: AppString.state,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.pinCodeController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(
                          AppString.pinCircularSvg,
                          colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                        ),
                      ),
                      hintText: AppString.pinCode,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppString.emergencyContactDetails,
                      style: textStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 10),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.contactPersonFirstNameController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Icon(Icons.person_2_outlined, color: AppColors.instance.antiScaffoldColor, size: 22),
                      hintText: AppString.enterFullName,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CountryCodePicker(
                                onChanged: (code) {},
                                padding: EdgeInsets.zero,
                                showFlagDialog: true,
                                textStyle: textStyle(),
                                dialogBackgroundColor: AppColors.instance.scaffoldBack,
                                initialSelection: AppHelper.countryName,
                                favorite: AppHelper.countryCodeFavorite,
                                showCountryOnly: false,
                                showFlag: false,
                                showOnlyCountryWhenClosed: false,
                                alignLeft: false,
                              ),
                              Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.instance.antiScaffoldColor, size: 16),
                              const SizedBox(width: 4)
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: TextfieldWithUnit(
                            controller: communityProfileViewModel.contactPersonPhoneController,
                            title: '',
                            showTitle: false,
                            isUnitVisble: false,
                            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 6),
                            hintText: AppString.enterMobileNumber,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.contactPersonEmailController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Icon(Icons.email_outlined, color: AppColors.instance.textColor, size: 22),
                      hintText: AppString.enterEmail,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 12),
                    TextfieldWithUnit(
                      controller: communityProfileViewModel.contactPersonRelationController,
                      title: '',
                      showTitle: false,
                      isUnitVisble: false,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(
                          AppString.relationSvg,
                          colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                        ),
                      ),
                      hintText: AppString.relationContactPerson,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
        ),
        bottomNavigationBar: communityProfileViewModel.loading
            ? SizedBox.shrink()
            : Container(
                height: 44,
                width: screenWidth(context) * .7,
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: SquareFilledButton(
                  onTap: () {
                    communityProfileViewModel.submitProfileForm(context, widget.customerUserId);
                  },
                  borderRadius: 24,
                  title: AppString.save,
                  padding: EdgeInsets.zero,
                ),
              ),
      ),
    );
  }
}
