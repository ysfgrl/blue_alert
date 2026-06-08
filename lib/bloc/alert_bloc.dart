
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../model.dart';

part 'alert_event.dart';
part 'alert_state.dart';

class AlertBloc extends Bloc<AlertEvent, AlertState> {
  AlertBloc(): super(const AlertState(msg: {})) {
    on<AlertRemoveEvent>(_removeMsg);
    on<AlertAddEvent>(_addMsg);
    on<AlertAddResponseErrEvent>(_addResponseErrMsg);
  }

  void _removeMsg(AlertRemoveEvent event, Emitter<AlertState> emitter) async {
    if(state.msg.containsKey(event.key)){
      emitter(AlertState(
          msg: Map<String, MsgModel>.fromEntries(
              state.msg.entries.where((value) => value.key != event.key,)
          ),
      ));
    }
  }
  void _addResponseErrMsg(AlertAddResponseErrEvent event, Emitter<AlertState> emitter) async {
    if(event.level == "error" || event.level == "fatal"){
      add(AlertAddEvent(MsgModel.error(event.code)));
    }else if(event.level == "info"){
      add(AlertAddEvent(MsgModel.info(event.code)));
    }else {
      add(AlertAddEvent(MsgModel.success(event.code)));
    }
  }
  void _addMsg(AlertAddEvent event, Emitter<AlertState> emitter) async {
    emitter(AlertState(
        msg:  {...state.msg, ...{event.msg.id: event.msg}},
    ));
  }
}


