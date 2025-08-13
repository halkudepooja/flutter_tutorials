import 'package:flutter/material.dart';

class ToggleSwitch extends StatefulWidget {
  const ToggleSwitch({super.key, required this.value, required this.onChanged});
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  State<ToggleSwitch> createState() => _ToggleSwitchState();
}

class _ToggleSwitchState extends State<ToggleSwitch> {
  late bool _toggled;
  @override
  void initState() {
    super.initState();
    _toggled = widget.value;
  }

  void _toggle() {
    setState(() {
      _toggled = !_toggled;
    });
    widget.onChanged(_toggled);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _toggled ? Colors.green : Colors.grey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          _toggled ? 'ON' : 'OFF',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// Usage in main

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: Center(
        child: ToggleSwitch(
          value: false,
          onChanged: (val) {
            print('Toggle is now: $val');
          },
        ),
      ),
    ),
  ));
}
