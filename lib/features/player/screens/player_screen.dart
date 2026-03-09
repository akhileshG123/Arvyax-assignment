import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/session_provider.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/shared_widgets.dart';
import '../widgets/breathing_animation.dart';
import '../../journal/screens/journal_screen.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final session = context.read<SessionProvider>().session;
      if (session != null && session.isComplete) {
        _navigateToJournal();
      }
    });
  }

  void _navigateToJournal() {
    final provider = context.read<SessionProvider>();
    final session = provider.session;
    if (session == null) return;

    provider.endSession().then((_) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => JournalScreen(ambience: session.ambience),
          ),
        );
      }
    });
  }

  Future<void> _showEndSessionDialog(
      BuildContext context, SessionProvider provider) async {
    final session = provider.session;
    if (session == null) return;

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'End Session?',
          style: GoogleFonts.inter(fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Your session will end and you\'ll be taken to your reflection journal.',
          style: GoogleFonts.inter(fontSize: 14),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
            child: const Text('End Session'),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      final ambience = session.ambience;
      await provider.endSession();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => JournalScreen(ambience: ambience),
          ),
        );
      }
    }
  }

  Color _parseColor(String hex) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return const Color(0xFF7C6EAA);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SessionProvider>(
      builder: (context, provider, _) {
        final session = provider.session;
        if (session == null) {
          return Scaffold(
            body: Center(
              child: Text('No active session',
                  style: Theme.of(context).textTheme.bodyLarge),
            ),
          );
        }

        // Auto-navigate when complete
        if (session.isComplete) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _navigateToJournal());
        }

        final accentColor = _parseColor(session.ambience.color);
        final colors = context.appColors;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accentColor.withOpacity(0.15),
                  colors.background,
                  accentColor.withOpacity(0.08),
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _buildTopBar(context, provider, colors),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BreathingAnimation(color: accentColor),
                        const SizedBox(height: 40),
                        Text(
                          session.ambience.title,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(letterSpacing: -0.5),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          session.ambience.tag,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: accentColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildControls(context, provider, session, accentColor, colors),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(
      BuildContext context, SessionProvider provider, AppColors colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              provider.minimizePlayer();
              Navigator.pop(context);
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colors.border),
              ),
              child: Icon(Icons.keyboard_arrow_down_rounded,
                  color: colors.onSurface, size: 22),
            ),
          ),
          const Spacer(),
          Text(
            'Session',
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => _showEndSessionDialog(context, provider),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colors.border),
              ),
              child:
                  Icon(Icons.close_rounded, color: colors.onSurface, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls(
    BuildContext context,
    SessionProvider provider,
    session,
    Color accentColor,
    AppColors colors,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatSeconds(session.elapsedSeconds),
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: colors.subtle,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                formatSeconds(session.ambience.duration),
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: colors.subtle,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: accentColor,
              inactiveTrackColor: accentColor.withOpacity(0.2),
              thumbColor: accentColor,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              trackHeight: 3,
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
            ),
            child: Slider(
              value: session.progress.clamp(0.0, 1.0),
              onChanged: provider.seek,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: provider.togglePlayPause,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: accentColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Icon(
                session.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 32),
          TextButton(
            onPressed: () => _showEndSessionDialog(context, provider),
            style: TextButton.styleFrom(
              foregroundColor: colors.subtle,
            ),
            child: Text(
              'End Session',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
                decorationColor: colors.subtle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
