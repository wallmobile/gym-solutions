import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:collection/collection.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/widgets/video_player_widget.dart';
import 'package:strong_kiddo/view/widgets/youtube_video_player.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../model/dashboard/new_workout/previous_exercise_details.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';

class PushUpTile extends StatelessWidget {
  final String imageUrl;
  final String subtitle;
  final String? title;
  final String subtitleTag;
  final Widget? icon;
  final double spreadRadius;
  final double blurRadius;
  final Color? checkColor;
  final void Function()? onTap;

  const PushUpTile({super.key, required this.subtitle, this.subtitleTag = '', this.title, this.icon, this.spreadRadius = 1, this.blurRadius = 4, this.onTap, this.imageUrl = AppString.pushUpPng, this.checkColor});

  @override
  Widget build(BuildContext context) {
    return ShadowContainer(
      spreadRadius: 1,
      blurRadius: 4,
      child: ListTile(
        onTap: onTap ?? () {},
        leading: ImageTile(image: imageUrl),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        dense: true,
        title: title != null && title!.isEmpty
            ? null
            : textWidget(
                title: title ?? AppString.pushUps,
                fontSize: screenWidth(context) * 0.03,
                fontWeight: FontWeight.w600,
              ),
        subtitle: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              decoration: BoxDecoration(color: AppColors.instance.shadowColor.withValues(alpha: .1), borderRadius: BorderRadius.circular(2)),
              child: textWidget(title: subtitleTag, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w500, color: AppColors.instance.antiScaffoldColor),
            ),
            const SizedBox(width: 6),
            textWidget(title: subtitle, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w400)
          ],
        ),
        trailing: icon ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
      ),
    );
  }
}

class ExerciseTile extends StatelessWidget {
  final String imageUrl;
  final String subtitle;
  final String? title;
  final String subtitleTag;
  final Widget? icon;
  final bool isFavorite;
  final bool isMyExercise;
  final bool isTrainer;
  final double spreadRadius;
  final double blurRadius;
  final Color? checkColor;
  final void Function()? onTap;
  final void Function()? onFavoriote;

  const ExerciseTile({
    super.key,
    required this.subtitle,
    this.subtitleTag = '',
    this.title,
    this.icon,
    this.spreadRadius = 1,
    this.blurRadius = 4,
    this.onTap,
    this.imageUrl = AppString.pushUpPng,
    this.checkColor,
    required this.isFavorite,
    required this.isMyExercise,
    required this.isTrainer,
    this.onFavoriote,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowContainer(
      spreadRadius: 1,
      blurRadius: 4,
      child: ListTile(
        onTap: onTap ?? () {},
        leading: ImageTile(image: imageUrl),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        dense: true,
        title: title != null && title!.isEmpty ? null : textWidget(title: title ?? AppString.pushUps, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w600),
        subtitle: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              decoration: BoxDecoration(color: AppColors.instance.shadowColor.withValues(alpha: .1), borderRadius: BorderRadius.circular(2)),
              child: textWidget(title: subtitleTag, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w500, color: AppColors.instance.antiScaffoldColor),
            ),
            const SizedBox(width: 6),
            if (isMyExercise && !isTrainer) textWidget(title: AppString.myExercise, fontSize: screenWidth(context) * 0.024, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
            if (isTrainer && !isMyExercise) textWidget(title: AppString.addedByTrainer, fontSize: screenWidth(context) * 0.024, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: onFavoriote ?? () {},
              child: Icon(isFavorite ? Icons.favorite_outlined : Icons.favorite_border_outlined, size: 24, color: AppColors.redCherry),
            ),
            SizedBox(width: screenWidth(context) * .025),
            icon ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
          ],
        ),
      ),
    );
  }
}

class ImageTile extends StatelessWidget {
  String image;
  final double height;
  final double width;
  final BoxFit fit;

  ImageTile({super.key, required this.image, this.height = 46, this.width = 46, this.fit = BoxFit.fitWidth});

