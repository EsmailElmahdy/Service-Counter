import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

class TimeFormatDisplay extends StatelessWidget {
  const TimeFormatDisplay({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final direction = isArabic ? TextDirection.rtl : TextDirection.ltr;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 9.f(context),
            color: Colors.white54,
            letterSpacing: 1,
          ),
        ),
        SizedBox(height: 4.s(context)),
        Directionality(
          textDirection: direction,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14.f(context),
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
