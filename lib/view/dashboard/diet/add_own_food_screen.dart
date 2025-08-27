import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/widgets/mandatory_text_widget.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../../model/dashboard/recipes/diet_item_listing_model.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../new_workout/widgets/push_up_tile.dart';

class AddOwnFoodScreen extends StatefulWidget {
  const AddOwnFoodScreen({
    super.key,
    required this.customerUserId,
    required this.mealId,
    this.dietItemListingModel,
  });

  final Diet? dietItemListingModel;
  final String customerUserId;
  final String mealId;

  @override
  State<AddOwnFoodScreen> createState() => _AddOwnFoodScreenState();
}

class _AddOwnFoodScreenState extends State<AddOwnFoodScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
    if (widget.dietItemListingModel != null) {
      Future.delayed(const Duration(seconds: 2), () {
        setFormField();
      });
    }
  }

  void initCall() {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    dietViewModel.createFoodAndSubFoodTypeData(context);
    dietViewModel.fetchDietCategory(context);
    dietViewModel.fetchMealUnits(context);
    dietViewModel.reSet();
  }

  setFormField() async {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);

    final i = dietViewModel.primarySourceValue.indexOf(widget.dietItemListingModel!.primarySource);
    dietViewModel.primarySource = dietViewModel.primarySourceList[i];

    final j = dietViewModel.mealUnitValue.indexOf(widget.dietItemListingModel!.quantityUnits);
    dietViewModel.mealUnits = dietViewModel.mealUnitList[j];

    dietViewModel.foodNameController.text = widget.dietItemListingModel!.itemName;
    dietViewModel.enterQuantityController.text = widget.dietItemListingModel!.quantity;
    dietViewModel.proteinQuantityController.text = widget.dietItemListingModel!.protiensInGms;
    dietViewModel.carbsQuantityController.text = widget.dietItemListingModel!.carbsInGms;
    dietViewModel.fatsQuantityController.text = widget.dietItemListingModel!.fatsInGms;
    dietViewModel.caloriesController.text = widget.dietItemListingModel!.calories;
    dietViewModel.fibreQuantityController.text = widget.dietItemListingModel!.fibersInGms;
    dietViewModel.selectedFoodType = widget.dietItemListingModel!.isVeg;
    dietViewModel.selectedFoodSubType = widget.dietItemListingModel!.foodSubType;

    dietViewModel.setSelectedFoodType(dietViewModel.selectedFoodType);
    dietViewModel.setSelectedSubFoodType(dietViewModel.selectedFoodSubType);

    mujjafarLog("VEG DATA : ${widget.dietItemListingModel!.isVeg}");
    mujjafarLog("VEG DATA : ${dietViewModel.selectedFoodType!}");
  }

  reSet() async {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    dietViewModel.addUnitValue = false;
    dietViewModel.enterOneQuantityController.clear();
    dietViewModel.foodNameController.clear();
    dietViewModel.enterQuantityController.clear();
    dietViewModel.proteinQuantityController.clear();
    dietViewModel.carbsQuantityController.clear();
    dietViewModel.fatsQuantityController.clear();
    dietViewModel.caloriesController.clear();
    dietViewModel.fibreQuantityController.clear();
    dietViewModel.selectedFoodType = null;
    dietViewModel.selectedFoodSubType = null;
    dietViewModel.enterOneQuantityController.clear();
    dietViewModel.addUnitValue = false;
    if (widget.dietItemListingModel!.quantityInGms.isNotEmpty && widget.dietItemListingModel!.quantityUnits != 'gm') {
      dietViewModel.addUnitValue = true;
      dietViewModel.enterOneQuantityController.text = widget.dietItemListingModel!.quantityInGms;
    }
    if (widget.dietItemListingModel!.quantityInMl.isNotEmpty && widget.dietItemListingModel!.quantityUnits != 'ml') {
      dietViewModel.addUnitValue = true;
      dietViewModel.enterOneQuantityController.text = widget.dietItemListingModel!.quantityInMl;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();

    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.addFood, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          elevation: 0,
          centerTitle: true,
          icon: Icons.arrow_back_ios_rounded,
          onPressed: () => Navigator.pop(context, false),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextfieldWithUnit(
                controller: dietViewModel.foodNameController,
                title: AppString.foodName,
                hintText: '${AppString.enter} ${AppString.foodName}',
                isMandatory: true,
                padding: EdgeInsets.zero,
                contentPadding: const EdgeInsets.only(top: 14),
                prefix: Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: SvgPicture.asset('assets/svg/twospoons.svg'),
                ),
                isUnitVisble: false,
                onlyNumbersAllowed: false,
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 18),
              MandatoryTextWidget(title: AppString.foodType, isMandatory: true, sizeFactor: 0.033),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: dietViewModel.dietFoodTypeList.map((data) {
                  return GestureDetector(
                    onTap: () => dietViewModel.setSelectedFoodType(data.value),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: data.isSelected ? 2 : 1,
                          color: data.isSelected ? Theme.of(context).primaryColor : Colors.grey,
                        ),
                        borderRadius: const BorderRadius.all(Radius.circular(22)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      child: Text(
                        data.title,
                        style: textStyle(fontSize: screenWidth(context) * 0.035),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              MandatoryTextWidget(title: AppString.foodSubType, isMandatory: true, sizeFactor: 0.033),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: dietViewModel.dietFoodSubTypeList.map((data) {
                  return GestureDetector(
                    onTap: () => dietViewModel.setSelectedSubFoodType(data.value),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: data.isSelected ? 2 : 1,
                          color: data.isSelected ? AppColors.primaryLightColor : Colors.grey,
                        ),
                        borderRadius: const BorderRadius.all(Radius.circular(22)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      child: Text(
                        data.title,
                        style: textStyle(fontSize: screenWidth(context) * 0.035),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              MandatoryTextWidget(title: AppString.category, isMandatory: true, sizeFactor: 0.033),
              const SizedBox(height: 10),
              widget.dietItemListingModel != null
                  ? DropdownButtonFormField(
                      itemHeight: 50,
                      padding: EdgeInsets.zero,
                      style: textStyle(color: Colors.green),
                      dropdownColor: AppColors.instance.scaffoldBack,
                      decoration: InputDecoration(
                        hintText: AppString.selectCategory,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        labelStyle: textStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: screenWidth(context) * 0.033,
                          color: AppColors.primaryLightColor,
                        ),
                        border: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .10))),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1))),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1))),
                      ),
                      items: dietViewModel.dropDownList.map((String items) {
                        return DropdownMenuItem(
                          value: items,
                          child: Text(
                            items,
                            style: textStyle(color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      onChanged: (Object? value) {
                        dietViewModel.selectedCategoryIndex = dietViewModel.dropDownList.indexOf(value.toString());
                        dietViewModel.foodCategory = value.toString();
                      },
                      value: widget.dietItemListingModel!.catergoryName,
                    )
                  : DropdownButtonFormField(
                      itemHeight: 50,
                      iconSize: 16,
                      isDense: true,
                      dropdownColor: AppColors.instance.scaffoldBack,
                      isExpanded: true,
                      padding: EdgeInsets.zero,
                      style: textStyle(color: Colors.green),
                      decoration: InputDecoration(
                        hintText: AppString.selectCategory,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .10))),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1))),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: 0.1))),
                      ),
                      items: dietViewModel.dropDownList.map((String items) {
                        return DropdownMenuItem(
                          value: items,
                          child: Text(
                            items,
                            style: textStyle(color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      onChanged: (Object? value) {
                        dietViewModel.selectedCategoryIndex = dietViewModel.dropDownList.indexOf(value.toString());
                      },
                    ),
              const SizedBox(height: 18),
              MandatoryTextWidget(title: AppString.primarySource, isMandatory: true, sizeFactor: 0.033),
              const SizedBox(height: 10),
              widget.dietItemListingModel != null
                  ? DropdownButtonFormField(
                      style: textStyle(color: Colors.green),
                      itemHeight: 50,
                      iconSize: 16,
                      isDense: true,
                      isExpanded: true,
                      dropdownColor: AppColors.instance.scaffoldBack,
                      padding: EdgeInsets.zero,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        hintText: AppString.selectPrimarySource,
                        labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .10)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1)),
                        ),
                      ),
                      items: dietViewModel.primarySourceList.map((String item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(
                            item,
                            style: textStyle(color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      onChanged: (Object? value) {
                        dietViewModel.selectedPrimarySource = dietViewModel.primarySourceList.indexOf(value.toString());
                        dietViewModel.foodSource = dietViewModel.primarySourceValue[dietViewModel.selectedPrimarySource];
                      },
                      value: dietViewModel.primarySource,
                    )
                  : DropdownButtonFormField(
                      itemHeight: 50,
                      iconSize: 16,
                      isDense: true,
                      dropdownColor: AppColors.instance.scaffoldBack,
                      isExpanded: true,
                      padding: EdgeInsets.zero,
                      style: textStyle(color: Colors.green),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        hintText: AppString.selectPrimarySource,
                        labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .10)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha: .1)),
                        ),
                      ),
                      items: dietViewModel.primarySourceList.map((String items) {
                        return DropdownMenuItem(
                          value: items,
                          child: Text(
                            items,
                            style: textStyle(color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      onChanged: (Object? value) {
                        dietViewModel.selectedPrimarySource = dietViewModel.primarySourceList.indexOf(value.toString());
                        dietViewModel.foodSource = dietViewModel.primarySourceValue[dietViewModel.selectedPrimarySource];
                      },
                    ),
              const SizedBox(height: 18),
              MandatoryTextWidget(title: AppString.foodQuantity, isMandatory: true, sizeFactor: 0.033),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: textFormFieldBorderWidget(
                      prefixWidget: SvgPicture.asset(
                        'assets/svg/measurement.svg',
                        width: 25,
                        fit: BoxFit.none,
                      ),
                      hintText: AppString.enterQuantity,
                      textEditingController: dietViewModel.enterQuantityController,
                      fontSize: screenWidth(context) * 0.033,
                      keyboardType: numberKeyboard,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp('[0-9.,]+')),
                      ],
                      context: context,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: widget.dietItemListingModel != null
                        ? DropdownButtonFormField(
                            itemHeight: 50,
                            iconSize: 16,
                            isDense: true,
                            isExpanded: true,
                            padding: EdgeInsets.zero,
                            dropdownColor: AppColors.instance.scaffoldBack,
                            style: textStyle(),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                              hintText: AppString.selectUnits,
                              labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                              ),
                            ),
                            items: dietViewModel.mealUnitList.map((String items) {
                              return DropdownMenuItem(
                                value: items,
                                child: Text(
                                  items,
                                  style: textStyle(color: AppColors.secondaryColor),
                                ),
                              );
                            }).toList(),
                            onChanged: (Object? value) {
                              dietViewModel.selectedMealUnitValue = dietViewModel.mealUnitList.indexOf(value.toString());
                              dietViewModel.foodUnit = dietViewModel.mealUnitValue[dietViewModel.selectedMealUnitValue];
      
                              if (value != 'Gram' && value != 'Kilogram' && value != 'Litre' && value != 'Millilitre') {
                                dietViewModel.addUnitValue = true;
                                dietViewModel.newMealUnit = value.toString();
                                dietViewModel.dd();
                              }
      
                              if (value == 'Gram' || value == 'Kilogram') {
                                dietViewModel.addUnitValue = false;
                                dietViewModel.dd();
      
                                dietViewModel.quantitiforGram = value.toString();
                                dietViewModel.quantitiforMl = '';
                              } else if (value == 'Litre' || value == 'Millilitre') {
                                dietViewModel.addUnitValue = false;
                                dietViewModel.dd();
                                dietViewModel.quantitiforMl = value.toString();
                                dietViewModel.quantitiforGram = '';
                              }
                              if (value == "Kilogram") {
                                dietViewModel.gramsInUnit = double.parse(dietViewModel.enterQuantityController.text);
                                dietViewModel.gramsInUnit = dietViewModel.gramsInUnit * 1000;
                              }
                              if (value == "Millilitre") {
                                dietViewModel.litreinUnit = double.parse(dietViewModel.enterQuantityController.text);
                                dietViewModel.litreinUnit = dietViewModel.litreinUnit * 1000;
                              }
                              dietViewModel.dd();
                            },
                            value: dietViewModel.mealUnits,
                          )
                        : DropdownButtonFormField(
                            itemHeight: 50,
                            iconSize: 16,
                            isDense: true,
                            dropdownColor: AppColors.instance.scaffoldBack,
                            isExpanded: true,
                            padding: EdgeInsets.zero,
                            style: textStyle(),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                              hintText: AppString.selectUnits,
                              labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                              ),
                            ),
                            items: dietViewModel.mealUnitList.map((String items) {
                              return DropdownMenuItem(
                                value: items,
                                child: Text(
                                  items,
                                  style: textStyle(color: AppColors.secondaryColor),
                                ),
                              );
                            }).toList(),
                            onChanged: (Object? value) {
                              dietViewModel.selectedMealUnitValue = dietViewModel.mealUnitList.indexOf(value.toString());
                              dietViewModel.foodUnit = dietViewModel.mealUnitValue[dietViewModel.selectedMealUnitValue];
      
                              if (value != 'Gram' && value != 'Kilogram' && value != 'Litre' && value != 'Millilitre') {
                                dietViewModel.addUnitValue = true;
                                dietViewModel.newMealUnit = value.toString();
                                dietViewModel.dd();
                              }
      
                              if (value == 'Gram' || value == 'Kilogram') {
                                dietViewModel.addUnitValue = false;
                                dietViewModel.dd();
      
                                dietViewModel.quantitiforGram = value.toString();
                                dietViewModel.quantitiforMl = '';
                              } else if (value == 'Litre' || value == 'Millilitre') {
                                dietViewModel.addUnitValue = false;
                                dietViewModel.dd();
                                dietViewModel.quantitiforMl = value.toString();
                                dietViewModel.quantitiforGram = '';
                              }
                              if (value == "Kilogram") {
                                dietViewModel.gramsInUnit = double.parse(dietViewModel.enterQuantityController.text);
                                dietViewModel.gramsInUnit = dietViewModel.gramsInUnit * 1000;
                              }
                              if (value == "Millilitre") {
                                dietViewModel.litreinUnit = double.parse(dietViewModel.enterQuantityController.text);
                                dietViewModel.litreinUnit = dietViewModel.litreinUnit * 1000;
                              }
                              dietViewModel.dd();
                            },
                          ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Visibility(
                visible: dietViewModel.addUnitValue,
                child: Row(
                  children: [
                    Expanded(
                      child: textFormFieldBorderWidget(
                        hintText: '${AppString.enterOne} ${dietViewModel.newMealUnit} ${AppString.quantity}',
                        prefixWidget: SvgPicture.asset(
                          'assets/svg/measurement.svg',
                          width: 25,
                          fit: BoxFit.none,
                        ),
                        textEditingController: dietViewModel.enterOneQuantityController,
                        fontSize: screenWidth(context) * 0.033,
                        keyboardType: numberKeyboard,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp('[0-9.,]+')),
                        ],
                        context: context,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: widget.dietItemListingModel != null
                          ? DropdownButtonFormField(
                              itemHeight: 50,
                              iconSize: 16,
                              isDense: true,
                              isExpanded: true,
                              dropdownColor: AppColors.instance.scaffoldBack,
                              padding: EdgeInsets.zero,
                              style: textStyle(),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                                hintText: AppString.selectUnits,
                                labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                                ),
                              ),
                              items: dietViewModel.newMealUnitList.map((String items) {
                                return DropdownMenuItem(
                                  value: items,
                                  child: Text(
                                    items,
                                    style: textStyle(color: AppColors.secondaryColor),
                                  ),
                                );
                              }).toList(),
                              onChanged: (Object? value) {
                                if (value == 'Gram') {
                                  dietViewModel.quantitiforGram = dietViewModel.enterOneQuantityController.text;
                                } else {
                                  dietViewModel.quantitiforMl = dietViewModel.enterOneQuantityController.text;
                                }
                              },
                              value: widget.dietItemListingModel!.quantityInGms.isNotEmpty ? 'Gram' : 'Millilitre',
                            )
                          : DropdownButtonFormField(
                              itemHeight: 50,
                              iconSize: 16,
                              isDense: true,
                              dropdownColor: AppColors.instance.scaffoldBack,
                              isExpanded: true,
                              padding: EdgeInsets.zero,
                              style: textStyle(),
                              decoration: InputDecoration(
                                hintText: AppString.selectUnits,
                                labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.1)),
                                ),
                              ),
                              items: dietViewModel.newMealUnitList.map((String items) {
                                return DropdownMenuItem(
                                  value: items,
                                  child: Text(
                                    items,
                                    style: textStyle(color: AppColors.secondaryColor),
                                  ),
                                );
                              }).toList(),
                              onChanged: (Object? value) {
                                if (value == 'Gram') {
                                  dietViewModel.quantitiforGram = dietViewModel.enterOneQuantityController.text;
                                } else {
                                  dietViewModel.quantitiforMl = dietViewModel.enterOneQuantityController.text;
                                }
                              },
                            ),
                    ),
                  ],
                ),
              ),
              Visibility(visible: dietViewModel.addUnitValue, child: const SizedBox(height: 10)),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        MandatoryTextWidget(title: AppString.proteinInGram, isMandatory: true, sizeFactor: 0.033),
                        const SizedBox(height: 10),
                        textFormFieldBorderWidget(
                          hintText: AppString.protein,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                          keyboardType: numberKeyboard,
                          onChanged: (value) {
                            dietViewModel.calculateCal(
                              protein: value,
                              carbs: dietViewModel.carbsQuantityController.text.isEmpty ? "0.0" : dietViewModel.carbsQuantityController.text,
                              fats: dietViewModel.fatsQuantityController.text.isEmpty ? "0.0" : dietViewModel.fatsQuantityController.text,
                              fibre: dietViewModel.fibreQuantityController.text.isEmpty ? "0.0" : dietViewModel.fibreQuantityController.text,
                            );
                          },
                          prefixWidget: SvgPicture.asset(
                            'assets/svg/greybeans.svg',
                            width: 25,
                            fit: BoxFit.none,
                          ),
                          textEditingController: dietViewModel.proteinQuantityController,
                          fontSize: screenWidth(context) * 0.033,
                          context: context,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        MandatoryTextWidget(title: AppString.carbsInGram, isMandatory: true, sizeFactor: 0.033),
                        const SizedBox(height: 10),
                        textFormFieldBorderWidget(
                          hintText: AppString.carbs,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                          keyboardType: numberKeyboard,
                          onChanged: (value) {
                            dietViewModel.calculateCal(
                              protein: dietViewModel.proteinQuantityController.text.isEmpty ? "0.0" : dietViewModel.proteinQuantityController.text,
                              carbs: value,
                              fats: dietViewModel.fatsQuantityController.text.isEmpty ? "0.0" : dietViewModel.fatsQuantityController.text,
                              fibre: dietViewModel.fibreQuantityController.text.isEmpty ? "0.0" : dietViewModel.fibreQuantityController.text,
                            );
                          },
                          prefixWidget: SvgPicture.asset(
                            'assets/svg/greycarbs.svg',
                            width: 25,
                            fit: BoxFit.none,
                          ),
                          textEditingController: dietViewModel.carbsQuantityController,
                          fontSize: screenWidth(context) * 0.033,
                          context: context,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        MandatoryTextWidget(title: AppString.fatsInGram, isMandatory: true, sizeFactor: 0.033),
                        const SizedBox(height: 10),
                        textFormFieldBorderWidget(
                          hintText: AppString.fats,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                          keyboardType: numberKeyboard,
                          onChanged: (value) {
                            dietViewModel.calculateCal(
                              protein: dietViewModel.proteinQuantityController.text.isEmpty ? "0.0" : dietViewModel.proteinQuantityController.text,
                              carbs: dietViewModel.carbsQuantityController.text.isEmpty ? "0.0" : dietViewModel.carbsQuantityController.text,
                              fats: value,
                              fibre: dietViewModel.fibreQuantityController.text.isEmpty ? "0.0" : dietViewModel.fibreQuantityController.text,
                            );
                          },
                          prefixWidget: SvgPicture.asset(
                            'assets/svg/greyfats.svg',
                            width: 25,
                            fit: BoxFit.none,
                          ),
                          textEditingController: dietViewModel.fatsQuantityController,
                          fontSize: screenWidth(context) * 0.033,
                          context: context,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        MandatoryTextWidget(title: AppString.fibreInGram, isMandatory: true, sizeFactor: 0.033),
                        const SizedBox(height: 10),
                        textFormFieldBorderWidget(
                          hintText: AppString.fibre,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                          keyboardType: numberKeyboard,
                          onChanged: (value) {
                            dietViewModel.calculateCal(
                              protein: dietViewModel.proteinQuantityController.text.isEmpty ? "0.0" : dietViewModel.proteinQuantityController.text,
                              carbs: dietViewModel.carbsQuantityController.text.isEmpty ? "0.0" : dietViewModel.carbsQuantityController.text,
                              fats: dietViewModel.fatsQuantityController.text.isEmpty ? "0.0" : dietViewModel.fatsQuantityController.text,
                              fibre: value,
                            );
                          },
                          prefixWidget: SvgPicture.asset(
                            'assets/svg/greyfibre.svg',
                            width: 25,
                            fit: BoxFit.none,
                          ),
                          textEditingController: dietViewModel.fibreQuantityController,
                          fontSize: screenWidth(context) * 0.033,
                          context: context,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              MandatoryTextWidget(title: AppString.calories, isMandatory: true, sizeFactor: 0.033),
              const SizedBox(height: 10),
              TextField(
                controller: dietViewModel.caloriesController,
                style: textStyle(),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                keyboardType: numberKeyboard,
                cursorColor: AppColors.instance.antiScaffoldColor,
                decoration: InputDecoration(
                  hintText: AppString.calories,
                  labelStyle: textStyle(fontWeight: FontWeight.normal, fontSize: screenWidth(context) * 0.033, color: AppColors.primaryLightColor),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color(0xff000000).withValues(alpha:0.10)),
                  ),
                ),
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
          child: FractionallySizedBox(
              widthFactor: 1,
              child: ElevatedButton(
                onPressed: () async {
                  if (dietViewModel.foodNameController.text.isNotEmpty &&
                      dietViewModel.enterQuantityController.text.isNotEmpty &&
                      dietViewModel.foodUnit.isNotEmpty &&
                      dietViewModel.caloriesController.text.isNotEmpty &&
                      dietViewModel.selectedFoodType != null &&
                      dietViewModel.selectedFoodSubType != null) {
                    await dietViewModel.addMasterMealItem(
                        context: context,
                        itemId: widget.dietItemListingModel?.masterItemId ?? '',
                        customerUserId: widget.customerUserId,
                        itemName: dietViewModel.foodNameController.text,
                        quantity: dietViewModel.enterQuantityController.text,
                        quantityUnits: dietViewModel.mealUnitValue[dietViewModel.selectedMealUnitValue],
                        protiensInGms: dietViewModel.proteinQuantityController.text,
                        fatsInGms: dietViewModel.fatsQuantityController.text,
                        carbsInGms: dietViewModel.carbsQuantityController.text,
                        fibersInGms: dietViewModel.fibreQuantityController.text,
                        calories: dietViewModel.caloriesController.text,
                        primarySource: dietViewModel.primarySourceValue[dietViewModel.selectedPrimarySource],
                        foodType: dietViewModel.selectedFoodType ?? '0',
                        dietCategoryId: dietViewModel.dietCategoryList.dietCategory![dietViewModel.selectedCategoryIndex].dietCategoryId!,
                        foodSubType: dietViewModel.selectedFoodSubType ?? 'RAW',
                        quantityInGms: dietViewModel.addUnitValue
                            ? dietViewModel.quantitiforGram!.isNotEmpty
                                ? dietViewModel.enterOneQuantityController.text
                                : ''
                            : dietViewModel.quantitiforGram!.isNotEmpty
                                ? dietViewModel.enterQuantityController.text
                                : '',
                        quantityInMl: dietViewModel.addUnitValue
                            ? dietViewModel.quantitiforMl!.isNotEmpty
                                ? dietViewModel.enterOneQuantityController.text
                                : ''
                            : dietViewModel.quantitiforMl!.isNotEmpty
                                ? dietViewModel.enterQuantityController.text
                                : '');
                  } else {
                    Utils().showErrorMessage(context, AppString.warning, AppString.pleaseFillRequiredData);
                  }
      
                  if (dietViewModel.foodAdded) {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(
                              AppString.foodAddedSuccessfully,
                              style: textStyle(fontSize: 16, color: AppColors.instance.textColor),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context, true);
                                },
                                child: Text(
                                  AppString.ok,
                                  style: textStyle(color: AppColors.instance.textColor),
                                ),
                              ),
                            ],
                          );
                        });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryLightColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    AppString.submit,
                    style: textStyle(fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                ),
              )),
        ),
      ),
    );
  }
}
