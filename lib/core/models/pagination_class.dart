import 'package:material_ui/material_ui.dart';

abstract class PaginationClass {
  late int pageIndex;
  late bool paginationStarted;
  late bool paginationFinished;
  void pagination();
  late ScrollController controller;
}
