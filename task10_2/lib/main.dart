
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shared Preference Demo',
      home: SharedPrefereceExample(),
    );
  }
}

class SharedPrefereceExample extends StatefulWidget {
  const SharedPrefereceExample({super.key});

  @override
  State<SharedPrefereceExample> createState() =>
      _SharedPrefereceExampleState();
}

class _SharedPrefereceExampleState
    extends State<SharedPrefereceExample> {

  SharedPreferences? _prefs;

  static const String kNumberPrefKey = 'number_pref';
  static const String kBoolPrefKey = 'bool_pref';

  int _numberPref = 0;
  bool _boolPref = false;

  @override
  void initState() {
    super.initState();
    _initPreferences();
  }

  Future<void> _initPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (!mounted) return;

      setState(() {
        _prefs = prefs;
        _numberPref = prefs.getInt(kNumberPrefKey) ?? 0;
        _boolPref = prefs.getBool(kBoolPrefKey) ?? false;
      });
    } catch (e) {
      debugPrint('Error initializing preferences: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Preference Demo'),
        centerTitle: true,
      ),

      body: _prefs == null
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[

                  Table(
                    defaultVerticalAlignment:
                        TableCellVerticalAlignment.middle,
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(2),
                    },
                    children: <TableRow>[

                      TableRow(
                        children: <Widget>[
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Number Preference',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              '$_numberPref',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: ElevatedButton(
                              child: const Text('Increment'),
                              onPressed: () {
                                _setNumberPref(_numberPref + 1);
                              },
                            ),
                          ),
                        ],
                      ),

                      TableRow(
                        children: <Widget>[
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Boolean Preference',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              '$_boolPref',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: ElevatedButton(
                              child: const Text('Toggle'),
                              onPressed: () {
                                _setBoolPref(!_boolPref);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _resetDataPref,
                    child: const Text('Reset Data'),
                  ),
                ],
              ),
            ),
    );
  }

  // Save number preference
  Future<void> _setNumberPref(int value) async {
    final prefs = _prefs;
    if (prefs == null) return;

    await prefs.setInt(kNumberPrefKey, value);

    if (!mounted) return;

    setState(() {
      _numberPref = value;
    });
  }

  // Save boolean preference
  Future<void> _setBoolPref(bool value) async {
    final prefs = _prefs;
    if (prefs == null) return;

    await prefs.setBool(kBoolPrefKey, value);

    if (!mounted) return;

    setState(() {
      _boolPref = value;
    });
  }

  // Load number preference
  void _loadNumberPref() {
    final prefs = _prefs;
    if (prefs == null) return;

    setState(() {
      _numberPref = prefs.getInt(kNumberPrefKey) ?? 0;
    });
  }

  // Load boolean preference
  void _loadBoolPref() {
    final prefs = _prefs;
    if (prefs == null) return;

    setState(() {
      _boolPref = prefs.getBool(kBoolPrefKey) ?? false;
    });
  }

  // Reset all saved data
  Future<void> _resetDataPref() async {
    final prefs = _prefs;
    if (prefs == null) return;

    await prefs.remove(kNumberPrefKey);
    await prefs.remove(kBoolPrefKey);

    if (!mounted) return;

    setState(() {
      _numberPref = 0;
      _boolPref = false;
    });
  }
}
