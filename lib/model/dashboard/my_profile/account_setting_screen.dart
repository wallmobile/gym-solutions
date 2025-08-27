import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../../view/widgets/shimmer_widgets/profile_shimmer_widget.dart';
import '../../../view_model/community/community_profile_view_model.dart';

class AccountSettingScreen extends StatefulWidget {
  final String trainerId, customerUserId;
  const AccountSettingScreen({super.key, required this.trainerId, required this.customerUserId});

  @override
  State<AccountSettingScreen> createState() => _AccountSettingScreenState();
}

class _AccountSettingScreenState extends State<AccountSettingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
    communityProfileViewModel.initData(customerUserId: widget.customerUserId, customerUserType: "Customer", trainerId: widget.trainerId);
    communityProfileViewModel.customerProfileApiCall(context: context, customerUserId: widget.customerUserId, trainerId: widget.trainerId);
  }

  @override
  Widget build(BuildContext context) {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
          centerTitle: true,
          title: Text(
            AppString.accountSettings,
            style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: communityProfileViewModel.loading
              ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
              : Column(
                  children: [
                    Center(
                      child: ClipOval(
                        child: roundCircleProfileWidget(
                          imageUrl: communityProfileViewModel.communityProfileModel?.customerUserProfilePic ?? "",
                          width: 90,
                          height: 90,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      communityProfileViewModel.customerProfileModel?.fullName ?? "",
                      style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 24),
                    /*    ListTile(
                      leading: SvgPicture.asset(AppString.dateNewSvg, height: 24),
                      contentPadding: EdgeInsets.zero,
                      horizontalTitleGap: 1,
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppString.dateJoined,
                            style: textStyle(fontSize: screenWidth(context) * .028, color: Colors.grey, fontWeight: FontWeight.w400),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "",
                            style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),*/
                    Visibility(
                      visible: (communityProfileViewModel.customerProfileModel?.customerMobile ?? "").isNotEmpty,
                      child: ListTile(
                        leading: SvgPicture.asset(AppString.callNewSvg, height: 24),
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 1,
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppString.registeredPhoneNumber,
                              style: textStyle(fontSize: screenWidth(context) * .028, color: Colors.grey, fontWeight: FontWeight.w400),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              communityProfileViewModel.customerProfileModel?.fullMobile ?? "",
                              style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Visibility(
                      visible: (communityProfileViewModel.customerProfileModel?.customerEmail ?? "").isNotEmpty,
                      child: ListTile(
                        leading: SvgPicture.asset(AppString.emailNewSvg, height: 20),
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 1,
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppString.registeredEmailId,
                              style: textStyle(fontSize: screenWidth(context) * .028, color: Colors.grey, fontWeight: FontWeight.w400),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              communityProfileViewModel.customerProfileModel?.customerEmail ?? "",
                              style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.instance.shadowColor),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppString.deleteAccount,
                            style: textStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            AppString.deleteAccountMsg,
                            style: textStyle(fontWeight: FontWeight.w400, fontSize: 12),
                          ),
                          const SizedBox(height: 14),
                          GestureDetector(
                            onTap: () {
                              showDeletePopUp(
                                context: context,
                                onConfirm: () {
                                  Navigator.pop(context);
                                  communityProfileViewModel.customerDelete(customerUserId: widget.customerUserId, context: context);
                                },
                                onCancel: () {
                                  Navigator.pop(context);
                                },
                                title: AppString.deleteAccount,
                                subTitle: AppString.deleteAccountSureMsg,
                                confirmText: AppString.proceed,
                                cancelText: AppString.cancel,
                              );
                            },
                            child: Text(
                              AppString.deleteYourAccount,
                              style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.redCherry),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
