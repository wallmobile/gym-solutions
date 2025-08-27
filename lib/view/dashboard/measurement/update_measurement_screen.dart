import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import '../../../../../../utils/app_colors.dart';
import '../../../../../../utils/app_string.dart';
import '../../../../../../utils/common_widgets.dart';
import '../../../model/dashboard/measurement/client_measurement_model.dart';
import '../../../view_model/dashboard/measurement/client_measurement_view_model.dart';
import '../../widgets/date_picker_widget.dart';
import '../new_workout/widgets/push_up_tile.dart';

class UpdateMeasurementScreen extends StatefulWidget {
  final String customerUserID, trainerID;
  final ClientMeasurements clientMeasurements;
  const UpdateMeasurementScreen({super.key, required this.customerUserID, required this.trainerID, required this.clientMeasurements});

  @override
  State<UpdateMeasurementScreen> createState() => _UpdateMeasurementScreenState();
}

class _UpdateMeasurementScreenState extends State<UpdateMeasurementScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }
  Future<void> initCall() async {
    final clientMeasurementViewModel = Provider.of<ClientMeasurementViewModel>(context, listen: false);
    await clientMeasurementViewModel.updateMeasurementForm(context: context,measurementId: widget.clientMeasurements.measurementId!, clientMeasurements: widget.clientMeasurements);
  }

  @override
  Widget build(BuildContext context) {
    final clientMeasurementViewModel = context.watch<ClientMeasurementViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.updateMeasurement, fontSize: screenWidth(context) * 0.04,color: AppColors.blackColor,fontWeight: FontWeight.w600),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body:
        clientMeasurementViewModel.loading ? loadingWidgetMaker(height: 80) :
        Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                  child: Column(
                    children: [
                      textFormFieldBorderWidget(
                        labelText: AppString.enterNote,
                        textEditingController: clientMeasurementViewModel.textDeviationNoteController,
                        context: context,
                        fontSize: screenWidth(context) * 0.038,
                        keyboardType: TextInputType.text,
                        initialValue: null, maxLines: 1,
                        prefixWidget: Padding(
                          padding: const EdgeInsets.only(right: 6, top: 13, bottom: 13,left: 6),
                          child: Image.asset(AppString.notesImage,width: 0,height: 0,),
                        ),
                      ),
                      const SizedBox(height: 15),
                      DatePickerTextFieldWidget(
                        textEditingController: clientMeasurementViewModel.textControllerDate,
                        labelText: AppString.selectMeasurementNote,
                        selectedDate: clientMeasurementViewModel.selectedDate,
                      ),
                      const SizedBox(height: 15),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            clientMeasurementViewModel.mySelectedImageFileOne!=null ? GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.memory(clientMeasurementViewModel.mySelectedImageBytesOne!, height: 150, width: MediaQuery.of(context).size.width*0.8,)), onTap: () => clientMeasurementViewModel.chooseImage(1,context),) : (widget.clientMeasurements.weeklyImage!.compareTo("--") == 0) ? GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.asset(AppString.frontMeasureWebImg, height: 150, width: MediaQuery.of(context).size.width*0.8, fit: BoxFit.fill,)), onTap: () => clientMeasurementViewModel.chooseImage(1,context),) :
                            GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.network(widget.clientMeasurements.weeklyImage!, height: 150, width: MediaQuery.of(context).size.width*0.8,)), onTap: () => clientMeasurementViewModel.chooseImage(1,context)),
                            const SizedBox(width: 8),
                            clientMeasurementViewModel.mySelectedImageFileTwo!=null ? GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.memory(clientMeasurementViewModel.mySelectedImageBytesTwo!, height: 150, width: MediaQuery.of(context).size.width*0.8,)), onTap: () => clientMeasurementViewModel.chooseImage(2,context),) :  (widget.clientMeasurements.imageTwo!.compareTo("--") == 0) ? GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.asset(AppString.backMeasureWebImg, height: 150, width: MediaQuery.of(context).size.width*0.8, fit: BoxFit.fill,)), onTap: () => clientMeasurementViewModel.chooseImage(2,context),) :
                            GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.network(widget.clientMeasurements.imageTwo!, height: 150, width: MediaQuery.of(context).size.width*0.8,)), onTap: () => clientMeasurementViewModel.chooseImage(1,context)),
                            const SizedBox(width: 8),
                            clientMeasurementViewModel.mySelectedImageFileThree!=null ? GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.memory(clientMeasurementViewModel.mySelectedImageBytesThree!, height: 150, width: MediaQuery.of(context).size.width*0.8,)), onTap: () => clientMeasurementViewModel.chooseImage(3,context),) :  (widget.clientMeasurements.imageThree!.compareTo("--") == 0) ?  GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.asset(AppString.sideMeasureWebImg, height: 150, width: MediaQuery.of(context).size.width*0.8, fit: BoxFit.fill,)), onTap: () => clientMeasurementViewModel.chooseImage(3,context),):
                            GestureDetector(child: ClipRRect(borderRadius: BorderRadius.circular(5.0), child: Image.network(widget.clientMeasurements.imageThree!, height: 150, width: MediaQuery.of(context).size.width*0.8,)), onTap: () => clientMeasurementViewModel.chooseImage(1,context)),
      
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.borderColor),
                          borderRadius: const BorderRadius.all(
                              Radius.circular(5.0)
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            textWidget(title: AppString.height, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.normal),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: RadioListTile(
                                    value: 0,
                                    contentPadding: EdgeInsets.zero,
                                    groupValue: clientMeasurementViewModel.groupValueHeight,
                                    onChanged: (int? value) => clientMeasurementViewModel.handleHeightChange(value),
                                    title: textWidget(title: AppString.feetAndInches, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Expanded(
                                  child: RadioListTile(
                                    contentPadding: EdgeInsets.zero,
                                    value: 1,
                                    groupValue: clientMeasurementViewModel.groupValueHeight,
                                    onChanged: (int? value) => clientMeasurementViewModel.handleHeightChangeInCM(value),
                                    title:textWidget(title: AppString.cm, fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            ),
                            if(clientMeasurementViewModel.groupValueHeight == 0)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    child:  textFormFieldBorderWidget(
                                      labelText: AppString.feet,
                                      textEditingController: clientMeasurementViewModel.textHeightInFeetController,
                                      context: context,
                                      fontSize: screenWidth(context) * 0.038,
                                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                                      keyboardType: numberKeyboard,
                                      prefixWidget: Padding(
                                        padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12,left: 6),
                                        child: Image.asset(AppString.heightImg,width: 0,height: 0,),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5,),
                                  Expanded(
                                    child: textFormFieldBorderWidget(
                                      labelText: AppString.inches,
                                      textEditingController: clientMeasurementViewModel.textHeightInInchesController,
                                      context: context,
                                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                                      keyboardType: numberKeyboard,
                                      fontSize: screenWidth(context) * 0.038, autoFocus: false,
                                      prefixWidget: Padding(
                                        padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12,left: 6),
                                        child: Image.asset(AppString.heightImg,width: 0,height: 0,),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            if(clientMeasurementViewModel.groupValueHeight == 1)
                              textFormFieldBorderWidget(
                                labelText: AppString.cm,
                                textEditingController: clientMeasurementViewModel.textHeightInCMController,
                                context: context,
                                fontSize: screenWidth(context) * 0.038,
                                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                                keyboardType:numberKeyboard,
                                prefixWidget: Padding(
                                  padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12,left: 6),
                                  child: Image.asset(AppString.cmImg,width: 0,height: 0,),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.borderColor),
                          borderRadius: const BorderRadius.all(
                              Radius.circular(5.0)
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            textWidget(title: AppString.weight, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.normal),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: RadioListTile(
                                    value: 0,
                                    contentPadding: EdgeInsets.zero,
                                    groupValue: clientMeasurementViewModel.groupValueWeight,
                                    onChanged: (int? newValue) => clientMeasurementViewModel.handleWeightChangeInKG(newValue),
                                    title: textWidget(title: AppString.kg, fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.normal),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: RadioListTile(
                                    contentPadding: EdgeInsets.zero,
                                    value: 1,
                                    groupValue: clientMeasurementViewModel.groupValueWeight,
                                    onChanged: (int? newValue) => clientMeasurementViewModel.handleWeightChangeInLBS(newValue),
                                    title: textWidget(title: "LBS", fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            ),
                            if(clientMeasurementViewModel.groupValueWeight == 0)
                              textFormFieldBorderWidget(
                                labelText: AppString.kg,
                                textEditingController: clientMeasurementViewModel.textWeightInKGController,
                                context: context,
                                fontSize: screenWidth(context) * 0.038,
                                keyboardType:  numberKeyboard,
                                inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9.,]+')),],
                                prefixWidget: Padding(
                                  padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12,left: 6),
                                  child: Image.asset(AppString.kgImg,width: 0,height: 0,),
                                ),
                              ),
                            if(clientMeasurementViewModel.groupValueWeight == 1)
                              textFormFieldBorderWidget(
                                labelText: AppString.lbs,
                                textEditingController: clientMeasurementViewModel.textWeightInLBSController,
                                context: context,
                                fontSize: screenWidth(context) * 0.038,
                                keyboardType: numberKeyboard,
                                inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9.,]+')),],
                                prefixWidget: Padding(
                                  padding: const EdgeInsets.only(right: 6, top: 12, bottom: 12,left: 6),
                                  child: Image.asset(AppString.lbsImg,width: 0,height: 0,),
                                ),
                              ),
                          ],
                        ),
                      ),
      
                      const SizedBox(height: 15),
                      ListView.builder(itemBuilder: (BuildContext context, int index){
                        return Container(
                          margin: const EdgeInsets.only(top: 8),
                          child: smartTextFields(
                            textEditingController: clientMeasurementViewModel.textEditingControllerNormalList[index],
                            text: clientMeasurementViewModel.normalList[index].fieldName == AppString.bodyMetabolicAge2 ? AppString.bodyMetabolicAge : clientMeasurementViewModel.normalList[index].fieldName!,
                            convertible: false,
                            defaultAdditionalUnit: clientMeasurementViewModel.defaultAdditionalUnit,
                            context: context,
                            prefixImg: AppString.bmiImg,
                          ),
                        );
                      },
                        itemCount: clientMeasurementViewModel.normalList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                      ),
      
                      clientMeasurementViewModel.additionalList.isEmpty ? Container() :
                      Container(
                        margin: const EdgeInsets.only(top: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.borderColor),
                          borderRadius: const BorderRadius.all(
                              Radius.circular(5.0)
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            textWidget(title: AppString.measurementUnit, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.normal),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: RadioListTile(
                                    value: 0,
                                    groupValue: clientMeasurementViewModel.groupValueAdditionalFields,
                                    onChanged: (int? newValue) => clientMeasurementViewModel.handleAdditionalFieldsChangeInCM(newValue),
                                    title: textWidget(title: AppString.cm, fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.normal),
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
                      const SizedBox(height: 15),
                      ListView.builder(itemBuilder: (BuildContext context, int index) {
                        return Container(
                          margin: const EdgeInsets.only(top: 12),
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
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 22,left: 24,right: 24),
              width: screenWidth(context),
              height: 45,
              child: clientMeasurementViewModel.isDetailsSave ? loadingWidgetMaker() :
              customElevatedButton(
                  context: context,
                  textColor: Colors.white,
                  label: AppString.updateMeasurement,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                  backgroundColor: isLightMode(context) ? AppColors.primaryLightColor : AppColors.secondaryDarkColor,
                  fontWeight: FontWeight.w600,
                  onPressed: (){
                    clientMeasurementViewModel.addUpdatedMeasurements(customerUserId: widget.customerUserID,trainerId: widget.trainerID,measurementId: widget.clientMeasurements.measurementId!,context: context);
                  }
              ),
            )
          ],
        ),
      ),
    );
   
  }
}
