import 'package:flutter/material.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';

import '../../../utils/app_colors.dart';
import 'normal_bottom_navigation_bar.dart';

class QRScannerScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  final bool isBackAllow;
  const QRScannerScreen({super.key, required this.customerUserId, required this.trainerId, required this.isBackAllow});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  HomeScreenViewModel viewModel = HomeScreenViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        automaticallyImplyLeading: false,
        leading: widget.isBackAllow
            ? GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.whiteColor,
                ))
            : Container(),
        title: textWidget(title: AppString.qrScanner, fontSize: screenWidth(context) * 0.04, color: AppColors.whiteColor, fontWeight: FontWeight.w600),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          _buildQrView(context, viewModel),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Image.asset(AppString.qrBorder,),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () {
                    nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                  },
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close,color: Colors.black,),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context, HomeScreenViewModel viewModel) {
    var scanArea = (MediaQuery.of(context).size.width < 400 || MediaQuery.of(context).size.height < 400) ? 250.0 : 350.0;
    return QRView(
      key: viewModel.qrKey,
      onQRViewCreated: (controller) {
        viewModel.onQRViewCreated(controller, widget.customerUserId, widget.trainerId, context);
      },
      overlay: QrScannerOverlayShape(
        borderColor: Colors.black12,
        overlayColor: Colors.black54,
        borderRadius: 10,
        borderLength: 10,
        borderWidth: 10,
        cutOutSize: scanArea,
      ),
      onPermissionSet: (ctrl, p) => viewModel.onPermissionSet(context, ctrl, p),
    );
  }
}
