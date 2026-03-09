import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../providers/journal_provider.dart';
import '../../../data/models/journal_entry.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/shared_widgets.dart';
import 'journal_detail_screen.dart';

class JournalHistoryScreen extends StatelessWidget {
  const JournalHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflections'),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_rounded, color: colors.onSurface),
        ),
      ),
      body: Consumer<JournalProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.isEmpty) {
            return const EmptyStateWidget(
              message:
                  'No reflections yet.\nStart a session to begin.',
              icon: Icons.auto_awesome_rounded,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
            itemCount: provider.entries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              return _JournalCard(entry: provider.entries[i]);
            },
          );
        },
      ),
    );
  }
}

class _JournalCard extends StatelessWidget {
  final JournalEntry entry;

  const _JournalCard({required this.entry});

  String _moodEmoji(String mood) {
    switch (mood) {
      case 'Calm':
        return '🌊';
      case 'Grounded':
        return '🌿';
      case 'Energized':
        return '✨';
      case 'Sleepy':
        return '🌙';
      default:
        return '💫';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dateStr =
        DateFormat('MMM d, yyyy · h:mm a').format(entry.createdAt);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => JournalDetailScreen(entry: entry)),
      ),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  _moodEmoji(entry.mood),
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    entry.ambienceTitle,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: colors.background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colors.border),
                  ),
                  child: Text(
                    entry.mood,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: colors.subtle,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            if (entry.content.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                entry.preview,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: colors.subtle,
                  height: 1.5,
                ),
              ),
            ],
            const SizedBox(height: 10),
            Text(
              dateStr,
              style: GoogleFonts.inter(
                fontSize: 11,
                color: colors.subtle.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
