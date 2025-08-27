/*
import 'package:razorpay_web/razorpay_web.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

class RazorPayPaymentService {
  RazorPayPaymentService._();

  static final _service = RazorPayPaymentService._();

  static RazorPayPaymentService get service => _service;

  final _razorpay = Razorpay();

  void initService() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onPaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onPaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onExternalWallet);
    apiData = {};
  }

  Map<String, dynamic> apiData = {};

  void openCheckout(Map<String, dynamic> options) {
    try {
      _razorpay.open(options);
    } catch (e) {
      mujjafarLog('Error: $e');
    }
  }

  void clearService() {
    _razorpay.clear();
  }

  void _onPaymentSuccess(PaymentSuccessResponse response) {
    try {
      mujjafarLog('success====> ${response.orderId} ');
      mujjafarLog('success====> ${response.signature} ');
      mujjafarLog('success====> ${response.paymentId} ');
      Map<String, dynamic> map = {"PaymentStatus": "PI", "RazorPayPaymentId": response.paymentId ?? ''};
      apiData.addEntries(map.entries);
      Loader.show(navigatorKey.currentContext!);
      CommonApiHelper.instance.makePayment(params: apiData);
    } catch (e) {
      Utils().showErrorMessage(navigatorKey.currentContext!, AppString.warning, e.toString());
    }
  }

  void _onPaymentError(PaymentFailureResponse response) {
    try {
      mujjafarLog('error====> ${response.toString()} ');
      mujjafarLog('error code ====> ${response.code} ');
      mujjafarLog('error message====> ${response.message} ');

      Loader.hide(navigatorKey.currentContext!);

      if (response.code == 2) {
        Map<String, dynamic> map = {"PaymentStatus": "FL"};
        apiData.addEntries(map.entries);
        CommonApiHelper.instance.makePayment(params: apiData, showPopUp: false);
        Utils().showErrorMessage(navigatorKey.currentContext!, AppString.warning, "Payment cancelled by user");
      } else {
        Map<String, dynamic> map = {"PaymentStatus": "FL"};
        apiData.addEntries(map.entries);
        CommonApiHelper.instance.makePayment(params: apiData, showPopUp: false);
        Utils().showErrorMessage(navigatorKey.currentContext!, AppString.warning, response.message.toString());
      }
    } catch (e) {
      Utils().showErrorMessage(navigatorKey.currentContext!, AppString.warning, e.toString());
    }
  }

  void _onExternalWallet(ExternalWalletResponse response) {
    try {
      mujjafarLog('wallet====> ${response.walletName} ');

      Map<String, dynamic> map = {"PaymentStatus": "PI", "RazorPayPaymentId": response.walletName ?? ''};
      apiData.addEntries(map.entries);
      CommonApiHelper.instance.makePayment(params: apiData);
    } catch (e) {
      Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.successMsg, e.toString());
    }
  }
}
*/
