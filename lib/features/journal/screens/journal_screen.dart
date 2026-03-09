import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/ambience.dart';
import '../../../providers/journal_provider.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/shared_widgets.dart';
import '../../ambience/screens/home_screen.dart';

const List<Map<String, dynamic>> _moods = [
  {'label': 'Calm', 'emoji': '🌊', 'color': 0xFF0E4D6E},
  {'label': 'Grounded', 'emoji': '🌿', 'color': 0xFF2D5016},
  {'label': 'Energized', 'emoji': '✨', 'color': 0xFF8B4513},
  {'label': 'Sleepy', 'emoji': '🌙', 'color': 0xFF1A1040},
];

class JournalScreen extends StatefulWidget {
  final Ambience ambience;

  const JournalScreen({super.key, required this.ambience});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final _controller = TextEditingController();
  String? _selectedMood;
  bool _isSaving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveEntry() async {
    if (_selectedMood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a mood')),
      );
      return;
    }

    setState(() => _isSaving = true);

    await context.read<JournalProvider>().saveEntry(
          ambienceId: widget.ambience.id,
          ambienceTitle: widget.ambience.title,
          mood: _selectedMood!,
          content: _controller.text.trim(),
        );

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: colors.border),
                    ),
                    child: Text(
                      widget.ambience.title,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: colors.subtle,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'What is gently\npresent with you\nright now?',
                    style: Theme.of(context)
                        .textTheme
                        .headlineLarge
                        ?.copyWith(height: 1.2),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _controller,
                      maxLines: 6,
                      decoration: InputDecoration(
                        hintText:
                            'Let your thoughts flow freely...\nThere are no right words here.',
                        alignLabelWithHint: true,
                        hintMaxLines: 3,
                      ),
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        height: 1.7,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'How do you feel?',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colors.subtle,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _moods.map((mood) {
                        final isSelected = _selectedMood == mood['label'];
                        final moodColor = Color(mood['color'] as int);
                        return GestureDetector(
                          onTap: () => setState(
                              () => _selectedMood = mood['label'] as String),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? moodColor.withOpacity(0.12)
                                  : colors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? moodColor
                                    : colors.border,
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  mood['emoji'] as String,
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  mood['label'] as String,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: isSelected ? moodColor : colors.onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Column(
                children: [
                  PrimaryButton(
                    label: 'Save Reflection',
                    isLoading: _isSaving,
                    onPressed: _saveEntry,
                    icon: Icons.bookmark_rounded,
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (_) => false,
                    ),
                    child: Text(
                      'Skip for now',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: colors.subtle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
