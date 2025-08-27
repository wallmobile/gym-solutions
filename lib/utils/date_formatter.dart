import 'package:intl/intl.dart';

customizedDateFormat(
  String date,
  String inputDateFormat,
  String outputDateFormat,
) {
  String formattedDate;
  try {
    DateTime getDate = DateFormat(inputDateFormat).parse(date);
    formattedDate = DateFormat(outputDateFormat).format(getDate);
  } catch (_) {
    formattedDate = '';
  }

  return formattedDate;
}
