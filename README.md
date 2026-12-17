# CDHFlutterCpp

CDHFlutterCpp is a library-first project: `core-cpp/` is a standalone,
zero-dependency C++20 library, and `flutter_app/` is the cross-platform Flutter
client. The core library can be built and tested independently with CMake:

```sh
cmake -S core-cpp -B build/core-cpp
cmake --build build/core-cpp
ctest --test-dir build/core-cpp --output-on-failure
```

The Flutter app targets Web, Android, iOS, Linux, Windows, and macOS. Run the
appropriate `build-*` workflow manually from GitHub Actions; the desktop
workflow lets you select Linux, Windows, or macOS. Each workflow generates
only the Flutter platform scaffolding it needs before building.

The C API in `core-cpp/include/cdh_c_api.h` is the native boundary for Flutter
FFI. Native builds must link the C++ shared library and export that API for
runtime FFI calls; the web bridge provides a Dart implementation because Web
does not support `dart:ffi`.