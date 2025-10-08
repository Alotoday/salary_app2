import 'package:flutter/material.dart';
import 'package:salary_pal/features/user_point/repositories/user_point_repository.dart';
import 'package:salary_pal/features/user_point/screens/point_screen.dart';
import 'custom_container_widget.dart';

enum HeaderStyle { style1, style2 }

class HeaderWidget extends StatelessWidget {
  final HeaderStyle style;
  final String? title;

  const HeaderWidget({Key? key, required this.style, this.title})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      color: const Color(0xFFF2F1F6),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Left widget (logo or back button)
          Positioned(
            left: 20,
            top: (style == HeaderStyle.style1) ? 0 : 10,
            child: style == HeaderStyle.style1
                ? Image.asset('assets/images/logo-header.png', height: 60)
                : GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: CustomContainerWidget(
                      width: 40,
                      height: 40,
                      borderRadius: 40,
                      child: const Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: Colors.black,
                        size: 16,
                      ),
                    ),
                  ),
          ),

          // Title (always centered if available)
          if (style == HeaderStyle.style2 && title != null)
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                title!,
                style: const TextStyle(
                  fontFamily: 'SF Pro Display',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.224,
                  color: Colors.black,
                ),
              ),
            ),

          // Right widget (points)
          Positioned(
            right: 20,
            top: 10,
            child: GestureDetector(
              onTap: () => showPointBottomSheet(context), // GỌI HÀM TẠI ĐÂY
              child: CustomContainerWidget(
                width: 80,
                height: 40,
                borderRadius: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/ic-point.png',
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 5),
                    ValueListenableBuilder<int>(
                      valueListenable:
                          UserPointRepository.instance.pointNotifier,
                      builder: (context, point, _) {
                        return Text(
                          '$point',
                          style: const TextStyle(
                            fontFamily: 'SF Pro Text',
                            fontSize: 14,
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
          ),
        ],
      ),
    );
  }
}
