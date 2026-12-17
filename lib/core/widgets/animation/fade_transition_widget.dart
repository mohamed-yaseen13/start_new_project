import 'package:material_ui/material_ui.dart';

class FadeTransitionWidget extends StatelessWidget {
  final Widget child;
  final int? durationMilliSec;
  const FadeTransitionWidget({
    super.key,
    required this.child,
    this.durationMilliSec,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: Duration(milliseconds: durationMilliSec ?? 700),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
        return Stack(
          alignment: Alignment.topCenter,
          children: [...previousChildren, ?currentChild],
        );
      },
      child: child,
    );
  }
}

//
// class asd extends StatelessWidget {
//   const asd({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return FadeTransitionWidget(child: true?SizedBox():Text());
//   }
// }
