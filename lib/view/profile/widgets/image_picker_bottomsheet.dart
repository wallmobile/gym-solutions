import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';

import '../../../utils/app_colors.dart';


Future<void> showImagePickerBottomSheet(BuildContext context) async {
  if (PlatformUtils.isWeb) {
    (await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'jpg',
        'png',
      ],
      allowMultiple: false,
      onFileLoading: (FilePickerStatus status) => debugPrint("Selected File Status: $status"),
    ))
        ?.files
        .first;
  }else{
    showModalBottomSheet(
      context: context,
      barrierColor: AppColors.instance.shadowColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16))),
      isScrollControlled: true,
      builder: (context) {
        return const ImagePickerBottomsheet();
      },
    );
  }
}

class ImagePickerBottomsheet extends StatefulWidget {
  const ImagePickerBottomsheet({super.key});

  @override
  State<ImagePickerBottomsheet> createState() => _ImagePickerBottomsheetState();
}

class _ImagePickerBottomsheetState extends State<ImagePickerBottomsheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, top: 16, right: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 4,
            width: 70,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: AppColors.instance.shadowColor
            ),
          ),
          const SizedBox(height: 16),
          textWidget(title: AppString.chooseImage , fontSize: 16, fontWeight: FontWeight.w600),
          const SizedBox(height: 4),
          const Divider(),
          const SizedBox(height: 14),
          Row(
            children: [
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primaryLightColor)
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.photo_outlined, color: AppColors.primaryLightColor,size: 30,),
                      const SizedBox(height: 4),
                      Text(
                        AppString.gallery,
                        style: textStyle(color: AppColors.primaryLightColor),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.primaryLightColor)
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.camera_alt_outlined, color: AppColors.primaryLightColor,size: 30,),
                      const SizedBox(height: 4),
                      Text(
                        AppString.camera,
                        style: textStyle(color: AppColors.primaryLightColor),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          SizedBox(height: screenWidth(context)*.08,),
        ],
      ),
    );
  }
}
