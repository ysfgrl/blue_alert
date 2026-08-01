import 'dart:math';
import 'package:flutter/material.dart';
part 'util.dart';


enum MsgLevel{
  success,
  error,
  info
}
enum MsgType{
  alert,
  notification,
}
enum MsgAlign{
  center,
  topLeft,
  topCenter,
  bottomLeft,
  bottomCenter
}

class MsgModel{
  final String id;
  final String title;
  final String msg;
  final MsgLevel level;
  final MsgAlign align;
  final MsgType type;
  final int timeout;
  MsgModel({
    required this.msg,
    this.title = "Info",
    this.level = MsgLevel.info,
    this.align = MsgAlign.center,
    this.timeout = 1500,
    this.type = MsgType.alert
  }): id = Util.randKey();

  MsgModel.info(this.msg, {
    String? title,
    MsgAlign? align,
    int? timeout,
    MsgType? type
  }): title = title ?? "Info",
        align = align ?? MsgAlign.center,
        level = MsgLevel.info,
        timeout = timeout ?? 1500,
        type = type ?? MsgType.alert,
        id = Util.randKey();

  MsgModel.error(this.msg, {
    String? title,
    MsgAlign? align,
    int? timeout,
    MsgType? type
  }): title = title ?? "Error",
        align = align ?? MsgAlign.center,
        level = MsgLevel.error,
        timeout = timeout ?? 1500,
        type = type ?? MsgType.alert,
        id = Util.randKey();

  MsgModel.success(this.msg, {
    String? title,
    MsgAlign? align,
    int? timeout,
    MsgType? type
  }): title = title ?? "Success",
        align = align ?? MsgAlign.center,
        level = MsgLevel.success,
        timeout = timeout ?? 1500,
        type = type ?? MsgType.alert,
        id = Util.randKey();
}

