import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';

import '../../../../utils/common_widgets.dart';

class EditDeletePopupMenu extends StatelessWidget {
  final void Function() onEdit;
  final void Function()? onDelete;

  const EditDeletePopupMenu({
    super.key,
    required this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'edit',
          child: Text('Edit', style: textStyle()),
        ),
        if (onDelete != null)
          PopupMenuItem(
            value: 'delete',
            child: Text('Delete', style: textStyle(color: Colors.redAccent)),
          ),
      ],
      onSelected: (value) {
        if (value == 'edit') {
          onEdit.call();
        }
        if (value == 'delete' && onDelete != null) {
          onDelete?.call();
        }
      },
      child: Icon(Icons.more_vert_rounded, color: AppColors.instance.antiScaffoldColor, size: 24),
    );
  }
}
