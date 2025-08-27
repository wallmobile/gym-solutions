import 'package:flutter/material.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';

class NoteWidget extends StatelessWidget {
  final Color color;
  final VoidCallback onClose;
  const NoteWidget({super.key, required this.color, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: color.withValues(alpha:.01),
        border: Border.all(color: color.withValues(alpha:.2)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            trailing: GestureDetector(
              onTap: () {
                onClose.call();
              },
              child: Icon(Icons.close, color: color, size: 24),
            ),
            leading: textWidget(title: AppString.note.replaceAll(':',''), fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w700,color: color),
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.circle, color: color.withValues(alpha:.5), size: 24),
            title: textWidget(title: AppString.lightShade, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.check_circle, color: color, size: 24),
            title: textWidget(title: AppString.darkShade, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.circle, color: Colors.grey.shade200, size: 24),
            title: textWidget(title: AppString.pendingShade, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
