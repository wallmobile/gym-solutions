import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/measurement/client_measurement_view_model.dart';
import '../../widgets/date_picker_widget.dart';
import '../../widgets/shimmer_widgets/profile_shimmer_widget.dart';
import '../new_workout/widgets/push_up_tile.dart';

class AddCustomerMeasurementScreen extends StatefulWidget {
  final String customerUserID, trainerID,challengeId,taskId;
  const AddCustomerMeasurementScreen({super.key, required this.customerUserID, required this.trainerID,required this.challengeId, required this.taskId});

  @override
  State<AddCustomerMeasurementScreen> createState() => _AddCustomerMeasurementScreenState();
}

class _AddCustomerMeasurementScreenState extends State<AddCustomerMeasurementScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final clientMeasurementViewModel = Provider.of<ClientMeasurementViewModel>(context, listen: false);
    await clientMeasurementViewModel.resetValues();
    await clientMeasurementViewModel.fetchMeasurementForm(customerUserId: widget.customerUserID ,context: context);
    clientMeasurementViewModel.handleAdditionalFieldsChangeInCM(0,notify: false);
  }

  @override
  Widget build(BuildContext context) {
    final clientMeasurementViewModel = context.watch<ClientMeasurementViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.addMeasurement, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              child: clientMeasurementViewModel.loading
                  ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
                  : Column(children: [
                DatePickerTextFieldWidget(
                  textEditingController: clientMeasurementViewModel.textControllerDate,
                  labelText: AppString.selectMeasurementNote,
                  selectedDate: clientMeasurementViewModel.selectedDate,
                ),
                const SizedBox(
                  height: 10,
                ),
                textFormFieldBorderWidget(
                  labelText: AppString.enterNote,
                  textEditingController: clientMeasurementViewModel.textDeviationNoteController,
                  context: context,
                  fontSize: screenWidth(context) * 0.038,
                  prefixWidget: Padding(
                    padding: const EdgeInsets.only(right: 6, top: 13, bottom: 13, left: 6),
                    child: Image.asset(
                      AppString.notesImage,
                      width: 0,
                      height: 0,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      clientMeasurementViewModel.mySelectedImageFileOne != null
                          ? Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5))),
                          child: GestureDetector(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(5.0),
                                child: Image.memory(
                                  clientMeasurementViewModel.mySelectedImageBytesOne!,
                                  height: 150,
                                  width: screenWidth(context) * 0.8,
                                )),
                            onTap: () => clientMeasurementViewModel.chooseImage(1, context),
                          ))
                          : Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5))),
                          child: GestureDetector(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(5.0),
                                child: Image.asset(
                                  AppString.frontMeasureWebImg,
                                  height: 150,
                                  width: screenWidth(context) * 0.8,
                                  fit: BoxFit.fill,
                                )),
                            onTap: () => clientMeasurementViewModel.chooseImage(1, context),
                          )),
                      const SizedBox(width: 8),
                      clientMeasurementViewModel.mySelectedImageFileTwo != null
                          ? Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5))),
                          child: GestureDetector(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(5.0),
                                child: Image.memory(clientMeasurementViewModel.mySelectedImageBytesTwo!, height: 150, width: screenWidth(context) * 0.8)),
                            onTap: () => clientMeasurementViewModel.chooseImage(2, context),
                          ))
                          : Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5))),
                          child: GestureDetector(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(5.0),
                                child: Image.asset(
                                  AppString.backMeasureWebImg,
                                  height: 150,
                                  width: screenWidth(context) * 0.8,
                                  fit: BoxFit.fill,
                                )),
                            onTap: () => clientMeasurementViewModel.chooseImage(2, context),
                          )),
                      const SizedBox(width: 8),
                      clientMeasurementViewModel.mySelectedImageFileThree != null
                          ? Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5))),
                          child: GestureDetector(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(5.0),
                                child: Image.memory(clientMeasurementViewModel.mySelectedImageBytesThree!, height: 150, width: screenWidth(context) * 0.8)),
                            onTap: () => clientMeasurementViewModel.chooseImage(3, context),
                          ))
                          : Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5))),
                          child: GestureDetector(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(5.0),
                                child: Image.asset(
                                  AppString.sideMeasureWebImg,
                                  height: 150,
                                  width: screenWidth(context) * 0.8,
                                  fit: BoxFit.fill,
                                )),
                            onTap: () => clientMeasurementViewModel.chooseImage(3, context),
                          )),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5)),
                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget(title: AppString.height, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.normal),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: RadioListTile(
                              value: 1,
                              // value: 0,
                              contentPadding: EdgeInsets.zero,
                              groupValue: clientMeasurementViewModel.groupValueHeight,
                              onChanged: (int? value) => clientMeasurementViewModel.handleHeightChange(value),
                              title: textWidget(title: AppString.feetAndInches, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                            ),
                          ),
                          Expanded(
                            child: RadioListTile(
                              contentPadding: EdgeInsets.zero,
                              value: 0,
                              // value: 1,
                              groupValue: clientMeasurementViewModel.groupValueHeight,
                              onChanged: (int? newValue) {
                                clientMeasurementViewModel.handleHeightChangeInCM(newValue);
                              },
                              // onChanged: (int? value) => clientMeasurementViewModel.handleHeightChangeInCM(value),
                              title: textWidget(title: AppString.cm, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),
                      if (clientMeasurementViewModel.groupValueHeight == 1)
                      // if(clientMeasurementViewModel.groupValueHeight == 0)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: textFormFieldBorderWidget(
                                labelText: AppString.feet,
                                textEditingController: clientMeasurementViewModel.textHeightInFeetController,
                                context: context,
                                fontSize: screenWidth(context) * 0.038,
                                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                                keyboardType: numberKeyboard,
                                prefixWidget: Padding(
                                  padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12, left: 6),
                                  child: Image.asset(
                                    AppString.heightImg,
                                    width: 0,
                                    height: 0,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Expanded(
                              child: textFormFieldBorderWidget(
                                labelText: AppString.inches,
                                textEditingController: clientMeasurementViewModel.textHeightInInchesController,
                                context: context,
                                fontSize: screenWidth(context) * 0.038,
                                autoFocus: false,
                                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                                keyboardType: numberKeyboard,
                                prefixWidget: Padding(
                                  padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12, left: 6),
                                  child: Image.asset(
                                    AppString.heightImg,
                                    width: 0,
                                    height: 0,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (clientMeasurementViewModel.groupValueHeight == 0)
                      // if(clientMeasurementViewModel.groupValueHeight == 1)
                        textFormFieldBorderWidget(
                          labelText: AppString.cm,
                          textEditingController: clientMeasurementViewModel.textHeightInCMController,
                          context: context,
                          fontSize: screenWidth(context) * 0.038,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                          keyboardType: numberKeyboard,
                          prefixWidget: Padding(
                            padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12, left: 6),
                            child: Image.asset(
                              AppString.cmImg,
                              width: 0,
                              height: 0,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5)),
                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget(title: AppString.weight, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.normal),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: RadioListTile(
                              value: 0,
                              contentPadding: EdgeInsets.zero,
                              groupValue: clientMeasurementViewModel.groupValueWeight,
                              onChanged: (int? newValue) => clientMeasurementViewModel.handleWeightChangeInKG(newValue),
                              title: textWidget(title: AppString.kg, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: RadioListTile(
                              contentPadding: EdgeInsets.zero,
                              value: 1,
                              groupValue: clientMeasurementViewModel.groupValueWeight,
                              onChanged: (int? newValue) {
                                clientMeasurementViewModel.handleWeightChangeInLBS(newValue);
                              },
                              // onChanged: (int? newValue) => clientMeasurementViewModel.handleWeightChangeInLBS(newValue),
                              title: textWidget(title: "LBS", fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),
                      if (clientMeasurementViewModel.groupValueWeight == 0)
                        textFormFieldBorderWidget(
                          labelText: AppString.kg,
                          textEditingController: clientMeasurementViewModel.textWeightInKGController,
                          context: context,
                          fontSize: screenWidth(context) * 0.038,
                          keyboardType: numberKeyboard,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9.,]+')),
                          ],
                          prefixWidget: Padding(
                            padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12, left: 6),
                            child: Image.asset(
                              AppString.kgImg,
                              width: 0,
                              height: 0,
                            ),
                          ),
                        ),
                      if (clientMeasurementViewModel.groupValueWeight == 1)
                        textFormFieldBorderWidget(
                          labelText: AppString.lbs,
                          textEditingController: clientMeasurementViewModel.textWeightInLBSController,
                          context: context,
                          fontSize: screenWidth(context) * 0.038,
                          keyboardType: numberKeyboard,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9.,]+')),
                          ],
                          prefixWidget: Padding(
                            padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12, left: 6),
                            child: Image.asset(
                              AppString.lbsImg,
                              width: 0,
                              height: 0,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                //  Heart Rate
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: clientMeasurementViewModel.normalList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: const EdgeInsets.only(top: 8),
                      child: smartTextFields(
                        textEditingController: clientMeasurementViewModel.textEditingControllerNormalList[index],
                        text: clientMeasurementViewModel.normalList[index].fieldName == AppString.bodyMetabolicAge2
                            ? AppString.bodyMetabolicAge
                            : clientMeasurementViewModel.normalList[index].fieldName!,
                        convertible: false,
                        defaultAdditionalUnit: clientMeasurementViewModel.defaultAdditionalUnit,
                        context: context,
                        prefixImg: AppString.bmiImg,
                      ),
                    );
                  },
                ),

                clientMeasurementViewModel.additionalList.isEmpty
                    ? Container()
                    : Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryLightColor.withValues(alpha:0.5)),
                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget(title: AppString.measurementUnit, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.normal),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: RadioListTile(
                              value: 0,
                              groupValue: clientMeasurementViewModel.groupValueAdditionalFields,
                              onChanged: (int? newValue) => clientMeasurementViewModel.handleAdditionalFieldsChangeInCM(newValue),
                              title: textWidget(title: AppString.cm, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                            ),
                          ),
                          Expanded(
                            child: RadioListTile(
                              value: 1,
                              groupValue: clientMeasurementViewModel.groupValueAdditionalFields,
                              onChanged: (int? newValue) => clientMeasurementViewModel.handleAdditionalFieldsChangeInInches(newValue),
                              title: textWidget(title: AppString.inches, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                ListView.builder(
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: const EdgeInsets.only(top: 8),
                      child: smartTextFields(
                        textEditingController: clientMeasurementViewModel.textEditingControllerAdditionalList[index],
                        text: clientMeasurementViewModel.additionalList[index].fieldName!,
                        convertible: true,
                        defaultAdditionalUnit: clientMeasurementViewModel.defaultAdditionalUnit,
                        context: context,
                        prefixImg: AppString.measureImg,
                      ),
                    );
                  },
                  itemCount: clientMeasurementViewModel.additionalList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                ),
                const SizedBox(
                  height: 100,
                ),
              ]),
            )),
        floatingActionButton: clientMeasurementViewModel.isDetailsSave
            ? loadingWidgetMaker(height: 80)
            : extendedFloatingButtonWidget(
          context: context,
          label: AppString.saveMeasurement,
          icon: Icons.save,
          iconColor: Colors.white,
          backgroundColor: AppColors.primaryLightColor,
          onPressed: () {
            clientMeasurementViewModel.addMeasurements(
                customerUserID: widget.customerUserID, trainerID: widget.trainerID, challengeId: widget.challengeId, taskId: widget.taskId, context: context);
          },
        ),
      ),
    );
  }
}
