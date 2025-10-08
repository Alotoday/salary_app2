import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:salary_pal/features/daily_wage/screen/daily_wage_screen.dart';
import 'package:salary_pal/features/hours_wage/screen/hourly_wage_screen.dart';
import 'package:salary_pal/features/ot_wage/screen/ot_wage_screen.dart';
import 'package:salary_pal/features/user_point/repositories/user_point_repository.dart';
import 'package:salary_pal/features/user_point/screens/point_screen.dart';
import 'package:salary_pal/services/shared_preferences/user_storage.dart';
import 'package:salary_pal/widgets/custom_container_widget.dart';
import 'package:salary_pal/widgets/header_widget.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _langCode = UserStorage.instance.getUserLanguage();
  final GlobalKey _langButtonKey = GlobalKey();
  OverlayEntry? _langMenuOverlay;

  @override
  void initState() {
    super.initState();
    _initLogic();
  }

  Future<void> _initLogic() async {
    await Future.delayed(Duration(seconds: 2));

    // Xong thì remove splash
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    final itemWidth =
        (MediaQuery.of(context).size.width - 56) /
        2; // 20 padding * 2 + 16 spacing

    return Scaffold(
      backgroundColor: const Color(0xFFF0F1F6),
      body: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  const HeaderWidget(style: HeaderStyle.style1),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _buildMenuItem(
                            width: itemWidth,
                            iconAsset: 'assets/images/ic-hourly-white.png',
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF468A), Color(0xFFEC0029)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            title: 'hourly_salary'.tr(),
                            subtitle: 'hourly_salary_description'.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HourlyWageScreen(),
                                ),
                              );
                            },
                          ),
                          _buildMenuItem(
                            width: itemWidth,
                            iconAsset: 'assets/images/ic-daily-white.png',
                            gradient: const LinearGradient(
                              colors: [Color(0xFF22E945), Color(0xFF109928)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            title: 'daily_salary'.tr(),
                            subtitle: 'daily_salary_description'.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DailyWageScreen(),
                                ),
                              );
                            },
                          ),
                          _buildMenuItem(
                            width: itemWidth,
                            iconAsset: 'assets/images/ic-ot-white.png',
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFDE37), Color(0xFFFF9500)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            title: 'overtime_salary'.tr(),
                            subtitle: 'overtime_salary_description'.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OTWageScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),

                  // Align(
                  //   alignment: Alignment.centerRight,
                  //   child: Padding(
                  //     padding: const EdgeInsets.only(right: 20),
                  //     child: CustomContainerWidget(
                  //       width: 160,
                  //       height: 50,
                  //       borderRadius: 50,
                  //       child: _buildDropdown(
                  //         {'vi': 'vietnamese'.tr(), 'en': 'english'.tr()},
                  //         _langCode,
                  //         (val) {
                  //           context.setLocale(Locale(val));
                  //           setState(() {
                  //             _langCode = val;
                  //           });
                  //           UserStorage.instance.updateUserLanguage(val);
                  //         },
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                      bottomLeft: Radius.circular(0),
                      bottomRight: Radius.circular(0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        offset: const Offset(1, -2),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            'points'.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 10),
                          GestureDetector(
                            onTap: () => showPointBottomSheet(
                              context,
                            ), // GỌI HÀM TẠI ĐÂY
                            child: Container(
                              width: 120,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/ic-point.png',
                                    width: 20,
                                    height: 20,
                                    fit: BoxFit.contain,
                                  ),
                                  const SizedBox(width: 10),
                                  ValueListenableBuilder<int>(
                                    valueListenable: UserPointRepository
                                        .instance
                                        .pointNotifier,
                                    builder: (context, point, _) {
                                      return Text(
                                        '$point',
                                        style: const TextStyle(
                                          fontFamily: 'SF Pro Text',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: -0.224,
                                          color: Colors.black,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Container(
                          height: 60,
                          width: 1,
                          color: Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      // const Spacer(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            'language'.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: 160,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: _buildDropdown(
                              {'vi': 'vietnamese'.tr(), 'en': 'english'.tr()},
                              _langCode,
                              (val) {
                                context.setLocale(Locale(val));
                                setState(() {
                                  _langCode = val;
                                });
                                UserStorage.instance.updateUserLanguage(val);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required String iconAsset,
    required Gradient gradient,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required double width,
  }) {
    return InkWell(
      onTap: onTap,
      child: CustomContainerWidget(
        width: width,
        height: 180,
        borderRadius: 24,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(10),
                child: Image.asset(
                  iconAsset,
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'SF Pro Display',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'SF Pro Display',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Color(0xFF66686C),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    Map<String, String> items,
    String selected,
    void Function(String) onChanged,
  ) {
    String flagPath = selected == 'vi'
        ? 'assets/images/VN.png'
        : 'assets/images/ENG.png';

    return GestureDetector(
      key: _langButtonKey,
      onTap: () => _showLangMenu(items, selected, onChanged),
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(
              child: Image.asset(
                flagPath,
                width: 24,
                height: 24,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),
            Text(
              items[selected] ?? '',
              style: const TextStyle(
                fontFamily: 'SF Pro Display',
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ),

            const Icon(
              Icons.arrow_drop_down_rounded,
              color: Color(0xFF66686C),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  void _showLangMenu(
    Map<String, String> items,
    String selected,
    void Function(String) onChanged,
  ) {
    final RenderBox renderBox =
        _langButtonKey.currentContext!.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);

    _langMenuOverlay = OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: _hideLangMenu,
        behavior: HitTestBehavior.translucent,
        child: Stack(
          children: [
            Positioned(
              left: offset.dx,
              bottom: MediaQuery.of(context).size.height - offset.dy + 5,
              child: Material(
                color: Colors.transparent,
                child: CustomContainerWidget(
                  width: 160,
                  height: 100,
                  borderRadius: 24,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: items.entries.map((entry) {
                      String flag = entry.key == 'vi'
                          ? 'assets/images/VN.png'
                          : 'assets/images/ENG.png';
                      return GestureDetector(
                        onTap: () {
                          _hideLangMenu();
                          onChanged(entry.key);
                        },
                        child: Container(
                          height: 50,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              ClipOval(
                                child: Image.asset(
                                  flag,
                                  width: 24,
                                  height: 24,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                entry.value,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'SF Pro Display',
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_langMenuOverlay!);
  }

  void _hideLangMenu() {
    _langMenuOverlay?.remove();
    _langMenuOverlay = null;
  }
}
