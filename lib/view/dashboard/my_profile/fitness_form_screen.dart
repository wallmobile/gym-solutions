import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/profile/widgets/circular_avatar.dart';
import 'package:strong_kiddo/view/widgets/custom_form_tile.dart';
import 'package:strong_kiddo/view/widgets/drop_down_with_title.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/my_profile/fitness_form_view_model.dart';
import '../../widgets/shimmer_widgets/profile_shimmer_widget.dart';
import '../measurement/add_customer_measurement_screen.dart';
import '../new_workout/widgets/push_up_tile.dart';

class FitnessFormScreen extends StatefulWidget {
  final String trainerId, customerUserId, taskId, challengeId;

  const FitnessFormScreen({super.key, required this.trainerId, required this.customerUserId, required this.taskId, required this.challengeId});

  @override
  State<FitnessFormScreen> createState() => _FitnessFormScreenState();
}

class _FitnessFormScreenState extends State<FitnessFormScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final fitnessFormViewModel = Provider.of<FitnessFormViewModel>(context, listen: false);
    await fitnessFormViewModel.getFitnessForm(customerUserId: widget.customerUserId, context: context);
  }

  @override
  Widget build(BuildContext context) {
    final fitnessFormViewModel = Provider.of<FitnessFormViewModel>(context);
    // final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
    if (fitnessFormViewModel.isCustomFormAvailable) {
      return LayoutWidget(
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            centerTitle: true,
            title: Text(
              AppString.viewFitnessForm,
              style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
            ),
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new_outlined),
            ),
          ),
          body: fitnessFormViewModel.loading
              ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EditCircularAvatar(),
                      const SizedBox(height: 20),
                      ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(height: 16),
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: fitnessFormViewModel.questionList.length,
                        itemBuilder: (context, index) {
                          final model = fitnessFormViewModel.questionList[index];
                          return CustomFormTile(question: model);
                        },
                      ),
                    ],
                  ),
                ),
          bottomNavigationBar: fitnessFormViewModel.loading
              ? const SizedBox.shrink()
              : Container(
                  height: 50,
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: SquareFilledButton(
                    onTap: () {
                      fitnessFormViewModel.submitCustomFitnessForm(context: context, customerUserId: widget.customerUserId, trainedId: widget.trainerId);
                    },
                    borderRadius: 24,
                    padding: EdgeInsets.zero,
                    title: AppString.submitDetails,
                  ),
                ),
        ),
      );
    } else {
      return LayoutWidget(
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            centerTitle: true,
            title: Text(
              AppString.viewFitnessForm,
              style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
            ),
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new_outlined),
            ),
          ),
          body: fitnessFormViewModel.loading
              ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
              : SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EditCircularAvatar(),
                      const SizedBox(height: 20),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.fullNameController,
                        title: AppString.fullName,
                        padding: EdgeInsets.zero,
                        contentPadding: const EdgeInsets.only(top: 14),
                        prefix: const Icon(Icons.account_circle, color: Colors.grey, size: 22),
                        hintText: AppString.enterFullName,
                        isUnitVisble: false,
                        onlyNumbersAllowed: false,
                        isMandatory: true,
                        keyboardType: TextInputType.text,
                        inputFormatters: [FilteringTextInputFormatter.deny(RegExp("[0-9]"))],
                      ),
                      const SizedBox(height: 14),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.emailController,
                        title: AppString.emailId,
                        prefix: const Icon(Icons.email_outlined, color: Colors.grey, size: 22),
                        padding: EdgeInsets.zero,
                        contentPadding: const EdgeInsets.only(top: 14),
                        hintText: AppString.enterYourEmailId,
                        isUnitVisble: false,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: TextfieldWithUnit(
                              controller: fitnessFormViewModel.weightController,
                              title: AppString.weight,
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
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9.]"))],
                              hintText: AppString.weight,
                              onlyNumbersAllowed: true,
                              isUnitVisble: true,
                              isMandatory: true,
                              keyboardType: numberKeyboard,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextfieldWithUnit(
                              controller: fitnessFormViewModel.heightController,
                              title: AppString.height,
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
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9.]"))],
                              onlyNumbersAllowed: true,
                              isUnitVisble: true,
                              isMandatory: true,
                              keyboardType: numberKeyboard,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: TextfieldWithUnit(
                              controller: fitnessFormViewModel.dateOfBirthController,
                              title: AppString.birthDate,
                              onTap: () {
                                fitnessFormViewModel.selectDOB(context);
                              },
                              isUnitVisble: false,
                              isMandatory: true,
                              padding: EdgeInsets.zero,
                              contentPadding: const EdgeInsets.only(top: 14),
                              prefix: Icon(Icons.date_range_outlined, color: AppColors.instance.antiScaffoldColor, size: 22),
                              hintText: AppString.birthDate,
                              onlyNumbersAllowed: false,
                              readOnly: true,
                              keyboardType: TextInputType.text,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextfieldWithUnit(
                              controller: fitnessFormViewModel.waistController,
                              title: AppString.waist,
                              isUnitVisble: true,
                              isMandatory: true,
                              unit: AppString.cm,
                              prefix: const Icon(Icons.accessibility_new_sharp, color: Colors.grey, size: 22),
                              padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                              contentPadding: const EdgeInsets.only(top: 14),
                              hintText: AppString.waistInCm,
                              onlyNumbersAllowed: true,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp("[0-9.]"))],
                              keyboardType: numberKeyboard,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(AppString.addFullBodyMeasure, style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600)),
                          onTap: () {
                            navigateToScreen(context, AddCustomerMeasurementScreen(customerUserID: widget.customerUserId, trainerID: widget.trainerId, challengeId: "", taskId: ""));
                          },
                          trailing: Icon(
                            Icons.arrow_forward_ios_outlined,
                            size: screenWidth(context) * .04,
                            color: AppColors.instance.antiScaffoldColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      TitleDropDown(
                        list: fitnessFormViewModel.fitnessGoalDropDownList,
                        title: AppString.fitnessGoal,
                        hintText: AppString.selectFitnessGoal,
                        onChanged: (p0) => fitnessFormViewModel.selectFitnessGoalDropDown(p0),
                        dropDownValue: fitnessFormViewModel.fitnessGoalDropDown,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      const SizedBox(height: 14),
                      TitleDropDown(
                        list: fitnessFormViewModel.fitnessLevelDropDownList,
                        title: AppString.fitnessLevel,
                        hintText: AppString.selecteFitnessLevel,
                        onChanged: (p0) => fitnessFormViewModel.selectFitnessLevelDropDown(p0),
                        dropDownValue: fitnessFormViewModel.fitnessLevelDropDown,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      const SizedBox(height: 24),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.dietDetailsController,
                        title: AppString.dietFollowingQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.exerciseRoutineController,
                        title: AppString.currentExerciseQuesting,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.takingAnyDrugPrescriptionsController,
                        title: AppString.drugsQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 24),
                      textWidget(title: AppString.partQ, fontSize: screenWidth(context) * 0.045, fontWeight: FontWeight.w600),
                      const SizedBox(height: 10),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.pARQHeartConditionController,
                        title: AppString.heartConditionQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      checkBoxQuestion(
                        question: AppString.anyPainQuestion,
                        value: fitnessFormViewModel.checkedValuePhysicalActivityPain,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValuePhysicalActivityPain = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 14),
                      checkBoxQuestion(
                        question: AppString.chestQuestion,
                        value: fitnessFormViewModel.checkedValueNonPhysicalActivityPain,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValueNonPhysicalActivityPain = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 14),
                      checkBoxQuestion(
                        question: AppString.balanceQuestion,
                        value: fitnessFormViewModel.checkedValueAnyDizziness,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValueAnyDizziness = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 14),
                      checkBoxQuestion(
                        question: AppString.boneQuestion,
                        value: fitnessFormViewModel.checkedValueAnyJointProblem,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValueAnyJointProblem = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 14),
                      checkBoxQuestion(
                        question: AppString.bloodQuestion,
                        value: fitnessFormViewModel.checkedValueDoctorPrescriptionForBP,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValueDoctorPrescriptionForBP = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 14),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.pARQOtherReasonPhysicalActivityController,
                        title: AppString.anyOtherQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      const SizedBox(height: 20),
                      textWidget(title: AppString.additionalInformation, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
                      const SizedBox(height: 10),
                      checkBoxQuestion(
                        question: AppString.smoking,
                        value: fitnessFormViewModel.checkedValueSmoking,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValueSmoking = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 6),
                      checkBoxQuestion(
                        question: AppString.alcohol,
                        value: fitnessFormViewModel.checkedValueAlcohol,
                        onTap: (p0) {
                          if(p0 == null)return;
                          fitnessFormViewModel.checkedValueAlcohol = p0;
                        },
                        screenWidth: screenWidth(context),
                        context: context,
                      ),
                      const SizedBox(height: 24),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.pARQAnyMedicineController,
                        title: AppString.anyMedicineQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.pARQAnySurgeryController,
                        title: AppString.anySurgeryQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 14),
                      TextfieldWithUnit(
                        controller: fitnessFormViewModel.pARQAnyPreExistingInjuryController,
                        title: AppString.injuryQuestion,
                        isUnitVisble: false,
                        hintText: AppString.enterDescription,
                        onlyNumbersAllowed: false,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
          bottomNavigationBar: fitnessFormViewModel.loading
              ? const SizedBox.shrink()
              : Container(
                  height: 50,
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: SquareFilledButton(
                    onTap: () {
                      fitnessFormViewModel.submitFitnessFormDetails(taskId: widget.taskId, challengeId: widget.challengeId, context: context, customerUserId: widget.customerUserId);
                    },
                    borderRadius: 24,
                    padding: EdgeInsets.zero,
                    title: AppString.submitDetails,
                  ),
                ),
        ),
      );
    }
  }
}