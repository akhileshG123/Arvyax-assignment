import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/ambience.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/shared_widgets.dart';
import '../../../shared/widgets/mini_player.dart';
import '../../player/screens/player_screen.dart';
import 'package:provider/provider.dart';
import '../../../providers/session_provider.dart';

class AmbienceDetailScreen extends StatelessWidget {
  final Ambience ambience;

  const AmbienceDetailScreen({super.key, required this.ambience});

  Color _parseColor(String hex) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return const Color(0xFF7C6EAA);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final accentColor = _parseColor(ambience.color);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 280,
                  pinned: true,
                  backgroundColor: colors.background,
                  leading: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          color: Colors.white, size: 20),
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: ambience.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            color: accentColor.withOpacity(0.4),
                          ),
                          errorWidget: (_, __, ___) => Container(
                            color: accentColor.withOpacity(0.5),
                          ),
                        ),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.6),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            TagChip(label: ambience.tag),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: colors.surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: colors.border),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.schedule_rounded,
                                      size: 13, color: colors.subtle),
                                  const SizedBox(width: 4),
                                  Text(
                                    ambience.durationLabel,
                                    style: GoogleFonts.inter(
                                        fontSize: 12, color: colors.subtle),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          ambience.title,
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          ambience.description,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: colors.subtle,
                                height: 1.7,
                              ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          'Sensory Recipe',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: colors.subtle,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: ambience.sensoryRecipe
                              .map((s) => SensoryChip(label: s))
                              .toList(),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Consumer<SessionProvider>(
              builder: (context, sessionProvider, _) {
                return PrimaryButton(
                  label: 'Start Session',
                  icon: Icons.self_improvement_rounded,
                  onPressed: () async {
                    await sessionProvider.startSession(ambience);
                    if (context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const PlayerScreen()),
                      );
                    }
                  },
                );
              },
            ),
          ),
          const MiniPlayer(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
