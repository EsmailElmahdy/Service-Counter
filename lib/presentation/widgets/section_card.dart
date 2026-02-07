import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r(context)),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.s(context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18.f(context),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.s(context)),
            child,
          ],
        ),
      ),
    );
  }
}
