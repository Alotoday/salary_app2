import 'package:flutter/material.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:salary_pal/dtos/hourly_wage_dto.dart';
import 'package:salary_pal/dtos/hourly_wage_result_dto.dart';
import 'package:salary_pal/features/hours_wage/screen/hourly_wage_result_screen.dart';
import 'package:salary_pal/features/user_point/repositories/user_point_repository.dart';
import 'package:salary_pal/utils/amount_util.dart';
import 'package:salary_pal/widgets/button_ads_widget.dart';
import 'package:salary_pal/widgets/custom_container_widget.dart';
import 'package:salary_pal/widgets/custom_textfield_widget.dart';
import 'package:salary_pal/widgets/header_widget.dart';

class HourlyWageScreen extends StatefulWidget {
  const HourlyWageScreen({super.key});

  @override
  State<HourlyWageScreen> createState() => _HourlyWageScreenState();
}

class _HourlyWageScreenState extends State<HourlyWageScreen> {
  // Basic fields
  final TextEditingController hoursController = TextEditingController();
  String? hoursError;

  final TextEditingController wagePerHourController = TextEditingController();
  String? wagePerHourError;

  // Dynamic lists for allowances and deductions
  // Each element is a map with 'title' and 'amount' controllers (same pattern as your original class)
  final List<Map<String, TextEditingController>> allowanceControllers = [
    {'title': TextEditingController(), 'amount': TextEditingController()},
  ];
  final List<String?> allowanceAmountErrors = [null];

  final List<Map<String, TextEditingController>> deductionControllers = [
    {'title': TextEditingController(), 'amount': TextEditingController()},
  ];
  final List<String?> deductionAmountErrors = [null];

  @override
  void initState() {
    super.initState();

    // Add formatting listeners
    hoursController.addListener(_formatNumericInput);
    wagePerHourController.addListener(_formatNumericInput);
    for (var c in allowanceControllers) {
      c['amount']!.addListener(_formatNumericInput);
    }
    for (var c in deductionControllers) {
      c['amount']!.addListener(_formatNumericInput);
    }
  }

