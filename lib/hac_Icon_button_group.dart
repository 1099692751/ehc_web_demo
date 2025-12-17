import 'package:flutter/material.dart';

import 'hac_Icon_button.dart';

/// 列表右上角Icon/Image 按钮组
/// - listIconButton 按钮列表
class HacIconButtonGroup extends StatelessWidget {
  ///图片按钮集合
  final List<HacIconButton?> listIconButton;

  ///图片按钮之间的间距
  final double? spaceWidth;

  ///按钮位置
  ///按钮从哪个方向开始 支持左右方向
  final MainAxisAlignment? mainAxisAlignment;

  const HacIconButtonGroup({
    super.key,
    required this.listIconButton,
    this.spaceWidth,
    this.mainAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> listWidget = [];

    bool firstReady = false;

    /// 增加间距
    for (var i = 0; i < listIconButton.length; i++) {
      if (listIconButton[i] != null) {
        if (firstReady) {
          listWidget.add(SizedBox(
            width: spaceWidth ?? 8,
          ));
        }
        listWidget.add(listIconButton[i]!);
        firstReady = true;
      }
    }

    return Row(
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.end,
      children: listWidget,
    );
  }
}
