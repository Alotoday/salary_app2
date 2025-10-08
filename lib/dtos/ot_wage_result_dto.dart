import 'package:salary_pal/dtos/ot_wage_dto.dart';

class OTWageResultDTO {
  final double totalSalary;
  final double totalAllowance;
  final double totalDeduction;
  final OTWageDTO input;

  OTWageResultDTO({
    required this.totalSalary,
    required this.totalAllowance,
    required this.totalDeduction,
    required this.input,
  });
}
