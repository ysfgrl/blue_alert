


import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'bloc/alert_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'model.dart';
export 'model.dart';
export 'bloc/alert_bloc.dart';

AlertBloc? _alert;
AlertBloc get alert => _alert??=AlertBloc();

class AlertWidget extends StatelessWidget{
  final Widget child;
  final double? top;
  final double? left;
  final double? right;
  final double? bottom;
  final double width;
  final EdgeInsets padding;
  final bool isGlobal;
  const AlertWidget({super.key,
    required this.child,
    this.top,
    this.left,
    this.right,
    this.bottom,
    this.width = 250,
    required this.padding,
  }): isGlobal = true;
  const AlertWidget.local({super.key,
    required this.child,
    this.top,
    this.left,
    this.right,
    this.bottom,
    this.width = 250,
    required this.padding,
  }): isGlobal = false;

  static void add(AlertBloc bloc, MsgModel msg){
    bloc.add(AlertAddEvent(msg));
  }
  static embed(BuildContext context) {
    return BlocBuilder<AlertBloc, AlertState>(
      bloc: alert,
      builder: (context, state) {
        if(state.msg.isEmpty) {
          return const SizedBox();
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: state.msg.entries.where((element) {
            return element.value.type == MsgType.embed;
          },).map((e) => _BlueMsgWidget(e.value,(key) {
            alert.add(AlertRemoveEvent(key));
          }, key: Key(e.key),)).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if(isGlobal){
      return _build(context);
    }else{
      return BlocProvider<AlertBloc>(
        create: (context) => AlertBloc(),
        child: _build(context),
      );
    }
  }

  Widget _build(BuildContext context){
    return Stack(
      children: [
        Positioned(child: child),
        Positioned(
          top: top,
          right: right,
          bottom: bottom,
          left: left,
          child: SafeArea(child: Padding(
            padding: padding,
            child: Center(
              child: SizedBox(
                width: width,
                child: BlocBuilder<AlertBloc, AlertState>(
                  bloc: isGlobal ? alert : null,
                  builder: (context, state) {
                    if(state.msg.isEmpty) {
                      return SizedBox();
                    }
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: state.msg.entries.where((element) {
                        return element.value.type == MsgType.dialog;
                      },).map((e) => _BlueMsgWidget(e.value, (id) {
                        if(isGlobal) {
                          alert.add(AlertRemoveEvent(id));
                        }else {
                          context.read<AlertBloc>().add(AlertRemoveEvent(id));
                        }
                      },
                        key: Key(e.key),)).toList(),
                    );
                  },
                ),
              ),
            ),
          )),
        )
      ],
    );
  }
}


class _BlueMsgWidget extends StatefulWidget{
  final MsgModel msg;
  final void Function(String key) remove;
  const _BlueMsgWidget(this.msg,this.remove, {super.key});

  @override
  State<StatefulWidget> createState() => _BlueMsgWidgetState();
}

class _BlueMsgWidgetState extends State<_BlueMsgWidget> {
  Timer? timer;
  int timeout = 0;
  double progress = 0;
  @override
  void initState() {
    super.initState();
    if(widget.msg.timeout > 0) {
      timeout = widget.msg.timeout;
      progress = 1;
      timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (timeout <= 0) {
          _remove();
          return;
        }
        setState(() {
          timeout -= 100;
          progress = timeout / widget.msg.timeout;
        });
      });
    }
  }
  @override
  void dispose() {
    super.dispose();
    timer?.cancel();
  }

  void _remove(){
    timer?.cancel();
    widget.remove(widget.msg.id);
  }
  @override
  Widget build(BuildContext context) {
    MaterialColor color = Util.color(widget.msg.level);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: color,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: color[100],

      ),
      margin: const EdgeInsets.symmetric(vertical: 3.0),
      width: MediaQuery.of(context).size.width - 40,
      height: 40,
      padding: const EdgeInsets.only(left: 5, right: 5 ,top: 5, bottom: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  Expanded(
                    child: Text(widget.msg.msg,style: TextStyle(fontSize: 12,color: color)),
                  ),
                  if(widget.msg.timeout > 0)
                    LinearProgressIndicator(
                      value: 1-progress,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.grey
                      ),
                      backgroundColor: Colors.transparent,
                    )
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: _remove,
            child: Icon(
              Icons.clear,
              color: color,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

