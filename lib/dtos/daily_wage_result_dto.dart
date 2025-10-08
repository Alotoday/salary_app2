import 'package:salary_pal/dtos/daily_wage_dto.dart';

class DailyWageResultDTO {
  final double totalSalary;
  final double totalAllowance;
  final double totalDeduction;
  final DailyWageDTO input;

  DailyWageResultDTO({
    required this.totalSalary,
    required this.totalAllowance,
    required this.totalDeduction,
    required this.input,
  });
}
