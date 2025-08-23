import 'package:intl/intl.dart';

class DateFmt {
  static final _short = DateFormat.yMMMd();
  static String short(DateTime dt) => _short.format(dt);
}
