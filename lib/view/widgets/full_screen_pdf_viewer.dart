import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../utils/common_widgets.dart';

class FullScreenPdfViewer extends StatefulWidget {
  final String pdfUrl, title;
  const FullScreenPdfViewer({super.key, required this.pdfUrl, required this.title});

  @override
  State<FullScreenPdfViewer> createState() => _FullScreenPdfViewerState();
}

class _FullScreenPdfViewerState extends State<FullScreenPdfViewer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidget(
        context: context,
        mainWidget: textWidget(title: widget.title, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
        elevation: 0,
        centerTitle: true,
        icon: Icons.arrow_back_ios_rounded,
        onPressed: () {
          navigateToPreviousScreen(context);
        },
      ),
      body: SfPdfViewer.network(widget.pdfUrl),
    );
  }
}