  @override
  Widget build(BuildContext context) {
    image = image.trim();
    if (image.contains('http') && image.contains('.svg')) {
      return SizedBox(
        height: height,
        width: width,
        child: SvgPicture.network(
          image,
          fit: fit,
          height: height,
          width: width,
          placeholderBuilder: (context) => Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.white,
            child: Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
              ),
            ),
          ),
          errorBuilder: (context, url, error) => Image.asset(AppString.noImageFound, height: 125),
        ),
      );
    } else if (image.endsWith('.svg') || image.contains('.svg')) {
      return SvgPicture.asset(
        image,
        height: height,
        width: width,
        fit: fit,
      );
    } else if (image.endsWith('.gif')) {
      return Image.network(
        image,
        height: height,
        width: width,
        errorBuilder: (context, error, stackTrace) => Image.asset(
          AppString.noImageFound,
          height: 125,
          width: width,
        ),
        fit: fit,
      );
    } else if (image.contains('.jpg') || image.endsWith('.jpeg') || image.endsWith('.png')) {
      return CachedNetworkImage(
        imageUrl: image,
        fit: fit,
        height: height,
        width: width,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.white,
          child: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.shade300,
            ),
          ),
        ),
        errorWidget: (context, url, error) {
          print("IMG ERROR ${error}");
          return Image.asset(AppString.noImageFound, height: 125);
        },
      );
    } else if (image.contains('.mp4') || image.endsWith('.mov')) {
      return SizedBox(
        height: height,
        width: width,
        child: VideoPlayerWidget(videoUrl: image, height: height, width: width),
      );
    } else if (Utils.validateYouTubeVideoURL(url: image)) {
      return SizedBox(
        height: height,
        width: width,
        child: YoutubeVideoPlayer(videoUrl: image, width: width, height: height),
      );
    } else if (image.isNotEmpty) {
      return Image.network(
        image,
        height: height,
        width: width,
        errorBuilder: (context, error, stackTrace) => Image.asset(
          AppString.noImageFound,
          height: height,
          width: width,
        ),
        fit: fit,
      );
    } else {
      return Image.asset(
        AppString.noImageFound,
        height: height,
        width: width,
      );
    }
  }
}

class SetTile extends StatefulWidget {
  final WorkoutSet workoutSet;
  final PreviousExerciseDetails prev;
  final String setType;
  final bool isLast;

  const SetTile({super.key, required this.workoutSet, required this.setType, required this.isLast, required this.prev});

  @override
  State<SetTile> createState() => _SetTileState();
}

class _SetTileState extends State<SetTile> {
  Unit? poundageUnit;
  Unit? timeUnit;
  Unit? distanceUnit;

