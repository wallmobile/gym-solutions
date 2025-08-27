import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/model/dashboard/diet/save_food_data_locally.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/filter.dart';
import 'package:strong_kiddo/view/dashboard/diet/category_type_filter_bottomsheet.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipe_detail_screen.dart';
import 'package:strong_kiddo/view/widgets/app_search_bar.dart';

import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/empty_list_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../../../view_model/dashboard/recipes/recipes_view_model.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/list_tile_shimmer_widget.dart';
import '../new_workout/widgets/push_up_tile.dart';
import '../recipes/widgets/filter_bottom_sheet.dart';
import 'add_own_food_screen.dart';

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({
    super.key,
    required this.customerUserId,
    required this.mealId,
    required this.dietCategoryId,
    required this.recordDate,
  });

  final String customerUserId;
  final String mealId;
  final String dietCategoryId;
  final DateTime recordDate;

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();
  String _searchString = '';
  final _cardList = <Filter>[
    Filter(name: AppString.all, value: 'all', isSelected: true),
    Filter(name: AppString.favourites, value: 'favourites', isSelected: false),
    Filter(name: AppString.dietType, value: 'dietType', isSelected: false, isSpecial: true),
    Filter(name: AppString.frequentlyTracked, value: 'frequentlyTracked', isSelected: false),
    Filter(name: AppString.category, value: 'category', isSelected: false, isSpecial: true),
  ];

  var dietTypeList = <Filter>[
    Filter(name: AppString.veg, value: 'veg', isSelected: false),
    Filter(name: AppString.nonVeg, value: "nonVeg", isSelected: false),
  ];

  late final DietViewModel dietViewModel;
  TextEditingController searchController = TextEditingController();
  String textString = '';

  @override
  void initState() {
    super.initState();
    dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    dietViewModel.selectedIndex = 0;
    dietViewModel.favorites = '';
    dietViewModel.foodTypes = '';
    dietViewModel.frequentData = false;
    if (widget.dietCategoryId.isNotEmpty) {
      dietViewModel.selectedIndex = 4;
      _cardList[4].isSelected = true;
      _cardList.first.isSelected = false;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() {
    searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  void _onSearchChanged() {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    setState(() {
      _searchString = searchController.text;
      paginationGlobalKey.currentState?.changeState(
        pageLoadFuture: (int page) =>
            dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, dietCategoryId: widget.dietCategoryId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final recipesViewModel = context.watch<RecipesViewModel>();
    final dietViewModel = context.watch<DietViewModel>();
    return LayoutWidget(
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            searchController.clear();
            dietViewModel.fetchCustomerDietPlan(customerUserId: widget.customerUserId, context: context);
            navigateToPreviousScreen(context);
          }
        },
        child: Scaffold(
          appBar: appBarWidget(
              context: context,
              mainWidget: textWidget(title: AppString.addFood, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
              elevation: 0,
              icon: Icons.arrow_back_ios_rounded,
              centerTitle: true,
              onPressed: () {
                searchController.clear();
                dietViewModel.fetchCustomerDietPlan(customerUserId: widget.customerUserId, context: context);
                navigateToPreviousScreen(context);
              },
              actions: [
                GestureDetector(
                  onTap: () {
                    showDeletePopUp(
                      context: context,
                      onConfirm: () {
                        Navigator.pop(context);
                        Utils.launchUrlUtils(AppString.referenceDataLink);
                      },
                      title: AppString.referenceData,
                      subTitle: AppString.workoutReferenceNote,
                      icon: (Icons.info_outline_rounded),
                      iconColor: AppColors.primaryLightColor,
                      onCancel: () {},
                      isYesOnly: true,
                      confirmText: AppString.reference,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 16, 0),
                    child: Icon(Icons.info_outline_rounded, color: AppColors.primaryLightColor, size: 24),
                  ),
                )
              ]),
          body: Consumer<DietViewModel>(
            builder: (context, dietViewModel, child) {
              return Padding(
                padding: const EdgeInsets.only(left: 14, right: 14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppString.adjustmentSvg,
                          height: 28,
                          colorFilter: ColorFilter.mode(
                            AppColors.instance.antiScaffoldColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ListView.builder(
                                itemCount: _cardList.length,
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, index) {
                                  final model = _cardList[index];
                                  return GestureDetector(
                                    onTap: () {
                                      onFilterSelected(model);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: model.isSpecial ? const EdgeInsets.fromLTRB(16, 0, 8, 0) : const EdgeInsets.symmetric(horizontal: 16),
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: model.isSelected ? AppColors.secondaryColor : Colors.grey.shade300),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          textWidget(
                                            title: model.name,
                                            fontSize: screenWidth(context) * .025,
                                            fontWeight: FontWeight.w500,
                                            color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                                          ),
                                          if (model.isSpecial) ...[
                                            const SizedBox(width: 4),
                                            Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                                            )
                                          ],
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    AppSearchBar(
                      controller: searchController,
                      onChanged: (value) async {
                        _searchString = value;
                        await Future.delayed(Duration(milliseconds: 1500), () {
                          paginationGlobalKey.currentState?.changeState(
                            pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
                              page,
                              widget.customerUserId,
                              searchString: _searchString,
                              context,
                              widget.mealId,
                              widget.recordDate,
                            ),
                            resetState: true,
                          );
                        });
                      },
                      hintText: AppString.search,
                      onCancel: searchController.text.isNotEmpty
                          ? () async {
                              if (searchController.text.isEmpty) return;
                              setState(() {
                                searchController.clear();
                              });
                              _searchString = '';
                              await Future.delayed(Duration(milliseconds: 100), () {
                                paginationGlobalKey.currentState?.changeState(
                                  pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
                                    page,
                                    widget.customerUserId,
                                    searchString: _searchString,
                                    context,
                                    widget.mealId,
                                    widget.recordDate,
                                  ),
                                  resetState: true,
                                );
                              });
                            }
                          : null,
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: dietViewModel.frequentData
                          ? dietViewModel.localMealData.isNotEmpty
                              ? ListView.builder(
                                  itemBuilder: (context, index) {
                                    return mealDetailsBuilder(dietViewModel.localMealData[index], index);
                                  },
                                  itemCount: dietViewModel.localMealData.length,
                                )
                              : Center(child: Text(AppString.notesetgoal))
                          : Paginator.listView(
                              key: paginationGlobalKey,
                              pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
                                page,
                                widget.customerUserId,
                                searchString: _searchString,
                                context,
                                widget.mealId,
                                widget.recordDate,
                                dietCategoryId: widget.dietCategoryId,
                              ),
                              pageItemsGetter: dietViewModel.mealListItemsGetter,
                              listItemBuilder: mealDetailsBuilder,
                              loadingWidgetBuilder: () => ListTileShimmerWidget(
                                widthRatio: screenWidth(context) * 0.3,
                                heightRatio: 10,
                                scrollDirection: Axis.vertical,
                                isMoreIconVisible: false,
                                isTrailingButtonVisible: true,
                              ),
                              errorWidgetBuilder: recipeErrorWidget,
                              emptyListWidgetBuilder: recipeEmptyListWidget,
                              totalItemsGetter: recipesViewModel.totalPagesGetter,
                              pageErrorChecker: recipesViewModel.pageErrorChecker,
                              scrollPhysics: const BouncingScrollPhysics(),
                            ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              );
            },
          ),
          floatingActionButton: extendedFloatingButtonWidget(
              context: context,
              label: AppString.addFood,
              icon: Icons.add,
              iconColor: AppColors.whiteColor,
              backgroundColor: AppColors.primaryLightColor,
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AddOwnFoodScreen(
                              customerUserId: widget.customerUserId,
                              mealId: widget.mealId,
                            ))).then((shouldRefresh) {
                  if (shouldRefresh != null && shouldRefresh) {
                    paginationGlobalKey.currentState?.changeState(
                        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
                              page,
                              widget.customerUserId,
                              searchString: _searchString,
                              context,
                              widget.mealId,
                              widget.recordDate,
                            ),
                        resetState: true);
                  }
                });
              }),
        ),
      ),
    );
  }

  Widget mealDetailsBuilder(recipeList, int index) {
    final dietViewModel = context.watch<DietViewModel>();

    String dropDownValue = recipeList.quantityUnits;

    return ShadowContainer(
      margin: EdgeInsets.only(bottom: 10),
      blurRadius: 0,
      borderRadius: 12,
      spreadRadius: 0,
      onTap: () {
        TextEditingController quantityController = TextEditingController(text: recipeList.quantity);
        dietViewModel.createList(recipeList);
        dietViewModel.mealQuantityUnit = recipeList.quantityUnits;
        showModalBottomSheet(
          context: context,
          barrierColor: AppColors.instance.shadowColor,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
          backgroundColor: Colors.white,
          isScrollControlled: true,
          builder: (BuildContext context) {
            return Consumer<DietViewModel>(
              builder: (context, dietViewModel, child) {
                return Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          ///TODO :: Mujjafar
                          if(recipeList.image.toString().isNotEmpty)
                          ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: recipeList.image,
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 40),
                              errorWidget: (context, url, error) => Image.asset(AppString.noImageFound, fit: BoxFit.cover),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(recipeList.isVeg == "1" ? AppString.vegImg : AppString.nonVegImg, width: 10),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: textWidget(title: recipeList.itemName, fontSize: 14, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                                Text(
                                  recipeList.catergoryName,
                                  style: textStyle(),
                                )
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              textWidget(
                                title: dietViewModel.totalKcalorie == null ? recipeList.calories : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.secondaryColor,
                              ),
                              Text(AppString.kcal),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          if (recipeList.isRecipe == '1')
                            TextButton(
                              onPressed: () {
                                navigateToScreen(context, RecipeDetailScreen(masterItemId: recipeList.masterItemId.toString()));
                              },
                              child: Text(
                                AppString.viewRecipe,
                                style: textStyle(fontSize: 12, color: AppColors.primaryLightColor),
                              ),
                            ),
                          Spacer(),
                          if (recipeList.quantityUnits != null && recipeList.quantityUnits!.toLowerCase() != 'gm' && recipeList.quantityInGms.toString().isNotEmpty) ...[
                            SvgPicture.asset(AppString.infoSvg, colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn), height: 16),
                            const SizedBox(width: 6),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10.0),
                              child: textWidget(title: "${recipeList.quantity} ${recipeList.quantityUnits} : ${recipeList.quantityInGms} ${AppString.gm}", fontSize: 12),
                            ),
                          ],
                        ],
                      ),
                      textWidget(title: AppString.pickQuantity, fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w400),
                      const SizedBox(height: 5),
                      Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: quantityController,
                                onChanged: (value) {
                                  dietViewModel.calculateCalories(
                                    recipeList.quantity,
                                    value,
                                    recipeList.protiensInGms,
                                    recipeList.carbsInGms,
                                    recipeList.fibersInGms,
                                    recipeList.fatsInGms,
                                    recipeList.quantityInGms,
                                    recipeList.quantityInMl,
                                  );
                                },
                                maxLines: 1,
                                cursorColor: AppColors.instance.antiScaffoldColor,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                                  FilteringTextInputFormatter.deny(RegExp(r'^0+')),
                                ],
                                keyboardType:  numberKeyboard,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  contentPadding: EdgeInsets.fromLTRB(10, 10, 0, 10),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(5),
                                child: SizedBox(
                                  height: 40,
                                  child: buildDropdownFormField(
                                    items: dietViewModel.result.map((String items) {
                                      return DropdownMenuItem(
                                        value: items,
                                        child: Text(
                                          items,
                                          style: textStyle(color: AppColors.secondaryColor),
                                        ),
                                      );
                                    }).toList(),
                                    value: dropDownValue,
                                    onChanged: (String? updateValue) {
                                      if (updateValue != null) {
                                        dietViewModel.mealQuantityUnit = updateValue.toString();
                                        if (recipeList.quantityInGms.isNotEmpty) {
                                          quantityController.text = recipeList.quantityInGms;
                                          dietViewModel.calculationInGms = true;
                                          dietViewModel.calculationInMl = false;
                                          dietViewModel.createList(recipeList);
                                        }
                                        if (recipeList.quantityInMl.isNotEmpty) {
                                          quantityController.text = recipeList.quantityInMl;
                                          dietViewModel.calculationInMl = true;
                                          dietViewModel.calculationInGms = false;
                                        }
                                        if (updateValue == dropDownValue) {
                                          quantityController.text = recipeList.quantity;
                                          dietViewModel.calculationInGms = false;
                                          dietViewModel.calculationInMl = false;
                                        }
                                        // quantityController.text=recipeList.quantityInGms;
                                      }
                                      dietViewModel.mealQuantityUnit = '';
                                      if (updateValue.toString() != 'Select Unit') {
                                        dietViewModel.mealQuantityUnit = updateValue.toString();
                                      }
                                    },
                                    context: context,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Text(
                                AppString.proteins,
                                style: textStyle(fontSize: 10),
                              ),
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SvgPicture.asset(
                                    "assets/svg/beans.svg",
                                    height: 24,
                                    width: 24,
                                  ),
                                ),
                              ),
                              Text("${dietViewModel.proteinintake}${AppString.g}"),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                AppString.carbs,
                                style: textStyle(fontSize: 10),
                              ),
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SvgPicture.asset(
                                    "assets/svg/grain.svg",
                                    height: 24,
                                    width: 24,
                                  ),
                                ),
                              ),
                              Text("${dietViewModel.carbsintake}${AppString.g}"),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                AppString.fats,
                                style: textStyle(fontSize: 10),
                              ),
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SvgPicture.asset(
                                    "assets/svg/juice.svg",
                                    height: 24,
                                    width: 24,
                                  ),
                                ),
                              ),
                              Text("${dietViewModel.fatsintake}${AppString.g}"),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                AppString.fiber,
                                style: textStyle(fontSize: 10),
                              ),
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SvgPicture.asset(
                                    "assets/svg/fruits.svg",
                                    height: 24,
                                    width: 24,
                                  ),
                                ),
                              ),
                              Text("${dietViewModel.fibreintake}${AppString.g}"),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                        child: FractionallySizedBox(
                          widthFactor: 1,
                          child: ElevatedButton(
                            onPressed: () async {
                              await dietViewModel.submitMealItem(
                                  customerUserId: widget.customerUserId,
                                  mealId: widget.mealId,
                                  itemId: recipeList.masterItemId.toString(),
                                  recordId: "",
                                  quantity: quantityController.text,
                                  quantityUnits: dietViewModel.mealQuantityUnit,
                                  protiensInGms: dietViewModel.proteinintake == "" ? recipeList.protiensInGms.toString() : dietViewModel.proteinintake,
                                  fatsInGms: dietViewModel.fatsintake == "" ? recipeList.fatsInGms.toString() : dietViewModel.fatsintake,
                                  carbsInGms: dietViewModel.carbsintake == "" ? recipeList.carbsInGms.toString() : dietViewModel.carbsintake,
                                  fibersInGms: dietViewModel.fibreintake == " " ? recipeList.fibersInGms.toString() : dietViewModel.fibreintake,
                                  calories: dietViewModel.totalKcalorie?.toStringAsFixed(0) == null ? recipeList.calories.toString() : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                  masterItemId: recipeList.masterItemId.toString(),
                                  primarySource: "None",
                                  isVeg: recipeList.isVeg.toString(),
                                  quantityInMl: dietViewModel.mealQuantityInMl != null ? dietViewModel.mealQuantityInMl.toString() : recipeList.quantityInMl.toString(),
                                  quantityInGms: dietViewModel.mealQuantityInGram != null ? dietViewModel.mealQuantityInGram.toString() : recipeList.quantityInGms.toString(),
                                  dietCategoryId: recipeList.catergoryId.toString(),
                                  foodSubType: recipeList.foodSubType.toString(),
                                  isAddedByTrainer: "0",
                                  challenged: "",
                                  recordDate: widget.recordDate,
                                  taskId: "",
                                  context: context);
                              if (true) {
                                LocalMealData localMealData = LocalMealData(
                                    itemName: recipeList.itemName,
                                    mealId: widget.mealId,
                                    itemId: "",
                                    recordId: "",
                                    quantity: recipeList.quantity,
                                    quantityUnits: recipeList.quantityUnits,
                                    protiensInGms: recipeList.protiensInGms,
                                    fatsInGms: recipeList.fatsInGms,
                                    carbsInGms: recipeList.carbsInGms,
                                    fibersInGms: recipeList.fibersInGms,
                                    calories: recipeList.calories,
                                    masterItemId: recipeList.masterItemId,
                                    primarySource: "None",
                                    isVeg: recipeList.isVeg,
                                    isVerified: recipeList.isVerified,
                                    isFavorite: recipeList.isFavorite,
                                    quantityInMl: recipeList.quantityInMl,
                                    quantityInGms: recipeList.quantityInGms,
                                    catergoryId: recipeList.catergoryId,
                                    foodSubType: recipeList.foodSubType,
                                    isAddedByTrainer: "0",
                                    challenged: "",
                                    taskId: "",
                                    image: '',
                                    isLogged: recipeList.isLogged,
                                    isRecipe: '0',
                                    pdfLink: recipeList.pdfLink,
                                    date: recipeList.date,
                                    notes: recipeList.notes,
                                    prepTime: recipeList.prepTime,
                                    videoLink: recipeList.videoLink,
                                    catergoryName: recipeList.catergoryName,
                                    isSelfAdded: recipeList.isSelfAdded);
                                dietViewModel.addMealData(localMealData);
                              }
                              // if(dietViewModel.foodSubmitted) {
                              paginationGlobalKey.currentState?.changeState(pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate), resetState: true);

                              // }
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLightColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                            child: Text(
                              AppString.trackFood,
                              style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10)
                    ],
                  ),
                );
              },
            );
          },
        );
      },
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 8),
        ///TODO :: Enable images when added from backend --> Mujjafar
        // leading: recipeList.image.toString().isNotEmpty
        //     ? ClipRRect(
        //         borderRadius: BorderRadius.circular(4),
        //         child: CachedNetworkImage(
        //           imageUrl: recipeList.image,
        //           fit: BoxFit.fill,
        //           width: 50,
        //           placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 60),
        //           errorWidget: (context, url, error) => Image.asset(AppString.noImageFound, fit: BoxFit.cover),
        //         ),
        //       )
        //     : null,
        title: Row(
          children: [
            Image.asset(recipeList.isVeg == "1" ? AppString.vegImg : AppString.nonVegImg, width: 10),
            const SizedBox(width: 5),
            Expanded(
              child: SizedBox(
                width: screenWidth(context) * 0.03,
                child: textWidget(
                  title: "${recipeList.itemName}",
                  maxLines: 3,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        subtitle: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: textWidget(title: '${recipeList.calories} ${AppString.kcal}', fontSize: 12, color: AppColors.secondaryColor),
            ),
            const SizedBox(width: 5),
            Visibility(
              visible: recipeList.isVerified == "1",
              child: SvgPicture.asset('assets/svg/verified.svg', width: 18),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
                child: Icon(recipeList.isFavorite ? Icons.favorite : Icons.favorite_border_outlined, color: AppColors.redCherry),
                onTap: () {
                  if (recipeList.isFavorite) {
                    dietViewModel.removeItemFromFavorite(context, widget.customerUserId, recipeList.masterItemId);
                    mujjafarLog("INDEX VALUE : $index");
                    if (_cardList[dietViewModel.selectedIndex].value == "all") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate),
                        resetState: true,
                      );
                    } else if (_cardList[dietViewModel.selectedIndex].value == "frequentlyTracked") {
                      dietViewModel.frequentData = true;
                      dietViewModel.loadMealData();
                    } else if (_cardList[dietViewModel.selectedIndex].value == "favourites") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                        pageLoadFuture: (int page) =>
                            dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, isFavorite: '1'),
                        resetState: true,
                      );
                    } else if (_cardList[dietViewModel.selectedIndex].value == "veg") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                        pageLoadFuture: (int page) =>
                            dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, foodType: '0'),
                        resetState: true,
                      );
                    } else if (_cardList[dietViewModel.selectedIndex].value == "nonVeg") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                        pageLoadFuture: (int page) =>
                            dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, foodType: '1'),
                        resetState: true,
                      );
                    } else {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate),
                        resetState: true,
                      );
                    }
                  } else {
                    dietViewModel.addItemToFavorite(context, widget.customerUserId, recipeList.masterItemId);
                    mujjafarLog("INDEX VALUE : ${dietViewModel.selectedIndex}");
                    if (_cardList[dietViewModel.selectedIndex].value == "all") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                          pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate),
                          resetState: true);
                    } else if (_cardList[dietViewModel.selectedIndex].value == "frequentlyTracked") {
                      dietViewModel.frequentData = true;
                      dietViewModel.loadMealData();
                    } else if (_cardList[dietViewModel.selectedIndex].value == "favourites") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                          pageLoadFuture: (int page) =>
                              dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, isFavorite: '1'),
                          resetState: true);
                    } else if (_cardList[dietViewModel.selectedIndex].value == "veg") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                          pageLoadFuture: (int page) =>
                              dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, foodType: '0'),
                          resetState: true);
                    } else if (_cardList[dietViewModel.selectedIndex].value == "nonVeg") {
                      dietViewModel.frequentData = false;
                      paginationGlobalKey.currentState?.changeState(
                          pageLoadFuture: (int page) =>
                              dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate, foodType: '1'),
                          resetState: true);
                    } else {
                      paginationGlobalKey.currentState?.changeState(
                          pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate),
                          resetState: true);
                      dietViewModel.frequentData = false;
                    }
                  }
                }),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                TextEditingController quantityController = TextEditingController(text: recipeList.quantity);
                dietViewModel.createList(recipeList);
                dietViewModel.mealQuantityUnit = recipeList.quantityUnits;
                showModalBottomSheet(
                  context: context,
                  barrierColor: AppColors.instance.shadowColor,
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
                  backgroundColor: Colors.white,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return Consumer<DietViewModel>(
                      builder: (context, dietViewModel, child) {
                        return Container(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  ///TODO :: Mujjafar
                                  if( recipeList.image.toString().isNotEmpty)
                                  ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl: recipeList.image ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxzMywjq5k76bga0UVaFPCpCygBWHceLK0VA&s',
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 40),
                                      errorWidget: (context, url, error) => Image.asset(AppString.noImageFound, fit: BoxFit.cover),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(recipeList.isVeg == "1" ? AppString.vegImg : AppString.nonVegImg, width: 10),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: textWidget(title: recipeList.itemName, fontSize: 14, fontWeight: FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          recipeList.catergoryName,
                                          style: textStyle(),
                                        )
                                      ],
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      textWidget(
                                        title: dietViewModel.totalKcalorie == null ? recipeList.calories : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.secondaryColor,
                                      ),
                                      Text(AppString.kcal),
                                    ],
                                  ),
                                ],
                              ),
                                Row(
                                  children: [
                                    if (recipeList.quantityUnits != null && recipeList.quantityUnits!.toLowerCase() != 'gm' && recipeList.quantityInGms.toString().isNotEmpty)...[
                                      SvgPicture.asset(AppString.infoSvg, colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn), height: 16),
                                      const SizedBox(width: 6),
                                      textWidget(title: "${recipeList.quantity} ${recipeList.quantityUnits} : ${recipeList.quantityInGms} ${AppString.gm}", fontSize: 12),

                                    ],
                                    if (recipeList.isRecipe == '1')
                                      TextButton(
                                        onPressed: () {
                                          navigateToScreen(context, RecipeDetailScreen(masterItemId: recipeList.masterItemId.toString()));
                                        },
                                        child: Text(
                                          AppString.viewRecipe,
                                          style: textStyle(fontSize: 12, color: AppColors.primaryLightColor),
                                        ),
                                      ),
                                    Spacer(),
                                  ],
                                ),
                              textWidget(title: AppString.pickQuantity, fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w400),
                              const SizedBox(height: 5),
                              Container(
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller: quantityController,
                                        onChanged: (value) {
                                          dietViewModel.calculateCalories(
                                            recipeList.quantity,
                                            value,
                                            recipeList.protiensInGms,
                                            recipeList.carbsInGms,
                                            recipeList.fibersInGms,
                                            recipeList.fatsInGms,
                                            recipeList.quantityInGms,
                                            recipeList.quantityInMl,
                                          );
                                        },
                                        maxLines: 1,
                                        cursorColor: AppColors.instance.antiScaffoldColor,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                                          FilteringTextInputFormatter.deny(RegExp(r'^0+')),
                                        ],
                                        keyboardType: numberKeyboard,
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                          contentPadding: EdgeInsets.fromLTRB(10, 10, 0, 10),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: SizedBox(
                                          height: 40,
                                          child: buildDropdownFormField(
                                            items: dietViewModel.result.map((String items) {
                                              return DropdownMenuItem(
                                                value: items,
                                                child: Text(
                                                  items,
                                                  style: textStyle(color: AppColors.secondaryColor),
                                                ),
                                              );
                                            }).toList(),
                                            value: dropDownValue,
                                            onChanged: (String? updateValue) {
                                              if (updateValue != null) {
                                                dietViewModel.mealQuantityUnit = updateValue.toString();
                                                if (recipeList.quantityInGms.isNotEmpty) {
                                                  quantityController.text = recipeList.quantityInGms;
                                                  dietViewModel.calculationInGms = true;
                                                  dietViewModel.calculationInMl = false;
                                                  dietViewModel.createList(recipeList);
                                                }
                                                if (recipeList.quantityInMl.isNotEmpty) {
                                                  quantityController.text = recipeList.quantityInMl;
                                                  dietViewModel.calculationInMl = true;
                                                  dietViewModel.calculationInGms = false;
                                                }
                                                if (updateValue == dropDownValue) {
                                                  quantityController.text = recipeList.quantity;
                                                  dietViewModel.calculationInGms = false;
                                                  dietViewModel.calculationInMl = false;
                                                }
                                                // quantityController.text=recipeList.quantityInGms;
                                              }
                                              dietViewModel.mealQuantityUnit = '';
                                              if (updateValue.toString() != 'Select Unit') {
                                                dietViewModel.mealQuantityUnit = updateValue.toString();
                                              }
                                            },
                                            context: context,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 25),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Column(
                                    children: [
                                      Text(
                                        AppString.proteins,
                                        style: textStyle(fontSize: 10),
                                      ),
                                      Card(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SvgPicture.asset(
                                            "assets/svg/beans.svg",
                                            height: 24,
                                            width: 24,
                                          ),
                                        ),
                                      ),
                                      Text("${dietViewModel.proteinintake}${AppString.g}"),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        AppString.carbs,
                                        style: textStyle(fontSize: 10),
                                      ),
                                      Card(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SvgPicture.asset(
                                            "assets/svg/grain.svg",
                                            height: 24,
                                            width: 24,
                                          ),
                                        ),
                                      ),
                                      Text("${dietViewModel.carbsintake}${AppString.g}"),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        AppString.fats,
                                        style: textStyle(fontSize: 10),
                                      ),
                                      Card(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SvgPicture.asset(
                                            "assets/svg/juice.svg",
                                            height: 24,
                                            width: 24,
                                          ),
                                        ),
                                      ),
                                      Text("${dietViewModel.fatsintake}${AppString.g}"),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        AppString.fiber,
                                        style: textStyle(fontSize: 10),
                                      ),
                                      Card(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SvgPicture.asset(
                                            "assets/svg/fruits.svg",
                                            height: 24,
                                            width: 24,
                                          ),
                                        ),
                                      ),
                                      Text("${dietViewModel.fibreintake}${AppString.g}"),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Padding(
                                padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                                child: FractionallySizedBox(
                                    widthFactor: 1,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        await dietViewModel.submitMealItem(
                                            customerUserId: widget.customerUserId,
                                            mealId: widget.mealId,
                                            itemId: recipeList.masterItemId.toString(),
                                            recordId: "",
                                            quantity: quantityController.text,
                                            quantityUnits: dietViewModel.mealQuantityUnit,
                                            protiensInGms: dietViewModel.proteinintake == "" ? recipeList.protiensInGms.toString() : dietViewModel.proteinintake,
                                            fatsInGms: dietViewModel.fatsintake == "" ? recipeList.fatsInGms.toString() : dietViewModel.fatsintake,
                                            carbsInGms: dietViewModel.carbsintake == "" ? recipeList.carbsInGms.toString() : dietViewModel.carbsintake,
                                            fibersInGms: dietViewModel.fibreintake == " " ? recipeList.fibersInGms.toString() : dietViewModel.fibreintake,
                                            calories:
                                                dietViewModel.totalKcalorie?.toStringAsFixed(0) == null ? recipeList.calories.toString() : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                            masterItemId: recipeList.masterItemId.toString(),
                                            primarySource: "None",
                                            isVeg: recipeList.isVeg.toString(),
                                            quantityInMl: dietViewModel.mealQuantityInMl != null ? dietViewModel.mealQuantityInMl.toString() : recipeList.quantityInMl.toString(),
                                            quantityInGms: dietViewModel.mealQuantityInGram != null ? dietViewModel.mealQuantityInGram.toString() : recipeList.quantityInGms.toString(),
                                            dietCategoryId: recipeList.catergoryId.toString(),
                                            foodSubType: recipeList.foodSubType.toString(),
                                            isAddedByTrainer: "0",
                                            challenged: "",
                                            recordDate: widget.recordDate,
                                            taskId: "",
                                            context: context);
                                        if (true) {
                                          LocalMealData localMealData = LocalMealData(
                                              itemName: recipeList.itemName,
                                              mealId: widget.mealId,
                                              itemId: "",
                                              recordId: "",
                                              quantity: recipeList.quantity,
                                              quantityUnits: recipeList.quantityUnits,
                                              protiensInGms: recipeList.protiensInGms,
                                              fatsInGms: recipeList.fatsInGms,
                                              carbsInGms: recipeList.carbsInGms,
                                              fibersInGms: recipeList.fibersInGms,
                                              calories: recipeList.calories,
                                              masterItemId: recipeList.masterItemId,
                                              primarySource: "None",
                                              isVeg: recipeList.isVeg,
                                              isVerified: recipeList.isVerified,
                                              isFavorite: recipeList.isFavorite,
                                              quantityInMl: recipeList.quantityInMl,
                                              quantityInGms: recipeList.quantityInGms,
                                              catergoryId: recipeList.catergoryId,
                                              foodSubType: recipeList.foodSubType,
                                              isAddedByTrainer: "0",
                                              challenged: "",
                                              taskId: "",
                                              image: '',
                                              isRecipe: '0',
                                              pdfLink: recipeList.pdfLink,
                                              date: recipeList.date,
                                              notes: recipeList.notes,
                                              prepTime: recipeList.prepTime,
                                              videoLink: recipeList.videoLink,
                                              isLogged: recipeList.isLogged,
                                              catergoryName: recipeList.catergoryName,
                                              isSelfAdded: recipeList.isSelfAdded);
                                          dietViewModel.addMealData(localMealData);
                                        }
                                        // if(dietViewModel.foodSubmitted) {
                                        paginationGlobalKey.currentState?.changeState(
                                            pageLoadFuture: (int page) =>
                                                dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate),
                                            resetState: true);

                                        // }
                                      },
                                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLightColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          top: 10,
                                          bottom: 10,
                                        ),
                                        child: Text(
                                          AppString.trackFood,
                                          style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                                        ),
                                      ),
                                    )),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                );
              },
              child: Icon(
                recipeList.isLogged == "1" ? Icons.check_circle_rounded : Icons.add_circle_rounded,
                color: recipeList.isLogged == "1" ? Colors.lightGreenAccent : AppColors.primaryLightColor,
              ),
            ),
            const SizedBox(
              width: 3,
            ),
            recipeList.isSelfAdded == "1"
                ? PopupMenuButton(
                    child: Container(
                      height: 24,
                      width: 24,
                      alignment: Alignment.centerRight,
                      child: const Icon(
                        Icons.more_vert,
                      ),
                    ),
                    onSelected: (String result) {
                      if (result == 'Edit') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AddOwnFoodScreen(
                                      customerUserId: widget.customerUserId,
                                      mealId: widget.mealId,
                                      dietItemListingModel: recipeList,
                                    ))).then((shouldRefresh) {
                          if (shouldRefresh) {
                            paginationGlobalKey.currentState?.changeState(
                                pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
                                      page,
                                      widget.customerUserId,
                                      searchString: _searchString,
                                      context,
                                      widget.mealId,
                                      widget.recordDate,
                                    ),
                                resetState: true);
                          }
                        });
                      } else if (result == 'Delete') {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text(
                                  AppString.deleteFood,
                                  style: textStyle(fontSize: 16, color: AppColors.instance.textColor),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      dietViewModel.deleteMasterMealItem(context, customerUserId: widget.customerUserId, masterItemId: recipeList.masterItemId);
                                      paginationGlobalKey.currentState?.changeState(
                                          pageLoadFuture: (int page) =>
                                              dietViewModel.fetchFoodDetails(page, widget.customerUserId, searchString: _searchString, context, widget.mealId, widget.recordDate),
                                          resetState: true);
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      AppString.yes,
                                      style: textStyle(color: Colors.redAccent, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      AppString.no,
                                      style: textStyle(color: AppColors.instance.textColor, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              );
                            });
                      }
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(value: 'Edit', child: Text(AppString.edit)),
                          PopupMenuItem<String>(value: 'Delete', child: Text(AppString.delete)),
                        ])
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  void refreshInsideFilter() {
    dietTypeList.forEach(
      (element) => element.isSelected = false,
    );
  }

  void onFilterSelected(Filter model) {
    _cardList.forEach(
      (element) {
        if (element == model) {
          element.isSelected = true;
        } else {
          element.isSelected = false;
        }
      },
    );
    setState(() {});
    if (model.value == "all") {
      dietViewModel.frequentData = false;
      dietViewModel.previousSelected = null;
      searchController.clear();
      dietViewModel.favorites = "";
      dietViewModel.foodTypes = "";
      dietTypeList.forEach(
        (element) => element.isSelected = false,
      );
      paginationGlobalKey.currentState?.changeState(
        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
          page,
          widget.customerUserId,
          searchString: _searchString,
          context,
          widget.mealId,
          widget.recordDate,
        ),
        resetState: true,
      );
    } else if (model.value == "frequentlyTracked") {
      dietViewModel.frequentData = true;
      dietViewModel.previousSelected = null;
      searchController.clear();
      dietViewModel.loadMealData();
      dietViewModel.favorites = "";
      dietViewModel.foodTypes = "";
      dietTypeList.forEach(
        (element) => element.isSelected = false,
      );
    } else if (model.value == "favourites") {
      dietViewModel.frequentData = false;
      dietViewModel.previousSelected = null;
      dietViewModel.favorites = "1";
      dietViewModel.foodTypes = "";
      searchController.clear();
      dietTypeList.forEach(
        (element) => element.isSelected = false,
      );
      paginationGlobalKey.currentState?.changeState(
        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
          page,
          widget.customerUserId,
          searchString: _searchString,
          context,
          widget.mealId,
          widget.recordDate,
          isFavorite: '1',
        ),
        resetState: true,
      );
    } else if (model.value == "dietType") {
      showFilterSheet(
        context: context,
        onTap: (p0) {
          vegNogVeg(dietViewModel, p0);
          dietViewModel.previousSelected = null;
        },
        onPopInvoked: (p0) {
          bool b = dietTypeList.any((element) => element.isSelected);
          _cardList.forEach(
            (element) {
              if (element.value == 'dietType') {
                element.isSelected = b;
              }
            },
          );
          setState(() {});
        },
        list: dietTypeList,
        previousSelected: dietTypeList.firstWhereOrNull((element) => element.isSelected),
        title: AppString.dietType,
      );
    } else if (model.value == "category") {
      dietViewModel.frequentData = false;
      dietViewModel.favorites = "";
      dietViewModel.foodTypes = "";
      searchController.clear();
      dietTypeList.forEach((element) => element.isSelected = false);
      showCategoryTypeFilterSheet(
        context: context,
        onTap: (p0) {
          Navigator.pop(context);
          nextScreenReplace(
            context,
            AddFoodScreen(
              customerUserId: widget.customerUserId,
              mealId: widget.mealId,
              dietCategoryId: p0,
              recordDate: widget.recordDate,
            ),
          );
        },
        onPopInvoked: (p0) {
          _cardList.forEach(
            (element) {
              if (element.value == 'category') {
                element.isSelected = p0;
              }
            },
          );
          setState(() {});
        },
      );
    } else {
      dietViewModel.frequentData = false;
    }
  }

  void vegNogVeg(DietViewModel dietViewModel, value) {
    if (value == "veg") {
      dietViewModel.frequentData = false;
      searchController.clear();
      dietViewModel.favorites = "";
      dietViewModel.foodTypes = "0";
      if (paginationGlobalKey.currentState == null) {
        setState(() {});
      }
      paginationGlobalKey.currentState?.changeState(
        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
          page,
          widget.customerUserId,
          searchString: _searchString,
          context,
          widget.mealId,
          widget.recordDate,
          foodType: '0',
        ),
        resetState: true,
      );
    } else if (value == "nonVeg") {
      dietViewModel.frequentData = false;
      searchController.clear();
      dietViewModel.favorites = "";
      dietViewModel.foodTypes = "1";
      if (paginationGlobalKey.currentState == null) {
        setState(() {});
      }
      paginationGlobalKey.currentState?.changeState(
        pageLoadFuture: (int page) => dietViewModel.fetchFoodDetails(
          page,
          widget.customerUserId,
          searchString: _searchString,
          context,
          widget.mealId,
          widget.recordDate,
          foodType: '1',
        ),
        resetState: true,
      );
    }
  }
}
