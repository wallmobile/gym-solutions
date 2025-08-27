import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/filter.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';

class DaysSelectionBottomSheet extends StatefulWidget {
  final int maxDays;
  const DaysSelectionBottomSheet({super.key, required this.maxDays});

  @override
  State<DaysSelectionBottomSheet> createState() => _DaysSelectionBottomSheetState();
}

class _DaysSelectionBottomSheetState extends State<DaysSelectionBottomSheet> {
  bool showError = false;
  List<Filter> days = [
    Filter(name:AppString.monday, value:'Mon', isSelected:false),
    Filter(name:AppString.tuesday, value:'Tue', isSelected:false),
    Filter(name:AppString.wednesday, value:'Wed', isSelected:false),
    Filter(name:AppString.thursday, value:'Thu', isSelected:false),
    Filter(name:AppString.friday, value:'Fri', isSelected:false),
    Filter(name:AppString.saturday, value:'Sat', isSelected:false),
    Filter(name:AppString.sunday, value:'Sun', isSelected:false),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 3,
                width: 96,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey.shade300,
                ),
              ),
              const SizedBox(height: 14),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(text: AppString.select, style: textStyleWidget(screenWidth(context) * .03, Colors.black87, FontWeight.w600)),
                    TextSpan(text: " ${widget.maxDays} ", style: textStyleWidget(screenWidth(context) * .03, Colors.blue, FontWeight.w600)),
                    TextSpan(text: "${AppString.day}s", style: textStyleWidget(screenWidth(context) * .03, Colors.black87, FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ListView.builder(
                itemCount: days.length,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final model = days[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        model.isSelected = !model.isSelected;
                      });
                    },
                    child: Container(
                      width: double.maxFinite,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                        color: model.isSelected ? Colors.blue : Theme.of(context).scaffoldBackgroundColor,
                      ),
                      child: ListTile(
                        leading: model.isSelected ? const Icon(Icons.check_circle, color: Colors.white) : null,
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 0,
                        dense: true,
                        title: Text(model.name, style: textStyleWidget(screenWidth(context) * .025, model.isSelected ? Colors.white : Colors.black87, FontWeight.w600)),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SquareFilledButton(
                  onTap: () {
                    setState(() {
                      showError = false;
                    });
                    final totalDays = days.where((element) => element.isSelected);
                    if(totalDays.length == widget.maxDays){
                    Navigator.pop(context,days.where((element) => element.isSelected,).map((e) => e.value,).join(','));
                    }else{
                      setState(() {
                        showError = true;
                      });
                    }
                  },
                  title: AppString.submit,
                ),
              ),
              if(showError)...[
                const SizedBox(height: 10),
                textWidget(title: '${AppString.pleaseSelect} ${widget.maxDays} ${AppString.days}', fontSize: screenWidth(context)*.03,color: Colors.redAccent),
              ],
              const SizedBox(height: 14),
              TextButton(
                onPressed: () {
                  Navigator.pop(context,"");
                },
                style: TextButton.styleFrom(
                  surfaceTintColor: Colors.blue,
                  overlayColor: Colors.blue,
                ),
                child: Text(
                  AppString.cancel,
                  style: textStyleWidget(screenWidth(context) * .03, Colors.redAccent, FontWeight.w500).copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