  @override
  void initState() {
    super.initState();
    poundageUnit = widget.prev.poundageUnits.firstWhereOrNull((element) => element.unitValue.toLowerCase() == widget.workoutSet.poundageUnit.toLowerCase());
    timeUnit = widget.prev.timeUnits.firstWhereOrNull((element) => element.unitValue.toLowerCase() == widget.workoutSet.timeUnit.toLowerCase());
    distanceUnit = widget.prev.distanceUnits.firstWhereOrNull((element) => element.unitValue.toLowerCase() == widget.workoutSet.distanceUnits.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (widget.setType == '1') ...[
          /// Reps Poundage
          Expanded(
            child: Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.reps,
                      onChanged: (value) {
                        widget.workoutSet.reps = value;
                        if (widget.workoutSet.reps.trim().isNotEmpty && widget.workoutSet.poundage.trim().isNotEmpty && (int.tryParse(widget.workoutSet.reps.trim()) ?? -1) > 0 && (double.tryParse(widget.workoutSet.poundage.trim()) ?? -1) >= 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  textWidget(title: AppString.reps, fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.primaryLightColor),
                  const SizedBox(width: 6),
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            child: textWidget(title: AppString.x, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.poundage,
                      autofocus: widget.isLast,
                      onChanged: (value) {
                        widget.workoutSet.poundage = value;
                        if (widget.workoutSet.reps.trim().isNotEmpty && widget.workoutSet.poundage.trim().isNotEmpty && (double.tryParse(widget.workoutSet.poundage.trim()) ?? -1) >= 0 && (int.tryParse(widget.workoutSet.reps.trim()) ?? -1) > 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: DropdownButton<Unit>(
                      style: textStyle(color: AppColors.primaryLightColor),
                      isDense: true,
                      iconSize: 18,
                      icon: Icon(Icons.keyboard_arrow_down),
                      iconEnabledColor: AppColors.primaryLightColor,
                      isExpanded: true,
                      hint: Text(
                        AppString.select,
                        style: textStyle(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth(context) * .025,
                        ),
                      ),
                      dropdownColor: Theme.of(context).cardColor,
                      value: poundageUnit,
                      items: widget.prev.poundageUnits.map<DropdownMenuItem<Unit>>((value) {
                        return DropdownMenuItem<Unit>(
                          value: value,
                          child: Text(
                            value.unitName,
                            style: textStyle(fontSize: screenWidth(context) * .03, color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      underline: const SizedBox.shrink(),
                      focusColor: Colors.transparent,
                      onChanged: (newValue) {
                        setState(() {
                          poundageUnit = newValue;
                          widget.workoutSet.poundageUnit = newValue?.unitValue ?? "kg";
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
        if (widget.setType == '2') ...[
          ///Time distance calories
          Expanded(
            child: Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.time,
                      onChanged: (value) {
                        widget.workoutSet.time = value;
                        if (widget.workoutSet.time.trim().isNotEmpty && (double.tryParse(widget.workoutSet.time.trim()) ?? 0) > 0 && (double.tryParse(widget.workoutSet.time.trim()) ?? 0) > 0 && (double.tryParse(widget.workoutSet.calories.trim()) ?? 0) > 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: DropdownButton<Unit>(
                      style: textStyle(color: AppColors.primaryLightColor),
                      isDense: true,
                      iconSize: 18,
                      icon: Icon(Icons.keyboard_arrow_down),
                      iconEnabledColor: AppColors.primaryLightColor,
                      isExpanded: true,
                      hint: Text(
                        AppString.select,
                        style: textStyle(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth(context) * .025,
                        ),
                      ),
                      dropdownColor: Theme.of(context).cardColor,
                      value: timeUnit,
                      items: widget.prev.timeUnits.map<DropdownMenuItem<Unit>>((value) {
                        return DropdownMenuItem<Unit>(
                          value: value,
                          child: Text(
                            value.unitName,
                            style: textStyle(fontSize: screenWidth(context) * .03, color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      underline: const SizedBox.shrink(),
                      focusColor: Colors.transparent,
                      onChanged: (newValue) {
                        setState(() {
                          timeUnit = newValue;
                          widget.workoutSet.timeUnit = newValue?.unitValue ?? "mins";
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            child: textWidget(title: AppString.x, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.distance,
                      onChanged: (value) {
                        widget.workoutSet.distance = value;
                        if (widget.workoutSet.distance.trim().isNotEmpty && (double.tryParse(widget.workoutSet.distance.trim()) ?? 0) > 0 && (double.tryParse(widget.workoutSet.time.trim()) ?? 0) > 0 && (double.tryParse(widget.workoutSet.calories.trim()) ?? 0) > 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: DropdownButton<Unit>(
                      style: textStyle(color: AppColors.primaryLightColor),
                      isDense: true,
                      iconSize: 18,
                      icon: Icon(Icons.keyboard_arrow_down),
                      iconEnabledColor: AppColors.primaryLightColor,
                      isExpanded: true,
                      hint: Text(
                        AppString.select,
                        style: textStyle(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth(context) * .025,
                        ),
                      ),
                      dropdownColor: Theme.of(context).cardColor,
                      value: distanceUnit,
                      items: widget.prev.distanceUnits.map<DropdownMenuItem<Unit>>((value) {
                        return DropdownMenuItem<Unit>(
                          value: value,
                          child: Text(
                            value.unitName,
                            style: textStyle(fontSize: screenWidth(context) * .03, color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      underline: const SizedBox.shrink(),
                      focusColor: Colors.transparent,
                      onChanged: (newValue) {
                        setState(() {
                          distanceUnit = newValue;
                          widget.workoutSet.distanceUnits = newValue?.unitValue ?? "km";
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            child: textWidget(title: AppString.x, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 0),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.calories,
                      autofocus: widget.isLast,
                      onChanged: (value) {
                        widget.workoutSet.calories = value;
                        if (widget.workoutSet.calories.trim().isNotEmpty && (double.tryParse(widget.workoutSet.calories.trim()) ?? 0) > 0 && (double.tryParse(widget.workoutSet.distance.trim()) ?? 0) > 0 && (double.tryParse(widget.workoutSet.time.trim()) ?? 0) > 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  textWidget(title: AppString.kcal, fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w500, color: AppColors.primaryLightColor),
                  const SizedBox(width: 6),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
        if (widget.setType == '3') ...[
          ///Reps
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.reps,
                      autofocus: widget.isLast,
                      onChanged: (value) {
                        widget.workoutSet.reps = value;
                        if (widget.workoutSet.reps.trim().isNotEmpty && (int.tryParse(widget.workoutSet.reps.trim()) ?? 0) > 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  textWidget(title: AppString.reps, fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.primaryLightColor),
                  const SizedBox(width: 10),
                ],
              ),
            ),
          ),
        ],
        if (widget.setType == '4') ...[
          /// Time
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Row(
                children: [
                  Expanded(
                    child: CommonTextField(
                      initialValue: widget.workoutSet.time,
                      autofocus: widget.isLast,
                      onChanged: (value) {
                        widget.workoutSet.time = value;
                        if (widget.workoutSet.time.trim().isNotEmpty && (double.tryParse(widget.workoutSet.time.trim()) ?? 0) > 0) {
                          widget.workoutSet.isValid = true;
                        } else {
                          widget.workoutSet.isValid = false;
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: DropdownButton<Unit>(
                      style: textStyle(color: AppColors.primaryLightColor),
                      isDense: true,
                      iconSize: 18,
                      icon: Icon(Icons.keyboard_arrow_down),
                      iconEnabledColor: AppColors.primaryLightColor,
                      isExpanded: true,
                      hint: Text(
                        AppString.select,
                        style: textStyle(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth(context) * .025,
                        ),
                      ),
                      dropdownColor: Theme.of(context).cardColor,
                      value: timeUnit,
                      items: widget.prev.timeUnits.map<DropdownMenuItem<Unit>>((value) {
                        return DropdownMenuItem<Unit>(
                          value: value,
                          child: Text(
                            value.unitName,
                            style: textStyle(fontSize: screenWidth(context) * .03, color: AppColors.secondaryColor),
                          ),
                        );
                      }).toList(),
                      underline: const SizedBox.shrink(),
                      focusColor: Colors.transparent,
                      onChanged: (newValue) {
                        setState(() {
                          timeUnit = newValue;
                          widget.workoutSet.timeUnit = newValue?.unitValue ?? "mins";
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class CommonTextField extends StatefulWidget {
  final TextEditingController? controller;
  final void Function(String) onChanged;
  final String hintText;
  final String? initialValue;
  final TextAlign textAlign;
  final bool autofocus;

  const CommonTextField({
    super.key,
    this.controller,
    required this.onChanged,
    this.hintText = "0",
    this.initialValue,
    this.autofocus = false,
    this.textAlign = TextAlign.center,
  });

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: numberKeyboard,
      autocorrect: true,
      initialValue: widget.initialValue,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ],
      autofillHints: const ['10', "20", "30"],
      textAlign: widget.textAlign,
      cursorColor: AppColors.instance.antiScaffoldColor,
      style: textStyleWidget(screenWidth(context) * .025, AppColors.instance.textColor, FontWeight.w500),
      decoration: InputDecoration(
        hintText: widget.hintText,
        border: InputBorder.none,
        hintStyle: textStyleWidget(screenWidth(context) * .025, Colors.grey, FontWeight.w400),
        disabledBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        isDense: true,
      ),
      onChanged: widget.onChanged,
    );
  }
}


TooltipBehavior get tooltipBehavior => TooltipBehavior(enable: true, color: AppColors.instance.scaffoldBack, textStyle: textStyle());

TextInputType get numberKeyboard => kIsWeb ? TextInputType.number : Platform.isIOS ? TextInputType.numberWithOptions(signed: true, decimal: true) : TextInputType.number;
