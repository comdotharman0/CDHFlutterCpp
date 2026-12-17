import 'dart:ffi';

typedef _NativeAdd = Int64 Function(Int32, Int32);
typedef _DartAdd = int Function(int, int);

class CoreBridge {
  CoreBridge()
      : _add = DynamicLibrary.process()
            .lookupFunction<_NativeAdd, _DartAdd>('cdh_core_add');

  final _DartAdd _add;

  int add(int lhs, int rhs) => _add(lhs, rhs);
}
