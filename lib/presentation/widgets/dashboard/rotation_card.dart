import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

class RotationCard extends StatelessWidget {
  const RotationCard({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.s(context)),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r(context)),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20.ic(context)),
          SizedBox(height: 8.s(context)),
          Text(
            label,
            style: TextStyle(fontSize: 11.f(context), color: Colors.white70),
          ),
          SizedBox(height: 4.s(context)),
          Text(
            value,
            style: TextStyle(
              fontSize: 24.f(context),
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
