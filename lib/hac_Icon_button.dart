import 'package:flutter/material.dart';

/// 列表Icon/Image按钮Widget
/// - onTap 点击事件回调
/// - imageUrl 图片的路径
class HacIconButton extends StatelessWidget {
  ///点击回调
  final Function()? onTap;

  ///图片地址
  final String? imageUrl;

  ///图片大小
  final double? size;

  ///系统图标
  final Widget? iconImage;

  const HacIconButton(
      {super.key,
      this.onTap,
      this.imageUrl,
      this.size,
      this.iconImage});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(onTap !=null){
          onTap!();
        }
      },
      child: iconImage ??
          Image.asset(
            imageUrl ?? '',
            width: size ?? 25,
          ),
    );
  }
}
