import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppColors {
  static const income = Color(0xFF2E7D32); // Green
  static const expense = Color(0xFFC62828); // Red
}

class Fmt {
  static final _currency =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  static final _date = DateFormat('dd MMM yyyy', 'id_ID');

  static String money(double v) => _currency.format(v);
  static String date(DateTime d) => _date.format(d);
}
