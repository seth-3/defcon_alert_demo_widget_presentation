import 'package:flutter/material.dart';

void main() {
  runApp(const DefconAlertApp());
}

/// Root app for the AnimatedContainer widget demo.
class DefconAlertApp extends StatelessWidget {
  const DefconAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DEFCON Alert Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const DefconAlertScreen(),
    );
  }
}

/// One alert stage on the DEFCON scale, with the color and code name
/// that the panel should show when it's the active level.
class DefconLevel {
  const DefconLevel({
    required this.level,
    required this.codeName,
    required this.color,
  });

  final int level;
  final String codeName;
  final Color color;
}

const List<DefconLevel> defconLevels = [
  DefconLevel(level: 5, codeName: 'FADE OUT', color: Colors.green),
  DefconLevel(level: 4, codeName: 'DOUBLE TAKE', color: Colors.blue),
  DefconLevel(level: 3, codeName: 'ROUND HOUSE', color: Colors.amber),
  DefconLevel(level: 2, codeName: 'FAST PACE', color: Colors.deepOrange),
  DefconLevel(level: 1, codeName: 'COCKED PISTOL', color: Colors.red),
];

class DefconAlertScreen extends StatefulWidget {
  const DefconAlertScreen({super.key});

  @override
  State<DefconAlertScreen> createState() => _DefconAlertScreenState();
}

class _DefconAlertScreenState extends State<DefconAlertScreen> {
  // Index 0 = DEFCON 5 (peacetime), index 4 = DEFCON 1 (max alert).
  int _levelIndex = 0;
  bool _fastTransition = true;

  DefconLevel get _current => defconLevels[_levelIndex];

  double get _panelSize => 160 + (_levelIndex * 40);

  Duration get _duration => _fastTransition
      ? const Duration(milliseconds: 300)
      : const Duration(milliseconds: 1500);

  void _escalate() {
    if (_levelIndex < defconLevels.length - 1) {
      setState(() => _levelIndex++);
    }
  }

  void _deescalate() {
    if (_levelIndex > 0) {
      setState(() => _levelIndex--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DEFCON Alert Status Panel'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- The widget being presented: AnimatedContainer ---
            AnimatedContainer(
              duration: _duration,
              curve: Curves.easeInOut,
              width: _panelSize,
              height: _panelSize * 0.65,
              decoration: BoxDecoration(
                color: _current.color,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: _current.color.withValues(alpha: 0.5),
                    blurRadius: 24,
                    spreadRadius: 2,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'DEFCON ${_current.level}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _current.codeName,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'width/height: ${_panelSize.toStringAsFixed(0)}px   '
              'duration: ${_duration.inMilliseconds}ms',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _levelIndex > 0 ? _deescalate : null,
                  icon: const Icon(Icons.arrow_downward),
                  label: const Text('De-escalate'),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _levelIndex < defconLevels.length - 1
                      ? _escalate
                      : null,
                  icon: const Icon(Icons.arrow_upward),
                  label: const Text('Escalate'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Slow transition'),
                Switch(
                  value: _fastTransition,
                  onChanged: (value) => setState(() => _fastTransition = value),
                ),
                const Text('Fast transition'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
