import 'package:flutter/material.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:salary_pal/dtos/hourly_wage_result_dto.dart';
import 'package:salary_pal/utils/amount_util.dart';
import 'package:salary_pal/widgets/custom_container_widget.dart';
import 'package:salary_pal/widgets/header_widget.dart';

class HourlyWageResultScreen extends StatelessWidget {
  final HourlyWageResultDTO result;

  const HourlyWageResultScreen({Key? key, required this.result})
    : super(key: key);

  void _goHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final input = result.input;
    final totalAllowance = result.totalAllowance;
    final totalDeduction = result.totalDeduction;
    final totalSalary = result.totalSalary;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F1F6),
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            Container(
              color: const Color(0xFFF0F1F6),
              width: double.infinity,
              height: MediaQuery.of(context).size.height,
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 80.0,
              ),
              child: SingleChildScrollView(
                child: CustomContainerWidget(
                  width: double.infinity,
                  height: null,
                  borderRadius: 24,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header title inside card
                        _buildRow(
                          label: 'result'.tr(),
                          value: '',
                          unit: '',
                          isTitleBold: true,
                        ),

                        const Divider(color: Color(0xFFEDEDED)),

                        // Input summary
                        _buildRow(
                          label: '${'hours'.tr()}:',
                          value: AmountUtil.formatDisplay(input.hours, context),
                          unit: 'hour'.tr(),
                        ),
                        const Divider(color: Color(0xFFEDEDED)),
                        _buildRow(
                          label: '${'hourly_wage'.tr()}:',
                          value: AmountUtil.formatDisplay(
                            input.wagePerHour,
                            context,
                          ),
                          unit: 'unit'.tr(),
                        ),

                        const SizedBox(height: 8),
                        const Divider(color: Color(0xFFEDEDED)),

                        // Allowances list
                        _buildSectionTitle('allowance'.tr()),
                        if (input.allowances.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Text(
                              'no_allowance'.tr(),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          )
                        else
                          ...input.allowances.map(
                            (a) => Column(
                              children: [
                                _buildRow(
                                  label: '${a.title}:',
                                  value: AmountUtil.formatDisplay(
                                    a.amount,
                                    context,
                                  ),
                                  unit: 'unit'.tr(),
                                ),
                                const Divider(color: Color(0xFFEDEDED)),
                              ],
                            ),
                          ),
                        // Total allowance
                        _buildRow(
                          label: '${'total_allowance'.tr()}:',
                          value: AmountUtil.formatDisplay(
                            totalAllowance,
                            context,
                          ),
                          unit: 'unit'.tr(),
                          isBold: true,
                        ),

                        const SizedBox(height: 12),
                        const Divider(color: Color(0xFFEDEDED)),

                        // Deductions list
                        _buildSectionTitle('deduction'.tr()),
                        if (input.deductions.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Text(
                              'no_deduction'.tr(),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          )
                        else
                          ...input.deductions.map(
                            (d) => Column(
                              children: [
                                _buildRow(
                                  label: '${d.title}:',
                                  value: AmountUtil.formatDisplay(
                                    d.amount,
                                    context,
                                  ),
                                  unit: 'unit'.tr(),
                                ),
                                const Divider(color: Color(0xFFEDEDED)),
                              ],
                            ),
                          ),

                        // Total deduction
                        _buildRow(
                          label: '${'total_deduction'.tr()}:',
                          value: AmountUtil.formatDisplay(
                            totalDeduction,
                            context,
                          ),
                          unit: 'unit'.tr(),
                          isBold: true,
                        ),

                        const SizedBox(height: 16),
                        const Divider(color: Color(0xFFEDEDED)),

                        // Total salary
                        _buildRow(
                          label: '${'total_salary'.tr()}:',
                          value: AmountUtil.formatDisplay(totalSalary, context),
                          unit: 'unit'.tr(),
                          isBold: true,
                        ),

                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Header
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: HeaderWidget(
                style: HeaderStyle.style2,
                title: 'hourly_salary'.tr(),
              ),
            ),

            // Bottom home button
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 80,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () => _goHome(context),
                      child: CustomContainerWidget(
                        width: 50,
                        height: 50,
                        borderRadius: 50,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Image.asset(
                            'assets/images/ic-home.png',
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'SF Pro Display',
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildRow({
    required String label,
    required String value,
    required String unit,
    bool isBold = false,
    bool isTitleBold = false,
  }) {
    return SizedBox(
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'SF Pro Display',
                fontSize: 14,
                fontWeight: isTitleBold ? FontWeight.bold : FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 5,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'SF Pro Display',
                    fontSize: 14,
                    fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  unit,
                  style: const TextStyle(
                    fontFamily: 'SF Pro Display',
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
