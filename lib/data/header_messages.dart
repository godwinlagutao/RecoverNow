import 'dart:math';

class HeaderMessage {
  final String title;
  final String subtitle;
  const HeaderMessage({required this.title, required this.subtitle});
}

const List<HeaderMessage> headerMessages = [
  // Greetings
  HeaderMessage(
    title: 'Good morning',
    subtitle: 'What are you carrying today?',
  ),
  HeaderMessage(
    title: 'Good afternoon',
    subtitle: 'How is your body feeling right now?',
  ),
  HeaderMessage(
    title: 'Good evening',
    subtitle: 'What went well today, even in small ways?',
  ),
  // Questions
  HeaderMessage(
    title: 'What do you need?',
    subtitle: 'Not what you want — what do you actually need?',
  ),
  HeaderMessage(
    title: 'Name one thing',
    subtitle: 'One thing you can control today.',
  ),
  HeaderMessage(
    title: 'Where are you?',
    subtitle: 'What is one thing you can see, hear, or feel right now?',
  ),
  HeaderMessage(
    title: 'What are you avoiding?',
    subtitle: 'Naming it is the first step.',
  ),
  // Affirmations
  HeaderMessage(
    title: 'You showed up',
    subtitle: 'That already counts.',
  ),
  HeaderMessage(
    title: 'One day at a time',
    subtitle: 'You do not have to figure it all out today.',
  ),
  HeaderMessage(
    title: 'Urges pass',
    subtitle: 'They rise, they peak, they fade. You can ride this one out.',
  ),
  HeaderMessage(
    title: 'Progress, not perfection',
    subtitle: 'A slip is not a reset.',
  ),
];

HeaderMessage randomHeaderMessage() {
  final r = Random();
  return headerMessages[r.nextInt(headerMessages.length)];
}