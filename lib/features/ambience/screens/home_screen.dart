import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/ambience_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/shared_widgets.dart';
import '../../../shared/widgets/mini_player.dart';
import '../widgets/ambience_card.dart';
import 'ambience_detail_screen.dart';
import '../../journal/screens/journal_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AmbienceProvider>().loadAmbiences();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, colors),
            Expanded(
              child: Consumer<AmbienceProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (provider.error != null) {
                    return EmptyStateWidget(
                      message: provider.error!,
                      actionLabel: 'Retry',
                      onAction: provider.loadAmbiences,
                      icon: Icons.error_outline_rounded,
                    );
                  }
                  return _buildContent(context, provider, colors);
                },
              ),
            ),
            const MiniPlayer(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppColors colors) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ArvyaX',
                      style: GoogleFonts.inter(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: colors.onSurface,
                        letterSpacing: -0.8,
                      ),
                    ),
                    Text(
                      'Choose your ambience',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: colors.subtle,
                      ),
                    ),
                  ],
                ),
              ),
              _IconButton(
                icon: Icons.history_rounded,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const JournalHistoryScreen(),
                  ),
                ),
                colors: colors,
              ),
              const SizedBox(width: 8),
              Consumer<ThemeProvider>(
                builder: (_, themeProvider, __) => _IconButton(
                  icon: themeProvider.isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  onTap: themeProvider.toggleTheme,
                  colors: colors,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            onChanged: (v) =>
                context.read<AmbienceProvider>().setSearchQuery(v),
            decoration: InputDecoration(
              hintText: 'Search ambiences...',
              prefixIcon: Icon(Icons.search_rounded, color: colors.subtle, size: 20),
              suffixIcon: _searchController.text.isNotEmpty
                  ? GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        context.read<AmbienceProvider>().setSearchQuery('');
                      },
                      child: Icon(Icons.close_rounded, color: colors.subtle, size: 18),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Consumer<AmbienceProvider>(
              builder: (_, provider, __) => Row(
                children: AmbienceProvider.tags.map((tag) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: TagChip(
                      label: tag,
                      isSelected: tag == 'All' ? provider.selectedTag == null : provider.selectedTag == tag,
                      onTap: () => provider.setTagFilter(tag),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildContent(
      BuildContext context, AmbienceProvider provider, AppColors colors) {
    if (provider.ambiences.isEmpty) {
      return EmptyStateWidget(
        message: 'No ambiences found.\nTry a different search or filter.',
        actionLabel: 'Clear Filters',
        onAction: () {
          _searchController.clear();
          provider.clearFilters();
        },
        icon: Icons.search_off_rounded,
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _crossAxisCount(context),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemCount: provider.ambiences.length,
      itemBuilder: (_, i) {
        final ambience = provider.ambiences[i];
        return AmbienceCard(
          ambience: ambience,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AmbienceDetailScreen(ambience: ambience),
            ),
          ),
        );
      },
    );
  }

  int _crossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 600) return 3;
    if (width > 400) return 2;
    return 2;
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final AppColors colors;

  const _IconButton({
    required this.icon,
    required this.onTap,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: colors.border),
        ),
        child: Icon(icon, size: 20, color: colors.onSurface),
      ),
    );
  }
}