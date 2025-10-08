class DailyWageDTO {
  final double days;
  final double wagePerDay;
  final List<ExtraItemDTO> allowances;
  final List<ExtraItemDTO> deductions;

  DailyWageDTO({
    required this.days,
    required this.wagePerDay,
    required this.allowances,
    required this.deductions,
  });
}

class ExtraItemDTO {
  final String title;
  final double amount;

  ExtraItemDTO({required this.title, required this.amount});
}
