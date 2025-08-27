import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';

import '../../../../utils/common_widgets.dart';

class TimerBody extends StatelessWidget {
  final List<String> time;
  final bool showSecond;
  final EdgeInsets? padding;
  const TimerBody({super.key, this.time = const [], this.showSecond = true, this.padding});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: padding ?? const EdgeInsets.all(2),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(width: 4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.primaryLightColor.withValues(alpha:.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  time.first,
                  style: timerStyle(fontSize: screenWidth(context) * .045, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.primaryLightColor.withValues(alpha:.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  time[1],
                  style: timerStyle(fontSize: screenWidth(context) * .045, fontWeight: FontWeight.w500),
                ),
              ),
              if (showSecond) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLightColor.withValues(alpha:.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    time.last,
                    style: timerStyle(fontSize: screenWidth(context) * .045, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ],
          ),
        ),
        Container(
          height: 20,
          width: 4,
          decoration: const BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.only(topRight: Radius.circular(2), bottomRight: Radius.circular(2)),
          ),
        ),
      ],
    );
  }
}