  void _formatNumericInput() {
    final controllersToFormat = <TextEditingController>[
      hoursController,
      wagePerHourController,
      ...allowanceControllers.map((c) => c['amount']!).toList(),
      ...deductionControllers.map((c) => c['amount']!).toList(),
    ];

    for (var controller in controllersToFormat) {
      final raw = controller.text.replaceAll(',', '').trim();
      if (raw.isEmpty) continue;
      final parsed = double.tryParse(raw);
      if (parsed != null) {
        final formatted = AmountUtil.format(parsed);
        if (controller.text != formatted) {
          controller.value = TextEditingValue(
            text: formatted,
            selection: TextSelection.collapsed(offset: formatted.length),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    hoursController.removeListener(_formatNumericInput);
    wagePerHourController.removeListener(_formatNumericInput);
    hoursController.dispose();
    wagePerHourController.dispose();

    for (var c in allowanceControllers) {
      c['title']!.dispose();
      c['amount']!.removeListener(_formatNumericInput);
      c['amount']!.dispose();
    }
    for (var c in deductionControllers) {
      c['title']!.dispose();
      c['amount']!.removeListener(_formatNumericInput);
      c['amount']!.dispose();
    }

    super.dispose();
  }

  // Allowance list handlers
  void addAllowanceField() {
    setState(() {
      final newControllers = {
        'title': TextEditingController(),
        'amount': TextEditingController(),
      };
      newControllers['amount']!.addListener(_formatNumericInput);
      allowanceControllers.add(newControllers);
      allowanceAmountErrors.add(null);
    });
  }

  void removeAllowanceField(int index) {
    if (allowanceControllers.length <= 1)
      return; // Không cho xóa nếu chỉ còn 1 item
    setState(() {
      allowanceControllers[index]['title']!.dispose();
      allowanceControllers[index]['amount']!.removeListener(
        _formatNumericInput,
      );
      allowanceControllers[index]['amount']!.dispose();
      allowanceControllers.removeAt(index);
      allowanceAmountErrors.removeAt(index);
    });
  }

  // Deduction list handlers
  void addDeductionField() {
    setState(() {
      final newControllers = {
        'title': TextEditingController(),
        'amount': TextEditingController(),
      };
      newControllers['amount']!.addListener(_formatNumericInput);
      deductionControllers.add(newControllers);
      deductionAmountErrors.add(null);
    });
  }

  void removeDeductionField(int index) {
    if (deductionControllers.length <= 1)
      return; // Không cho xóa nếu chỉ còn 1 item
    setState(() {
      deductionControllers[index]['title']!.dispose();
      deductionControllers[index]['amount']!.removeListener(
        _formatNumericInput,
      );
      deductionControllers[index]['amount']!.dispose();
      deductionControllers.removeAt(index);
      deductionAmountErrors.removeAt(index);
    });
  }

  Future<void> calculate() async {
    setState(() {
      hoursError = null;
      wagePerHourError = null;
      for (int i = 0; i < allowanceAmountErrors.length; i++) {
        allowanceAmountErrors[i] = null;
      }
      for (int i = 0; i < deductionAmountErrors.length; i++) {
        deductionAmountErrors[i] = null;
      }
    });

    final locale = context.locale.languageCode;

    // hours (có thể là float)
    final rawHours = hoursController.text.trim();
    final parsedHours = AmountUtil.parseAmount(rawHours);
    final hours = parsedHours;
    if (hours == null || hours <= 0) {
      setState(() {
        hoursError = 'please_enter_valid_hours'.tr();
      });
      return;
    }

    // wage per hour (VND)
    final rawWage = wagePerHourController.text.trim();
    final parsedWage = AmountUtil.parseAmount(rawWage);
    final wagePerHour = locale == 'vi'
        ? parsedWage?.floorToDouble()
        : parsedWage;
    if (wagePerHour == null || wagePerHour < 0) {
      setState(() {
        wagePerHourError = 'please_enter_valid_hourly_wage'.tr();
      });
      return;
    }

    bool hasError = false;

    // allowances
    final List<ExtraItemDTO> allowances = [];
    for (int i = 0; i < allowanceControllers.length; i++) {
      final title = allowanceControllers[i]['title']!.text.trim();
      final rawAmount = allowanceControllers[i]['amount']!.text.trim();

      if (rawAmount.isEmpty) {
        // Nếu trống thì bỏ qua
        continue;
      }

      final parsedAmount = AmountUtil.parseAmount(rawAmount);
      final amount = locale == 'vi'
          ? parsedAmount?.floorToDouble()
          : parsedAmount;

      if (amount == null) {
        setState(() {
          allowanceAmountErrors[i] = 'invalid_amount'.tr();
        });
        hasError = true;
      } else {
        allowances.add(
          ExtraItemDTO(
            title: title.isEmpty ? 'allowance'.tr() : title,
            amount: amount,
          ),
        );
      }
    }

    // deductions
    final List<ExtraItemDTO> deductions = [];
    for (int i = 0; i < deductionControllers.length; i++) {
      final title = deductionControllers[i]['title']!.text.trim();
      final rawAmount = deductionControllers[i]['amount']!.text.trim();

      if (rawAmount.isEmpty) {
        // Nếu trống thì bỏ qua
        continue;
      }

      final parsedAmount = AmountUtil.parseAmount(rawAmount);
      final amount = locale == 'vi'
          ? parsedAmount?.floorToDouble()
          : parsedAmount;

      if (amount == null) {
        setState(() {
          deductionAmountErrors[i] = 'invalid_amount'.tr();
        });
        hasError = true;
      } else {
        deductions.add(
          ExtraItemDTO(
            title: title.isEmpty ? 'deduction'.tr() : title,
            amount: amount,
          ),
        );
      }
    }

    if (hasError) return;

    final totalAllowance = allowances.fold<double>(0, (s, e) => s + e.amount);
    final totalDeduction = deductions.fold<double>(0, (s, e) => s + e.amount);

    final totalSalary = (hours * wagePerHour) + totalAllowance - totalDeduction;

    final inputDto = HourlyWageDTO(
      hours: hours,
      wagePerHour: wagePerHour,
      allowances: allowances,
      deductions: deductions,
    );

    final result = HourlyWageResultDTO(
      totalSalary: totalSalary,
      totalAllowance: totalAllowance,
      totalDeduction: totalDeduction,
      input: inputDto,
    );

    await UserPointRepository.instance.subtractPoint(1);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => HourlyWageResultScreen(result: result)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F1F6),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderWidget(
              style: HeaderStyle.style2,
              title: 'hourly_salary'.tr(),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // Hours
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        '${'working_hours'.tr()}*',
                        style: const TextStyle(
                          fontFamily: 'SF Pro Display',
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextFieldWidget(
                            style: TextFieldStyle.style1,
                            placeholder: 'enter_hours'.tr(),
                            unit: 'hour'.tr(),
                            controller: hoursController,
                          ),
                          if (hoursError != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 5),
                              child: Text(
                                hoursError!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Wage per hour
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        '${'hourly_wage'.tr()}*',
                        style: const TextStyle(
                          fontFamily: 'SF Pro Display',
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextFieldWidget(
                            style: TextFieldStyle.style1,
                            placeholder: 'enter_hourly_wage'.tr(),
                            unit: 'unit'.tr(),
                            controller: wagePerHourController,
                          ),
                          if (wagePerHourError != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 5),
                              child: Text(
                                wagePerHourError!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Allowances list
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'allowance'.tr(),
                        style: const TextStyle(
                          fontFamily: 'SF Pro Display',
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...allowanceControllers.asMap().entries.map((entry) {
                      final index = entry.key;
                      final controllers = entry.value;
                      return Column(
                        children: [
                          _buildExtraWidget(
                            controllers,
                            index,
                            allowanceAmountErrors[index],
                            isAllowance: true,
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    }).toList(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: GestureDetector(
                        onTap: addAllowanceField,
                        child: Row(
                          children: [
                            CustomContainerWidget(
                              width: 160,
                              height: 40,
                              borderRadius: 20,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_rounded,
                                    size: 16,
                                    color: Color(0xFF1F72F3),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'add_allowance'.tr(),
                                    style: TextStyle(
                                      fontFamily: 'SF Pro Display',
                                      fontSize: 14,
                                      color: Color(0xFF1F72F3),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Deductions list
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'deduction'.tr(),
                        style: const TextStyle(
                          fontFamily: 'SF Pro Display',
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...deductionControllers.asMap().entries.map((entry) {
                      final index = entry.key;
                      final controllers = entry.value;
                      return Column(
                        children: [
                          _buildExtraWidget(
                            controllers,
                            index,
                            deductionAmountErrors[index],
                            isAllowance: false,
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    }).toList(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: GestureDetector(
                        onTap: addDeductionField,
                        child: Row(
                          children: [
                            CustomContainerWidget(
                              width: 160,
                              height: 40,
                              borderRadius: 20,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_rounded,
                                    size: 16,
                                    color: Color(0xFF1F72F3),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'add_deduction'.tr(),
                                    style: TextStyle(
                                      fontFamily: 'SF Pro Display',
                                      fontSize: 14,
                                      color: Color(0xFF1F72F3),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            // Button (giữ ButtonAdsWidget giống flow hiện có)
            ButtonAdsWidget(
              onCaculate: () async {
                await calculate();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExtraWidget(
    Map<String, TextEditingController> controllers,
    int index,
    String? amountError, {
    required bool isAllowance,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomContainerWidget(
            width: MediaQuery.of(context).size.width,
            height: null,
            borderRadius: 24,
            child: Column(
              children: [
                CustomTextFieldWidget(
                  style: TextFieldStyle.style2,
                  title: '${'title'.tr()}:',
                  placeholder: 'enter_description'.tr(),
                  controller: controllers['title']!,
                ),
                _buildDivider(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextFieldWidget(
                      style: TextFieldStyle.style2,
                      title: '${'amount'.tr()}:',
                      placeholder: 'enter_amount'.tr(),
                      unit: 'unit'.tr(),
                      controller: controllers['amount']!,
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (amountError != null)
            Positioned(
              bottom: -20,
              child: Padding(
                padding: const EdgeInsets.only(top: 5, left: 10),
                child: Text(
                  amountError,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            ),

          // Remove button (nút -), chỉ hiện khi list >= 2
          if ((isAllowance && allowanceControllers.length >= 2) ||
              (!isAllowance && deductionControllers.length >= 2))
            Positioned(
              top: -10,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  if (isAllowance) {
                    removeAllowanceField(index);
                  } else {
                    removeDeductionField(index);
                  }
                },
                child: CustomContainerWidget(
                  width: 24,
                  height: 24,
                  borderRadius: 12,
                  background: const Color(0xFFEC0029),
                  child: const Center(
                    child: Icon(
                      Icons.remove_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: Color(0xFFEDEDED)),
    );
  }
}
