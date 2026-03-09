import 'package:hive/hive.dart';

part 'journal_entry.g.dart';

@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String ambienceId;

  @HiveField(2)
  final String ambienceTitle;

  @HiveField(3)
  final String mood;

  @HiveField(4)
  final String content;

  @HiveField(5)
  final DateTime createdAt;

  JournalEntry({
    required this.id,
    required this.ambienceId,
    required this.ambienceTitle,
    required this.mood,
    required this.content,
    required this.createdAt,
  });

  String get preview {
    if (content.length <= 80) return content;
    return '${content.substring(0, 80)}...';
  }
}
