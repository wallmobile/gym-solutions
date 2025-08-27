import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../../utils/app_colors.dart';
import '../../utils/common_widgets.dart';

class ReadMoreHtmlText extends StatefulWidget {
  final String data;

  const ReadMoreHtmlText({super.key, required this.data});

  @override
  State<ReadMoreHtmlText> createState() => _ReadMoreHtmlTextState();
}

class _ReadMoreHtmlTextState extends State<ReadMoreHtmlText> {
  bool isExpanded = false;
  bool isSeeMore = false;

  @override
  void initState() {
    super.initState();
    if (widget.data.trim().runes.length >= 50) {
      isSeeMore = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Html(
          data: isSeeMore ? widget.data.trim().substring(0, 50) : widget.data.trim(),
          shrinkWrap: true,
          style: {
            "p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.medium, textAlign: TextAlign.start),
            "h1": Style(fontWeight: FontWeight.w500, fontSize: FontSize.medium, textAlign: TextAlign.start),
            'h5': Style(maxLines: 2, textOverflow: TextOverflow.ellipsis, textAlign: TextAlign.start),
          },
        ),
        if (isSeeMore || isExpanded)
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
                isSeeMore = !isSeeMore;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                isExpanded ? 'See less' : "See More",
                style: textStyle(color: AppColors.primaryLightColor),
              ),
            ),
          ),
      ],
    );
  }
}
