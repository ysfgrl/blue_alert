
part of 'model.dart';
const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';

class Util {
  static final Random _rnd = Random();

  static final Map<MsgLevel, MaterialColor> _colors= {
    MsgLevel.success : Colors.green,
    MsgLevel.error : Colors.red,
    MsgLevel.info: Colors.blue
  };

  static String randKey(){
    return String.fromCharCodes(Iterable.generate(
        8, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));
  }

  static MaterialColor color(MsgLevel level){
    return _colors[level] ?? Colors.deepOrange;
  }
}
