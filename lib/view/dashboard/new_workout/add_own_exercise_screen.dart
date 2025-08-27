import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/customer_workout_exercise.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/or_widget.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import '../../widgets/drop_down_with_title.dart';
import '../../widgets/textfield_with_unit.dart';



class AddOwnExerciseScreen extends StatefulWidget {
  final CustomerWorkoutExercise? customerWorkoutExercise;
  const AddOwnExerciseScreen({super.key, this.customerWorkoutExercise});

  @override
  State<AddOwnExerciseScreen> createState() => _AddOwnExerciseScreenState();
}

class _AddOwnExerciseScreenState extends State<AddOwnExerciseScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    },);
  }

  void initCall() async {
    final workoutTrackerViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    workoutTrackerViewModel.clearAddExerciseField();
    await workoutTrackerViewModel.bodyPartList(context: context,customerWorkoutExercise: widget.customerWorkoutExercise);
  }

  @override
  Widget build(BuildContext context) {
  final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(Icons.arrow_back_ios, size: 24),
            ),
          ),
          centerTitle: true,
          title: Text(
            AppString.addExercise,
            style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 20),
          child: Column(
            children: [
              TextfieldWithUnit(
                controller: workoutTrackerViewModel.exerciseNameController,
                title: AppString.exerciseName,
                isMandatory: true,
                hintText: AppString.enterExerciseName,
                isUnitVisble: false,
                keyboardType: TextInputType.text,
                onlyNumbersAllowed: false,
              ),
              const SizedBox(height: 16),
              if (!workoutTrackerViewModel.isDetailsLoading) ...[
                TitleDropDown(
                  list: workoutTrackerViewModel.selectBodyPartDropDownList,
                  title: AppString.selectBodyPart,
                  isMandatory: true,
                  hintText: AppString.selectBodyPart,
                  dropDownValue: workoutTrackerViewModel.selectBodyPartDropDown,
                  onChanged: (newValue) {
                    workoutTrackerViewModel.selectBodyPartDropDownChanged(newValue);
                  },
                ),
                const SizedBox(height: 16),
                TitleDropDown(
                  list: workoutTrackerViewModel.selectCategoryDropDownList,
                  title: AppString.selectCategory,
                  hintText: AppString.selectCategory,
                  isMandatory: true,
                  dropDownValue: workoutTrackerViewModel.selectCategoryDropDown,
                  onChanged: (newValue) {
                    workoutTrackerViewModel.selectCategoryDropDownChanged(newValue);
                  },
                ),
                const SizedBox(height: 16),
              ],
              if (workoutTrackerViewModel.isDetailsLoading) ...[
                 ShimmerContainer(height: screenHeight(context) *.13,width: double.maxFinite),
                const SizedBox(height: 16),
                ShimmerContainer(height: screenHeight(context) *.13,width: double.maxFinite),
                const SizedBox(height: 16),
              ],
              TextfieldWithUnit(
                controller: workoutTrackerViewModel.descriptionController,
                title: AppString.description,
                onlyNumbersAllowed: false,
                maxLines: 3,
                keyboardType: TextInputType.text,
                hintText: AppString.optional,
                isUnitVisble: false,
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: workoutTrackerViewModel.videoLinkController,
                title: AppString.addVideoLink,
                hintText: AppString.addVideoLink,
                isUnitVisble: false,
                keyboardType: TextInputType.text,
                onlyNumbersAllowed: false,
              ),
              const SizedBox(height: 16),
              const OrWidget(),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    " ${AppString.addImageVideo}",
                    style: textStyle(
                      fontSize: screenWidth(context) * .03,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if(workoutTrackerViewModel.selectedFileName == null)...[
                    SizedBox(
                      width: double.maxFinite,
                      child: GestureDetector(
                        onTap: () {
                          workoutTrackerViewModel.selectFile(context);
                        },
                        child: DottedBorder(
                          dashPattern: const [9,5],
                          borderType: BorderType.RRect,
                          padding: const EdgeInsets.all(10),
                          radius: const Radius.circular(8),
                          color: AppColors.secondaryColor,
                          child: RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  child: SvgPicture.asset(AppString.uploadSvg, height: 24),
                                ),
                                const WidgetSpan(
                                  child: SizedBox(width: 12),
                                ),
                                TextSpan(
                                    text: "${AppString.clickHere} ",
                                    style: textStyle(color: AppColors.secondaryColor,fontSize: screenWidth(context)*.03,fontWeight: FontWeight.w500)
                                ),
                                TextSpan(
                                    text: AppString.uploadImageVideo,
                                    style: textStyle(color: AppColors.instance.textColor,fontSize: screenWidth(context)*.03,fontWeight: FontWeight.w500)
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          " ${AppString.note}",
                          style: textStyle(
                              fontSize: screenWidth(context) * .022,
                              fontWeight: FontWeight.w600,
                              color: AppColors.redCherry.withValues(alpha:.5)
                          ),
                        ),
                        Expanded(
                          child: Text(
                            " ${AppString.supportedFormatsNote}",
                            style: textStyle(
                                fontSize: screenWidth(context) * .022,
                                fontWeight: FontWeight.w600,
                                color: AppColors.redCherry.withValues(alpha:.5)
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if(workoutTrackerViewModel.selectedFileName != null && workoutTrackerViewModel.selectedFileName!.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        leading: SvgPicture.asset(AppString.photographSvg, height: 24),
                        titleAlignment: ListTileTitleAlignment.center,
                        title:  Text(
                          workoutTrackerViewModel.selectedFileName ?? "",
                          style: textStyle(fontSize: screenWidth(context)*.03),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${workoutTrackerViewModel.selectedFileSize}",
                              style: textStyle(fontSize: screenWidth(context)*.03,color: AppColors.secondaryColor),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: (){
                                workoutTrackerViewModel.clearFile();
                              },
                              child: Icon(Icons.clear,color: AppColors.redCherry,size: 24),
                            )
                          ],
                        ),
                      ),
                    )
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          height: 48,
          margin: const EdgeInsets.fromLTRB(40,0,40,22),
          child: SquareFilledButton(
            title: AppString.save,
            onTap: (){
              workoutTrackerViewModel.createCustomExerciseNew(
                context: context,
                exerciseId: widget.customerWorkoutExercise?.customerWorkoutExerciseId ?? '',
              );
            },
          ),
        ),
      ),
    );
  }
}
