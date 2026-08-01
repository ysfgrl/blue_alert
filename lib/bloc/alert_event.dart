
part of 'alert_bloc.dart';

abstract class AlertEvent extends Equatable{
  const AlertEvent();
  @override
  List<Object?> get props => [];
}

class AlertAddEvent extends AlertEvent{
  final MsgModel msg;
  const AlertAddEvent(this.msg);
  @override
  List<Object> get props => [msg];
}



class AlertAddResponseErrEvent extends AlertEvent{
  final String code;
  final String level;
  const AlertAddResponseErrEvent(this.code, this.level);
  @override
  List<Object> get props => [code,level];
}



class AlertRemoveEvent extends AlertEvent{
  final String key;
  const AlertRemoveEvent(this.key);
  @override
  List<Object> get props => [key];
}
