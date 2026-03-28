import 'package:flutter/material.dart';

class IconTextButton extends StatelessWidget {
  final String text;
  final IconData iconData;
  final Color backgroundColor;
  final double padding;
  final Color color;
  final double size;
  final double borderRadius;
  final Function()? onTap;
  const IconTextButton({
    super.key,
    required this.borderRadius,
    required this.iconData,
    required this.text,
    required this.color,
    required this.padding,
    required this.backgroundColor,
    required this.size,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(padding),
        width: double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(color: color, fontSize: size),
            ),
            SizedBox(width: 10),
            Icon(iconData, color: color, size: size),
          ],
        ),
      ),
    );
  }
}
