import 'package:salary_pal/dtos/hourly_wage_dto.dart';

class HourlyWageResultDTO {
  final double totalSalary;
  final double totalAllowance;
  final double totalDeduction;
  final HourlyWageDTO input;

  HourlyWageResultDTO({
    required this.totalSalary,
    required this.totalAllowance,
    required this.totalDeduction,
    required this.input,
  });
}
