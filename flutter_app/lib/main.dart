import 'package:flutter/material.dart';

import 'core_bridge/core_bridge.dart';

void main() {
  runApp(const CdhApp());
}

class CdhApp extends StatelessWidget {
  const CdhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CDH Flutter C++',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const CoreDemoPage(),
    );
  }
}

class CoreDemoPage extends StatefulWidget {
  const CoreDemoPage({super.key});

  @override
  State<CoreDemoPage> createState() => _CoreDemoPageState();
}

class _CoreDemoPageState extends State<CoreDemoPage> {
  String _result = 'Tap to call the core library.';

  void _runCore() {
    try {
      final result = CoreBridge().add(40, 2);
      setState(() => _result = '40 + 2 = $result');
    } on Object catch (error) {
      setState(() => _result = 'Core call failed: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CDH Flutter C++')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_result, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _runCore,
                child: const Text('Call core library'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
