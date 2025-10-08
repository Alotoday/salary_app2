import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class AmountUtil {
  static final NumberFormat _formatter = NumberFormat('#,###', 'en_US');

  /// Format số tiền, ví dụ: 100000 -> 100,000
  static String format(double amount) {
    return _formatter.format(amount);
  }

  /// Format số khi hiển thị kết quả (chấp nhận phần thập phân nếu có)
  static String formatDisplay(double amount, BuildContext context) {
    final isVietnamese = context.locale.languageCode == 'vi';

    final formatter =
        isVietnamese
            ? NumberFormat('#,###', 'en_US')
            : NumberFormat('#,##0.##', 'en_US'); // giữ phần .xx nếu có

    return formatter.format(amount);
  }

  /// Kiểm tra một chuỗi có phải là số hợp lệ hay không
  static bool isNumeric(String input) {
    return double.tryParse(input.replaceAll(',', '')) != null;
  }

  /// Parse chuỗi số (có thể có dấu `,`) sang double an toàn
  static double? parseAmount(String input) {
    return double.tryParse(input.replaceAll(',', ''));
  }
}
