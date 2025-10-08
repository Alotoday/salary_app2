class HourlyWageDTO {
  final double hours;
  final double wagePerHour;
  final List<ExtraItemDTO> allowances;
  final List<ExtraItemDTO> deductions;

  HourlyWageDTO({
    required this.hours,
    required this.wagePerHour,
    required this.allowances,
    required this.deductions,
  });
}

class ExtraItemDTO {
  final String title;
  final double amount;

  ExtraItemDTO({required this.title, required this.amount});
}
