import 'package:material_ui/material_ui.dart';

class Mood {
  final String key;
  final String label;
  final IconData icon;
  final Color color;

  const Mood({
    required this.key,
    required this.label,
    required this.icon,
    required this.color,
  });
}

const _teal = Color(0xFF36ABA2);
const _orange = Color(0xFFF07F35);
const _yellow = Color(0xFFF2D332);
const _black = Color(0xFF111111);
const _softBlue = Color(0xFF5B8DB8);
const _softRed = Color(0xFFC9685A);
const _softPurple = Color(0xFF8E7AB5);

const List<Mood> moods = [
  Mood(key: 'calm', label: 'Calm', icon: Icons.spa, color: _teal),
  Mood(key: 'hopeful', label: 'Hopeful', icon: Icons.wb_sunny, color: _yellow),
  Mood(key: 'grateful', label: 'Grateful', icon: Icons.favorite, color: _orange),
  Mood(key: 'motivated', label: 'Motivated', icon: Icons.bolt, color: _softBlue),
  Mood(key: 'anxious', label: 'Anxious', icon: Icons.waves, color: _softPurple),
  Mood(key: 'sad', label: 'Sad', icon: Icons.cloud, color: _softBlue),
  Mood(key: 'angry', label: 'Angry', icon: Icons.local_fire_department, color: _softRed),
  Mood(key: 'urge', label: 'Urge', icon: Icons.warning_amber_rounded, color: _orange),
  Mood(key: 'numb', label: 'Numb', icon: Icons.blur_on, color: Color.fromARGB(255, 67, 67, 67)),
];

Mood moodByKey(String key) =>
    moods.firstWhere((m) => m.key == key, orElse: () => moods.first);