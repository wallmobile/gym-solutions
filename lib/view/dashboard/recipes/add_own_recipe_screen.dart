import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/widgets/mandatory_text_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/recipes/recipes_view_model.dart';
import '../../widgets/drop_down_with_title.dart';
import '../../widgets/or_widget.dart';
import '../../widgets/textfield_with_unit.dart';
import '../new_workout/widgets/push_up_tile.dart';
import '../new_workout/widgets/square_filled_button.dart';

class AddOwnRecipeScreen extends StatefulWidget {
  const AddOwnRecipeScreen({super.key});

  @override
  State<AddOwnRecipeScreen> createState() => _AddOwnRecipeScreenState();
}

class _AddOwnRecipeScreenState extends State<AddOwnRecipeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<RecipesViewModel>(context, listen: false);
    Future.wait([
      classesViewModel.fetchMealUnits(context: context),
      classesViewModel.fetchDietCategory(context: context),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final recipesViewModel = context.watch<RecipesViewModel>();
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
          title: textWidget(title: AppString.addRecipe, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextfieldWithUnit(
                controller: recipesViewModel.recipeNameController,
                title: AppString.recipeName,
                isMandatory: true,
                hintText: AppString.recipeName,
                isUnitVisble: false,
                padding: EdgeInsets.zero,
                contentPadding: const EdgeInsets.only(top: 14),
                prefix: Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: SvgPicture.asset(AppString.twoSpoonSvg),
                ),
                onlyNumbersAllowed: false,
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 16),
              MandatoryTextWidget(title: AppString.foodType, isMandatory: true),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: recipesViewModel.dietFoodTypeList.map((data) {
                  return GestureDetector(
                    onTap: () => recipesViewModel.setSelectedFoodType(data),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: data.isSelected ? 2 : 1,
                          color: data.isSelected ? AppColors.secondaryColor : Colors.grey,
                        ),
                        borderRadius: const BorderRadius.all(Radius.circular(22)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 4),
                      child: Text(
                        data.name,
                        style: textStyle(fontSize: screenWidth(context) * .027),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              MandatoryTextWidget(title: AppString.foodSubType, isMandatory: true),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: recipesViewModel.dietFoodSubTypeList.map((data) {
                  return GestureDetector(
                    onTap: () => recipesViewModel.setSelectedSubFoodType(data),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: data.isSelected ? 2 : 1,
                          color: data.isSelected ? AppColors.secondaryColor : Colors.grey,
                        ),
                        borderRadius: const BorderRadius.all(Radius.circular(22)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 4),
                      child: Text(
                        data.name,
                        style: textStyle(fontSize: screenWidth(context) * .027),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TitleDropDown(
                list: recipesViewModel.selectCategoryDropDownList,
                title: AppString.category,
                isMandatory: true,
                prefix: SvgPicture.asset(AppString.twoSpoonSvg),
                hintText: AppString.selectCategory,
                dropDownValue: recipesViewModel.selectCategoryDropDown,
                onChanged: (newValue) {
                  recipesViewModel.selectCategoryDropDownChanged(newValue);
                },
              ),
              const SizedBox(height: 16),
              Text(
                AppString.prepTime,
                style: textStyle(fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.hrController,
                      title: '',
                      showTitle: false,
                      hintText: "00",
                      unit: AppString.hrs,
                      isUnitVisble: true,
                      onlyNumbersAllowed: true,
                      keyboardType: numberKeyboard,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.minController,
                      title: '',
                      showTitle: false,
                      hintText: "00",
                      unit: AppString.min,
                      isUnitVisble: true,
                      onlyNumbersAllowed: true,
                      keyboardType: numberKeyboard,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              MandatoryTextWidget(title: AppString.foodQuantity, isMandatory: true),
              const SizedBox(height: 10),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.quantityController,
                      title: '',
                      showTitle: false,
                      hintText: AppString.enterQuantity,
                      isUnitVisble: false,
                      onlyNumbersAllowed: true,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.symmetric(vertical: 17.5),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppString.measurementSvg),
                      ),
                      keyboardType: numberKeyboard,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TitleDropDown(
                      list: recipesViewModel.selectUnitDownList,
                      title: '',
                      showTitle: false,
                      hintText: AppString.selectUnits,
                      dropDownValue: recipesViewModel.selectUnitDropDown,
                      onChanged: (newValue) {
                        recipesViewModel.selectUnitDropDownChanged(newValue);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if(recipesViewModel.isVersionEnable)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.quantityInVersion,
                      title: '',
                      showTitle: false,
                      hintText: AppString.enterOneQuantity,
                      isUnitVisble: false,
                      onlyNumbersAllowed: true,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.symmetric(vertical: 17.5),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppString.measurementSvg),
                      ),
                      keyboardType: numberKeyboard,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TitleDropDown(
                      list: recipesViewModel.versionUnitDownList,
                      title: '',
                      showTitle: false,
                      hintText: AppString.selectUnits,
                      dropDownValue: recipesViewModel.versionUnitDropDown,
                      onChanged: (newValue) {
                        recipesViewModel.selectVersionDropDownChanged(newValue);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.proteinController,
                      title: AppString.proteinInGram,
                      hintText: "00",
                      isMandatory: true,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppString.greyBeansSvg),
                      ),
                      isUnitVisble: false,
                      onlyNumbersAllowed: true,
                      keyboardType:numberKeyboard,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.carbsController,
                      title: AppString.carbsInGram,
                      hintText: "00",
                      isMandatory: true,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppString.greyCarbsSvg),
                      ),
                      isUnitVisble: false,
                      onlyNumbersAllowed: true,
                      keyboardType: numberKeyboard,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextfieldWithUnit(
                      controller: recipesViewModel.fatsController,
                      title: AppString.fatsInGram,
                      hintText: "00",
                      isMandatory: true,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefix: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppString.greyFatssSvg),
                      ),
                      isUnitVisble: false,
                      onlyNumbersAllowed: true,
                      keyboardType: numberKeyboard,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: recipesViewModel.totalCaloriesController,
                title: AppString.totalCalories,
                hintText: AppString.caloriesInKcal,
                isUnitVisble: false,
                isMandatory: true,
                padding: EdgeInsets.zero,
                contentPadding: const EdgeInsets.only(top: 14),
                prefix: Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: SvgPicture.asset(AppString.kcalsGreyPng),
                ),
                onlyNumbersAllowed: true,
                keyboardType: numberKeyboard,
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: recipesViewModel.descController,
                title: AppString.description,
                onlyNumbersAllowed: false,
                maxLines: 4,
                keyboardType: TextInputType.text,
                hintText: AppString.writeIngredientsInstructions,
                isUnitVisble: false,
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: recipesViewModel.videoController,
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
                  if (recipesViewModel.selectedFileName == null) ...[
                    SizedBox(
                      width: double.maxFinite,
                      child: GestureDetector(
                        onTap: () {
                          recipesViewModel.selectFile(context);
                        },
                        child: DottedBorder(
                          dashPattern: const [9, 5],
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
                                TextSpan(text: "${AppString.clickHere} ", style: textStyle(color: AppColors.secondaryColor, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500)),
                                TextSpan(text: AppString.uploadImageVideo, style: textStyle(color: AppColors.instance.textColor, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500)),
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
                          style: textStyle(fontSize: screenWidth(context) * .022, fontWeight: FontWeight.w600, color: AppColors.redCherry.withValues(alpha:.5)),
                        ),
                        Expanded(
                          child: Text(
                            " ${AppString.supportedFormatsNote}",
                            style: textStyle(fontSize: screenWidth(context) * .022, fontWeight: FontWeight.w600, color: AppColors.redCherry.withValues(alpha:.5)),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (recipesViewModel.selectedFileName != null && recipesViewModel.selectedFileName!.isNotEmpty)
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
                        title: Text(
                          recipesViewModel.selectedFileName ?? "",
                          style: textStyle(fontSize: screenWidth(context) * .03),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${recipesViewModel.selectedFileSize}",
                              style: textStyle(fontSize: screenWidth(context) * .03, color: AppColors.secondaryColor),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                recipesViewModel.clearFile();
                              },
                              child: Icon(Icons.clear, color: AppColors.redCherry, size: 24),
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
          margin: const EdgeInsets.fromLTRB(40, 0, 40, 22),
          child: SquareFilledButton(
            onTap: () {
              recipesViewModel.validateAndAddRecipe(context);
            },
            title: AppString.save,
          ),
        ),
      ),
    );
  }
}
