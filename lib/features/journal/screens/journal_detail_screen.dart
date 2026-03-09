import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../data/models/journal_entry.dart';
import '../../../shared/theme/app_theme.dart';

class JournalDetailScreen extends StatelessWidget {
  final JournalEntry entry;

  const JournalDetailScreen({super.key, required this.entry});

  String _moodEmoji(String mood) {
    switch (mood) {
      case 'Calm': return '🌊';
      case 'Grounded': return '🌿';
      case 'Energized': return '✨';
      case 'Sleepy': return '🌙';
      default: return '💫';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dateStr =
        DateFormat('EEEE, MMMM d, yyyy').format(entry.createdAt);
    final timeStr = DateFormat('h:mm a').format(entry.createdAt);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_rounded, color: colors.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  _moodEmoji(entry.mood),
                  style: const TextStyle(fontSize: 32),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.mood,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      entry.ambienceTitle,
                      style: GoogleFonts.inter(
                          fontSize: 13, color: colors.subtle),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 16, color: colors.subtle),
                  const SizedBox(width: 8),
                  Text(
                    '$dateStr at $timeStr',
                    style: GoogleFonts.inter(
                        fontSize: 13, color: colors.subtle),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            if (entry.content.isNotEmpty) ...[
              Text(
                '"What is gently present with you right now?"',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontStyle: FontStyle.italic,
                  color: colors.subtle,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                entry.content,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: colors.onSurface,
                  height: 1.8,
                ),
              ),
            ] else ...[
              Center(
                child: Text(
                  'No written reflection.',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: colors.subtle,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
