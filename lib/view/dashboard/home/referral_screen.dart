import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/drop_down_with_title.dart';
import 'package:strong_kiddo/view/widgets/or_widget.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';

class ReferralScreen extends StatefulWidget {
  final String trainerId, customerUserId;

  const ReferralScreen({super.key, required this.trainerId, required this.customerUserId});

  @override
  State<ReferralScreen> createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.getReferralNeeds(customerUserId: widget.customerUserId,context:context);
  }


  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
          title: textWidget(
            title: AppString.referral,
            fontSize: screenWidth(context) * 0.04,
            color: AppColors.instance.textColor,
            fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if((homeScreenViewModel.homeScreenModel?.referMsg ?? '').isNotEmpty)...[
                Image.asset(
                  AppString.referralImg,
                ),
                const SizedBox(height: 16),
              ],
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if((homeScreenViewModel.homeScreenModel?.referMsg ?? '').isNotEmpty)...[
                      SquareFilledButton(
                        onTap: () {
                          Utils().shareToSocial(message: homeScreenViewModel.homeScreenModel?.referMsg ?? "");
                        },
                        title: AppString.inviteContacts,
                        borderRadius: 24,
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      SizedBox(height: 16),
                      OrWidget(),
                      SizedBox(height: 16),
                    ],
                    Text(
                      AppString.shareReferralDetails,
                      style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 16),
                    TextfieldWithUnit(
                      controller: homeScreenViewModel.referralNameController,
                      title: "",
                      hintText: AppString.fullName,
                      isUnitVisble: false,
                      isMandatory: true,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                      showTitle: false,
                    ),
                    SizedBox(height: 16),
                    TextfieldWithUnit(
                      controller: homeScreenViewModel.referralMobileNumberController,
                      title: "",
                      hintText: AppString.mobileNumber,
                      isUnitVisble: false,
                      isMandatory: true,
                      onlyNumbersAllowed: true,
                      keyboardType: TextInputType.number,
                      showTitle: false,
                    ),
                    SizedBox(height: 16),
                    TitleDropDown(
                      list: homeScreenViewModel.needsList,
                      title: '',
                      hintText: AppString.selectReferralNeeds,
                      showTitle: false,
                      padding: EdgeInsets.symmetric(vertical: 8),
                      dropDownValue: homeScreenViewModel.needs,
                      onChanged: (p0) {
                        homeScreenViewModel.onNeedsChanged(p0);
                      },
                    ),
                    SizedBox(height: 16),
                    TextfieldWithUnit(
                      controller: homeScreenViewModel.relationWithReferralController,
                      title: "",
                      hintText: AppString.enterRelationWithReferral,
                      isUnitVisble: false,
                      isMandatory: true,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                      showTitle: false,
                    ),
                    SizedBox(height: 16),
                    TextfieldWithUnit(
                      controller: homeScreenViewModel.referralAddressController,
                      title: "",
                      hintText: "${AppString.address} (${AppString.optional})",
                      isUnitVisble: false,
                      isMandatory: true,
                      onlyNumbersAllowed: false,
                      keyboardType: TextInputType.text,
                      showTitle: false,
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          margin: EdgeInsets.fromLTRB(24, 0, 24, 20),
          height: 48,
          child: SquareFilledButton(
            onTap: () {
              homeScreenViewModel.submitReferralForm(customerUserId: widget.customerUserId, context: context);
            },
            title: AppString.referNow,
          ),
        ),
      ),
    );
  }
}
