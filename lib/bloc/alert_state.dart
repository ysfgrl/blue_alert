
part of 'alert_bloc.dart';

class AlertState extends Equatable{
  final Map<String, MsgModel> msg;
  const AlertState({required this.msg});
  @override
  List<Object> get props => [msg];
}
