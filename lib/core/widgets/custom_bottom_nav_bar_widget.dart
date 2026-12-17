import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomNavBarWidget extends StatelessWidget {
  final Widget child;

  const CustomBottomNavBarWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h, top: 12.h),
      child: Column(mainAxisSize: MainAxisSize.min, children: [child]),
    );
  }
}
