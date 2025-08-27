import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/dashboard/pt/pt_plan_details_screen.dart';
import 'package:strong_kiddo/view/dashboard/pt/pt_session_list_screen.dart';

import '../../../model/dashboard/my_profile/membership_plans_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/tag_widget.dart';

class PtDetailsScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  final MembershipPlan membershipPlan;
  final MembershipPlan? prevMembershipPlan;
  const PtDetailsScreen({super.key, required this.customerUserId, required this.trainerId, required this.membershipPlan, this.prevMembershipPlan});

  @override
  State<PtDetailsScreen> createState() => _PtDetailsScreenState();
}

class _PtDetailsScreenState extends State<PtDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    homeScreenViewModel.initIds(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    await homeScreenViewModel.requestPtSessionList(context: context, subscriptionId: widget.prevMembershipPlan?.subscriptionId ?? widget.membershipPlan.subscriptionId);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          leading: roundCircleProfileWidget(imageUrl: widget.prevMembershipPlan?.trainerProfilePic ?? widget.membershipPlan.trainerProfilePic, width: 64, height: 64),
          title: Text(
            widget.prevMembershipPlan?.trainerName ?? widget.membershipPlan.trainerName,
            style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
          ),
          subtitle: Row(
            children: [
              Text(
                AppString.pTSubscriptionValidTill,
                style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w500),
              ),
              SizedBox(width: 4),
              Flexible(
                child: Text(
                  widget.membershipPlan.endDate,
                  style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w500, color: AppColors.primaryLightColor),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 24),
        GestureDetector(
          onTap: () {
            navigateToScreen(context, PtPlanDetailsScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, membershipPlan: widget.prevMembershipPlan ?? widget.membershipPlan));
          },
          child: Row(
            children: [
              Flexible(
                child: TagWidget(
                  title: widget.membershipPlan.membershipPlanName,
                  backgroundColor: AppColors.instance.trackColor,
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
              ),
              SizedBox(width: 10),
              Icon(
                CupertinoIcons.info,
                color: AppColors.primaryLightColor,
              )
            ],
          ),
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: AppColors.instance.trackColor,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppString.totalSessions.split(' ').join('\n'),
                      textAlign: TextAlign.center,
                      style: textStyle(fontSize: 12),
                    ),
                    SizedBox(height: 4),
                    Text(
                      widget.membershipPlan.totalPtSessions,
                      style: textStyle(color: AppColors.primaryLightColor, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Container(
                height: 35,
                width: 1,
                color: Colors.grey,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (widget.membershipPlan.recordedSession != "0") {
                      navigateToScreen(
                        context,
                        PtSessionListScreen(
                          trainerId: widget.trainerId,
                          customerUserId: widget.customerUserId,
                          type: "RECORDED",
                          title: "Recorded Session Logs",
                          membershipPlan: widget.prevMembershipPlan ?? widget.membershipPlan,
                        ),
                      );
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppString.recordedSessions.split(' ').join('\n'),
                        textAlign: TextAlign.center,
                        style: textStyle(fontSize: 12),
                      ),
                      SizedBox(height: 4),
                      Text(
                        widget.membershipPlan.recordedSession,
                        style: textStyle(color: AppColors.greenColor, fontWeight: FontWeight.w600),
                      ),
                      if (widget.membershipPlan.recordedSession != "0")...[
                        SizedBox(height: 2),
                        Container(
                          height: 2,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: AppColors.primaryLightColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Container(
                height: 35,
                width: 1,
                color: Colors.grey,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppString.pendingSessions.split(' ').join('\n'),
                      textAlign: TextAlign.center,
                      style: textStyle(fontSize: 12),
                    ),
                    SizedBox(height: 4),
                    Text(
                      widget.membershipPlan.pendingSessions,
                      style: textStyle(color: AppColors.orangeColor, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Container(
                height: 35,
                width: 1,
                color: Colors.grey,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (widget.membershipPlan.clientNoShow != "0") {
                      navigateToScreen(
                        context,
                        PtSessionListScreen(
                          trainerId: widget.trainerId,
                          customerUserId: widget.customerUserId,
                          type: "NO_SHOW",
                          title: "No Show Logs",
                          membershipPlan: widget.prevMembershipPlan ?? widget.membershipPlan,
                        ),
                      );
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppString.noShow.split(' ').join('\n'),
                        textAlign: TextAlign.center,
                        style: textStyle(fontSize: 12),
                      ),
                      SizedBox(height: 4),
                      Text(
                        widget.membershipPlan.clientNoShow,
                        style: textStyle(color: AppColors.redCherry, fontWeight: FontWeight.w600),
                      ),
                      if (widget.membershipPlan.clientNoShow != "0") ...[
                        SizedBox(height: 2),
                        Container(
                          height: 2,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: AppColors.secondaryColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        Text(
          AppString.sessionRequests,
          style: textStyle(fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        if (homeScreenViewModel.ptRequestsData != null && homeScreenViewModel.ptRequestsData!.ptRequests.isNotEmpty) ...[
          ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: 14),
            itemCount: homeScreenViewModel.ptRequestsData!.ptRequests.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final model = homeScreenViewModel.ptRequestsData!.ptRequests[index];
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.instance.shadowColor),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppString.sessionTopic.toUpperCase(),
                      style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      model.topic,
                      style: textStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppString.scheduledAt.toUpperCase(),
                                style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                model.time,
                                style: textStyle(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 6),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppString.trainer.toUpperCase(),
                                style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  roundCircleProfileWidget(imageUrl: widget.membershipPlan.trainerProfilePic, width: 24, height: 24),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      widget.membershipPlan.trainerName,
                                      style: textStyle(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        SizedBox(
                          width: screenWidth(context) * .25,
                          height: 40,
                          child: SquareFilledButton(
                            onTap: () {
                              homeScreenViewModel.acceptRejectPtSession(context: context, sessionId: model.sessionId, accept: true, membershipPlan: widget.membershipPlan);
                            },
                            padding: EdgeInsets.zero,
                            title: AppString.accept,
                          ),
                        ),
                        const SizedBox(width: 16),
                        GestureDetector(
                          onTap: () {
                            showDeletePopUp(
                              context: context,
                              onConfirm: () {
                                navigateToPreviousScreen(context);
                                homeScreenViewModel.acceptRejectPtSession(context: context, sessionId: model.sessionId, accept: false, membershipPlan: widget.membershipPlan);
                              },
                              onCancel: () {
                                navigateToPreviousScreen(context);
                              },
                              title: "Cancel Session Request",
                              subTitle: "Are you sure, you want to cancel session request?",
                            );
                          },
                          child: Text(
                            AppString.cancel,
                            style: textStyle(color: AppColors.redCherry),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 4),
          Text(
            homeScreenViewModel.ptRequestsData?.ptRequests.first.description ?? AppString.noActionWarning,
            style: textStyle(color: AppColors.primaryLightColor, fontSize: 10),
          ),
        ] else ...[
          EmptyWidget(title: AppString.noDataFound)
        ]
      ],
    );
  }
}
