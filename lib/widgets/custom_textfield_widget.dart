import 'package:flutter/material.dart';

enum TextFieldStyle { style1, style2 }

class CustomTextFieldWidget extends StatelessWidget {
  final TextFieldStyle style;
  final String? title;
  final String placeholder;
  final String? unit;
  final TextEditingController controller;

  const CustomTextFieldWidget({
    Key? key,
    required this.style,
    this.title,
    required this.placeholder,
    this.unit,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 50,
      decoration: BoxDecoration(
        color:
            style == TextFieldStyle.style1
                ? Colors.white.withOpacity(0.8)
                : Colors.white.withOpacity(0),
        boxShadow:
            style == TextFieldStyle.style1
                ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    offset: const Offset(1, 1),
                    blurRadius: 2,
                  ),
                ]
                : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (title != null && style == TextFieldStyle.style2)
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 10),
              child: Text(
                title!,
                style: const TextStyle(
                  fontFamily: 'SF Pro Display',
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  letterSpacing: -0.224,
                  color: Colors.black,
                ),
              ),
            ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 20,
              ), // Lùi vào 20px cho style1
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: placeholder,
                  hintStyle: const TextStyle(
                    fontFamily: 'SF Pro Display',
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    letterSpacing: -0.224,
                    color: Color(0xFF66686C),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 0,
                    vertical: 15,
                  ),
                ),
              ),
            ),
          ),
          if (unit != null && unit!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Text(
                unit!,
                style: const TextStyle(
                  fontFamily: 'SF Pro Display',
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  letterSpacing: -0.224,
                  color: Colors.black,
                ),
                textAlign: TextAlign.right,
              ),
            ),
        ],
      ),
    );
  }
}
