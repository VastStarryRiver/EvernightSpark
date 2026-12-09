import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'network/api_config.dart';
import 'network/app_update.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evernightspark',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const StartupGate(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class StartupGate extends StatefulWidget {
  const StartupGate({super.key});

  @override
  State<StartupGate> createState() => _StartupGateState();
}

class _StartupGateState extends State<StartupGate> {
  String? _storeUrl;
  late bool _checking;

  @override
  void initState() {
    super.initState();
    _checking = const ApiConfig().baseUrl.trim().isNotEmpty;
    if (_checking) {
      _check();
    }
  }

  Future<void> _check() async {
    final storeUrl = await requiredStoreUrl();
    if (!mounted) {
      return;
    }
    setState(() {
      _storeUrl = storeUrl;
      _checking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final storeUrl = _storeUrl;
    if (storeUrl != null) {
      return ForceUpdatePage(storeUrl: storeUrl);
    }
    return const MyHomePage(title: '计算器');
  }
}

class ForceUpdatePage extends StatelessWidget {
  const ForceUpdatePage({super.key, required this.storeUrl});

  final String storeUrl;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: FilledButton(
            onPressed: () {
              launchUrl(
                Uri.parse(storeUrl),
                mode: LaunchMode.externalApplication,
              );
            },
            child: const Text('去更新'),
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _display = '0';
  Decimal? _left;
  String? _operator;
  bool _replace = true;

  void _onDigit(String digit) {
    setState(() {
      if (_display == '不能除以 0' || _replace) {
        _display = digit;
        _replace = false;
        return;
      }
      _display = _display == '0' ? digit : '$_display$digit';
    });
  }

  void _onDot() {
    setState(() {
      if (_display == '不能除以 0' || _replace) {
        _display = '0.';
        _replace = false;
        return;
      }
      if (!_display.contains('.')) {
        _display = '$_display.';
      }
    });
  }

  void _onOperator(String operator) {
    setState(() {
      final value = Decimal.tryParse(_display);
      if (value == null) {
        return;
      }
      if (_left != null && _operator != null && !_replace) {
        final result = _calculate(_left!, value, _operator!);
        if (result == null) {
          _showDivideByZero();
          return;
        }
        _left = result;
        _display = _format(result);
      } else {
        _left = value;
      }
      _operator = operator;
      _replace = true;
    });
  }

  void _onEquals() {
    setState(() {
      final value = Decimal.tryParse(_display);
      if (value == null || _left == null || _operator == null) {
        return;
      }
      final result = _calculate(_left!, value, _operator!);
      if (result == null) {
        _showDivideByZero();
        return;
      }
      _display = _format(result);
      _left = null;
      _operator = null;
      _replace = true;
    });
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _left = null;
      _operator = null;
      _replace = true;
    });
  }

  void _showDivideByZero() {
    _display = '不能除以 0';
    _left = null;
    _operator = null;
    _replace = true;
  }

  Decimal? _calculate(Decimal left, Decimal right, String operator) {
    switch (operator) {
      case '+':
        return left + right;
      case '-':
        return left - right;
      case '×':
        return left * right;
      case '÷':
        if (right == Decimal.zero) {
          return null;
        }
        return (left / right).toDecimal(scaleOnInfinitePrecision: 12);
    }
    return null;
  }

  String _format(Decimal value) {
    final text = value.toString();
    if (!text.contains('.')) {
      return text;
    }
    final trimmed = text
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
    return trimmed.isEmpty ? '0' : trimmed;
  }

  void _onKey(String key) {
    if (key == 'C') {
      _onClear();
    } else if (key == '.') {
      _onDot();
    } else if (key == '=') {
      _onEquals();
    } else if (key == '+' || key == '-' || key == '×' || key == '÷') {
      _onOperator(key);
    } else {
      _onDigit(key);
    }
  }

  @override
  Widget build(BuildContext context) {
    const keys = [
      ['C', '÷', '×', '-'],
      ['7', '8', '9', '+'],
      ['4', '5', '6', '='],
      ['1', '2', '3', '.'],
      ['0', '', '', ''],
    ];
    final keyStyle = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              height: 48,
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  _display,
                  key: const Key('calculator-display'),
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ),
          ),
          for (final row in keys)
            Expanded(
              child: Row(
                children: [
                  for (final key in row)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: key.isEmpty
                            ? const SizedBox.expand()
                            : SizedBox.expand(
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    textStyle: keyStyle,
                                    minimumSize: Size.zero,
                                    padding: EdgeInsets.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  onPressed: () => _onKey(key),
                                  child: Text(key),
                                ),
                              ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
