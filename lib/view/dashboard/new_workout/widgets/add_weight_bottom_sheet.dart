
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';


class AddWeightBottomSheet extends StatefulWidget {
  const AddWeightBottomSheet({super.key});

  @override
  State<AddWeightBottomSheet> createState() => _AddWeightBottomSheetState();
}

class _AddWeightBottomSheetState extends State<AddWeightBottomSheet> {
    final controller  = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14),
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
              const SizedBox(height: 26),
              textWidget(title: AppString.bodyWeightInBottom, fontSize: screenWidth(context) * .03,fontWeight: FontWeight.w600),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12)
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                alignment: Alignment.centerLeft,
                child: CommonTextField(
                  controller: controller,
                  onChanged: (v) {},
                  textAlign: TextAlign.start,
                  hintText: AppString.enterWeight,
                ),
              ),
              SizedBox(height: screenWidth(context)*.07),
              Row(
                children: [
                  Expanded(
                      child: SquareFilledButton(
                    onTap: () {
                        Navigator.pop(context,"");
                    },
                    title: AppString.cancel,
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderColor: Colors.redAccent,
                    textColor: Colors.redAccent,
                  )),
                  const SizedBox(width: 10),
                  Expanded(
                      child: SquareFilledButton(
                          onTap: () {
                            if (controller.text.trim().isNotEmpty) {
                              Navigator.pop(context, controller.text.trim());
                            }
                          },
                          title: AppString.submit))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
