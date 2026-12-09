import 'package:material_ui/material_ui.dart';
import '../models/mood.dart';
import 'journal_edit_screen.dart';
import '../models/journal_entry.dart';

class MoodPickerScreen extends StatelessWidget {
  const MoodPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How are you feeling?')),
      body: Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.95,
        children: moods.map((mood) {
          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () async {
              final navigator = Navigator.of(context);
              final result = await navigator.push<JournalEntry>(
                MaterialPageRoute(
                  builder: (_) => JournalEditScreen(mood: mood.key),
                ),
              );
              if (!context.mounted) return;
              navigator.pop(result);
            },
            child: Container(
              decoration: BoxDecoration(
                color: mood.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: mood.color.withValues(alpha: 0.35)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(mood.icon, size: 32, color: mood.color),
                  const SizedBox(height: 6),
                  Text(
                    mood.label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: mood.color,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    ),
    );
  }
}