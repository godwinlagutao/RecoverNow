import 'dart:convert';

class UserProfile {
  final String name;
  final String animalEmoji;
  final String intention;
  final DateTime memberSince;

  const UserProfile({
    required this.name,
    required this.animalEmoji,
    required this.intention,
    required this.memberSince,
  });

  UserProfile copyWith({
    String? name,
    String? animalEmoji,
    String? intention,
  }) {
    return UserProfile(
      name: name ?? this.name,
      animalEmoji: animalEmoji ?? this.animalEmoji,
      intention: intention ?? this.intention,
      memberSince: memberSince,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'animalEmoji': animalEmoji,
        'intention': intention,
        'memberSince': memberSince.toIso8601String(),
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] as String? ?? '',
        animalEmoji: json['animalEmoji'] as String? ?? '🦊',
        intention: json['intention'] as String? ?? '',
        memberSince: DateTime.parse(
          json['memberSince'] as String? ??
              DateTime.now().toIso8601String(),
        ),
      );

  String toJsonString() => jsonEncode(toJson());

  factory UserProfile.fromJsonString(String raw) =>
      UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  static const animals = [
    '🦊', '🐢', '🦉', '🐻', '🦌', '🐺',
    '🦁', '🐘', '🐬', '🦋', '🐝', '🦜',
    '🐙', '🦔', '🐧', '🦎', '🐳', '🦅',
  ];
}