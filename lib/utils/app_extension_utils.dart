import 'package:intl/intl.dart';

extension StringExtension on String {
  String get capitalizeFirst {
    try {
      return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
    } catch (_) {
      return this;
    }
  }

  String get nameCase {
    try {
      return split(' ').map((element) => "${element[0].toUpperCase()}${element.substring(1).toLowerCase()}").join(' ');
    } catch (_) {
      return this;
    }
  }

  String get toRupee {
    final formatter = NumberFormat.currency(name: "INR", locale: 'en_IN', decimalDigits: 0, symbol: '₹ ');
    return formatter.format(this);
  }
}
