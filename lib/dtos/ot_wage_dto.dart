class OTWageDTO {
  final double otHours;
  final double wagePerHour;
  final double otRate;
  final List<ExtraItemDTO> allowances;
  final List<ExtraItemDTO> deductions;

  OTWageDTO({
    required this.otHours,
    required this.wagePerHour,
    required this.otRate,
    required this.allowances,
    required this.deductions,
  });
}

class ExtraItemDTO {
  final String title;
  final double amount;

  ExtraItemDTO({required this.title, required this.amount});
}
