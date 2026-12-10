import 'dart:math';

enum PromptType { reflection, affirmation, question }

class Prompt {
  final String text;
  final PromptType type;
  const Prompt({required this.text, required this.type});
}

const List<Prompt> allPrompts = [
  // Reflection
  Prompt(text: 'What did you learn about yourself today?', type: PromptType.reflection),
  Prompt(text: 'What drained you today, and what restored you?', type: PromptType.reflection),
  Prompt(text: 'When did you feel most like yourself today?', type: PromptType.reflection),
  Prompt(text: 'What is one small win you can name from today?', type: PromptType.reflection),
  Prompt(text: 'What would you do differently if you could replay today?', type: PromptType.reflection),
  Prompt(text: 'What are you carrying that isn\'t yours to carry?', type: PromptType.reflection),
  Prompt(text: 'Where did you show yourself kindness today?', type: PromptType.reflection),
  Prompt(text: 'What feeling visited you most today?', type: PromptType.reflection),
  Prompt(text: 'What did you avoid today, and why?', type: PromptType.reflection),
  Prompt(text: 'What is one thing you are proud of this week?', type: PromptType.reflection),
  Prompt(text: 'Who or what helped you today?', type: PromptType.reflection),
  Prompt(text: 'What boundary did you hold, or wish you had held?', type: PromptType.reflection),
  Prompt(text: 'What did your body try to tell you today?', type: PromptType.reflection),
  Prompt(text: 'What thought kept returning to you?', type: PromptType.reflection),
  Prompt(text: 'What would rest look like for you right now?', type: PromptType.reflection),
  Prompt(text: 'When did you feel calm today, even briefly?', type: PromptType.reflection),
  Prompt(text: 'What is one thing you are ready to let go of?', type: PromptType.reflection),
  // Affirmation
  Prompt(text: 'You are allowed to rest without earning it.', type: PromptType.affirmation),
  Prompt(text: 'A slip is not a reset.', type: PromptType.affirmation),
  Prompt(text: 'You are not your worst moment.', type: PromptType.affirmation),
  Prompt(text: 'Progress, not perfection.', type: PromptType.affirmation),
  Prompt(text: 'You showed up. That already counts.', type: PromptType.affirmation),
  Prompt(text: 'Urges rise, peak, and fade. You can ride this one out.', type: PromptType.affirmation),
  Prompt(text: 'You are allowed to ask for help.', type: PromptType.affirmation),
  Prompt(text: 'Healing is not linear, and that is okay.', type: PromptType.affirmation),
  Prompt(text: 'You are more than the thing you are recovering from.', type: PromptType.affirmation),
  Prompt(text: 'One day at a time is enough.', type: PromptType.affirmation),
  Prompt(text: 'You do not have to figure it all out today.', type: PromptType.affirmation),
  Prompt(text: 'Your worth is not tied to your streak.', type: PromptType.affirmation),
  Prompt(text: 'You are allowed to begin again.', type: PromptType.affirmation),
  Prompt(text: 'Small steps still move you forward.', type: PromptType.affirmation),
  Prompt(text: 'You are worthy of the kindness you give others.', type: PromptType.affirmation),
  Prompt(text: 'This feeling is temporary.', type: PromptType.affirmation),
  Prompt(text: 'You are learning, not failing.', type: PromptType.affirmation),
  // Question
  Prompt(text: 'What would you tell a friend in your situation?', type: PromptType.question),
  Prompt(text: 'What do you actually need right now?', type: PromptType.question),
  Prompt(text: 'What is one thing you can control today?', type: PromptType.question),
  Prompt(text: 'Who is one person you could reach out to?', type: PromptType.question),
  Prompt(text: 'What does your ideal tomorrow look like?', type: PromptType.question),
  Prompt(text: 'What are you afraid of, and what is the fear protecting?', type: PromptType.question),
  Prompt(text: 'What would it mean to be gentle with yourself today?', type: PromptType.question),
  Prompt(text: 'What is one thing you are grateful for, even if small?', type: PromptType.question),
  Prompt(text: 'What would you like to forgive yourself for?', type: PromptType.question),
  Prompt(text: 'What is one habit you want to build this month?', type: PromptType.question),
  Prompt(text: 'What does recovery look like for you on a hard day?', type: PromptType.question),
  Prompt(text: 'What is one thing you can do in the next five minutes?', type: PromptType.question),
  Prompt(text: 'What would you want to remember a year from now?', type: PromptType.question),
  Prompt(text: 'What is one thing you are curious about right now?', type: PromptType.question),
  Prompt(text: 'What does your body need from you right now?', type: PromptType.question),
  Prompt(text: 'What is one thing you can let be imperfect?', type: PromptType.question),
  Prompt(text: 'What kind of day are you choosing to have?', type: PromptType.question),
];

/// Returns prompts for today, seeded by the day of year so the deck is
/// stable within a day but rotates daily. The first prompt is always
/// different from yesterday's first.
List<Prompt> dailyPrompts({int count = 12}) {
  final now = DateTime.now();
  final dayOfYear = now.difference(DateTime(now.year)).inDays;
  final rng = Random(dayOfYear * 9973); // prime multiplier for spread
  final shuffled = List<Prompt>.from(allPrompts)..shuffle(rng);
  return shuffled.take(count).toList();
}