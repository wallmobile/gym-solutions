import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';

class FeedbackComplaintsScreen extends StatefulWidget {
  final String trainerId, customerUserId;

  const FeedbackComplaintsScreen({super.key, required this.trainerId, required this.customerUserId});

  @override
  State<FeedbackComplaintsScreen> createState() => _FeedbackComplaintsScreenState();
}

class _FeedbackComplaintsScreenState extends State<FeedbackComplaintsScreen> {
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
            title: AppString.feedbackOrComplaints,
            fontSize: screenWidth(context) * 0.04,
            color: AppColors.instance.textColor,
            fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Text(
                AppString.howAreWeDoing,
                style: textStyle(fontSize: screenWidth(context) * .055, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Text(
                AppString.feedBackScreenMsg,
                style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: screenWidth(context) * .1),
              TextfieldWithUnit(
                controller: homeScreenViewModel.feedBackController,
                title: AppString.feedbackOrComplaint,
                hintText: AppString.message,
                maxLines: 5,
                isUnitVisble: false,
                isMandatory: true,
                onlyNumbersAllowed: false,
                keyboardType: TextInputType.text,
                showTitle: true,
              ),
              SizedBox(height: screenWidth(context) * .1),
              SquareFilledButton(
                onTap: () {
                  homeScreenViewModel.validateFeedBack(context: context,customerUserId: widget.customerUserId);
                },
                title: AppString.submit,
              )
            ],
          ),
        ),
      ),
    );
  }
}
