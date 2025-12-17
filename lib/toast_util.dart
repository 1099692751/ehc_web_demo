import 'package:flutter/material.dart';

import 'hac_toast.dart';

class ToastUtils {

  ///网络请求无状态提示
  static showNetWorkInfo(String content, BuildContext context,
      {duration = HacDuration.long}) {
    HacToast.show(
      content,
      context,
      duration: duration,
    );
  }

  ///网络请求成功提示
  static showNetWorkSucceedInfo(String content, BuildContext context,
      {duration = HacDuration.long}) {
    HacToast.show(
      content,
      context,
      preIcon: Image.asset(
        "assets/images/ic_toast_network_succeed.png",
        width: 32,
        height: 32,
      ),
      duration: duration,
    );
  }

  ///网络请求失败提示
  static showNetWorkFailedInfo(String content, BuildContext context,
      {duration = HacDuration.long, gravity = HacToastGravity.center}) {
    HacToast.show(
      content,
      context,
      preIcon: Image.asset(
        "assets/images/ic_toast_network_failed.png",
        width: 32,
        height: 32,
      ),
      duration: duration,
      gravity: gravity,
    );
  }

  ///本地无状态提示
  static showLocalInfo(String content, BuildContext context,
      {duration = HacDuration.long, gravity = HacToastGravity.center}) {
    HacToast.show(
      content,
      context,
      preIcon: Image.asset(
        "assets/images/ic_toast_local_none.png",
        width: 32,
        height: 32,
      ),
      duration: duration,
      gravity: gravity,
    );
  }

  ///本地成功提示
  static showLocalSucceedInfo(String content, BuildContext context,
      {duration = HacDuration.long, gravity = HacToastGravity.center}) {
    HacToast.show(
      content,
      context,
      preIcon: Image.asset(
        "assets/images/ic_toast_local_succeed.png",
        width: 32,
        height: 32,
      ),
      duration: duration,
      gravity: gravity,
    );
  }

  ///本地失败提示
  static showLocalFailedInfo(String content, BuildContext context,
      {duration = HacDuration.long, gravity = HacToastGravity.center}) {
    HacToast.show(
      content,
      context,
      preIcon: Image.asset(
        "assets/images/ic_toast_local_failed.png",
        width: 32,
        height: 32,
      ),
      duration: duration,
      gravity: gravity,
    );
  }
}
