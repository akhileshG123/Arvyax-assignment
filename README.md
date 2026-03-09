# ArvyaX – Premium Ambience Experience App

A Flutter internship assignment implementing a calm, minimal, and premium ambient sound experience. Built with clean architecture, Provider state management, and dark mode support.

---

## 🚀 How to Run

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart ≥ 3.0.0

### Steps

```bash
# 1. Clone / navigate to the project
cd arvyax

# 2. Install dependencies
flutter pub get

# 3. Add an audio asset
# Place any .mp3 file at: assets/audio/ambient_loop.mp3
# Free sources: https://freesound.org (search "ambient loop")

# 4. Run
flutter run
```

### Notes on Assets
- **Images**: Loaded from Unsplash via `CachedNetworkImage` (requires internet on first load, then cached).
- **Audio**: Requires a local `assets/audio/ambient_loop.mp3` file. The audio loops continuously during sessions. Download any royalty-free ambient loop and place it there.

---

## 🏗 Architecture

### Folder Structure

```
lib/
├── main.dart                          # Entry point, provider setup, Hive init
│
├── data/
│   ├── models/
│   │   ├── ambience.dart              # Pure data class, JSON serializable
│   │   ├── journal_entry.dart         # Hive-persisted model
│   │   ├── journal_entry.g.dart       # Hive generated adapter
│   │   └── session_state.dart         # Transient session model
│   │
│   └── repositories/
│       ├── ambience_repository.dart   # Reads from local JSON asset
│       ├── journal_repository.dart    # Hive CRUD wrapper
│       └── session_repository.dart    # SharedPreferences for session restore
│
├── providers/
│   ├── ambience_provider.dart         # Ambience list, search/filter logic
│   ├── session_provider.dart          # Audio, timer, play/pause, mini-player state
│   ├── journal_provider.dart          # Journal CRUD, delegates to repository
│   └── theme_provider.dart            # Dark/light mode toggle + persistence
│
├── features/
│   ├── ambience/
│   │   ├── screens/
│   │   │   ├── home_screen.dart       # Grid + search + filter chips
│   │   │   └── ambience_detail_screen.dart
│   │   └── widgets/
│   │       └── ambience_card.dart
│   │
│   ├── player/
│   │   ├── screens/
│   │   │   └── player_screen.dart     # Full-screen player with seek + animation
│   │   └── widgets/
│   │       └── breathing_animation.dart  # Pulsing ring animation
│   │
│   └── journal/
│       ├── screens/
│       │   ├── journal_screen.dart    # Post-session reflection entry
│       │   ├── journal_history_screen.dart
│       │   └── journal_detail_screen.dart
│       └── widgets/                   # (extensible)
│
└── shared/
    ├── theme/
    │   └── app_theme.dart             # Light/dark ThemeData + AppColors tokens
    └── widgets/
        ├── shared_widgets.dart        # TagChip, PrimaryButton, EmptyStateWidget, etc.
        └── mini_player.dart           # Persistent mini-player overlay
```

---

## 🔄 Data Flow

```
Repository → Provider → UI

Example (Ambience):
  AmbienceRepository.getAmbiences()         // reads from assets/json/ambiences.json
       ↓
  AmbienceProvider.loadAmbiences()          // calls repo, stores list, applies filters
       ↓
  Consumer<AmbienceProvider>(builder: ...)  // rebuilds only when notifyListeners() fires
       ↓
  HomeScreen → AmbienceCard list
```

```
Session flow:
  User taps "Start Session"
       ↓
  SessionProvider.startSession(ambience)
    → AudioPlayer.play(looping)
    → Timer.periodic (1s tick)
    → SessionRepository.saveSession() (SharedPreferences, for restore)
       ↓
  PlayerScreen listens to SessionProvider
    → Progress bar, elapsed time, breathing animation update reactively
       ↓
  User ends / timer completes
    → SessionProvider.endSession()
    → Navigate to JournalScreen
       ↓
  JournalProvider.saveEntry()
    → JournalRepository (Hive) persists entry
```

---

## 📦 Packages Used

| Package | Version | Why |
|---|---|---|
| `provider` | ^6.1.2 | Simple, idiomatic Flutter state management. Fits the assignment scope — no boilerplate overhead of Bloc, no magic of Riverpod. |
| `audioplayers` | ^6.1.0 | Mature cross-platform audio package. Supports looping, seeking, pause/resume — exactly what's needed. |
| `hive` + `hive_flutter` | ^2.2.3 | Fast, lightweight NoSQL local persistence. Zero-config on mobile — ideal for journal entries without a full SQL schema. |
| `hive_generator` + `build_runner` | dev | Code generation for Hive TypeAdapters. Eliminates manual serialization boilerplate. |
| `shared_preferences` | ^2.3.2 | Simple key-value store for lightweight persistence (theme preference, active session restore). |
| `google_fonts` | ^6.2.1 | `Inter` font gives the premium, clean feel the design requires. No custom font bundling needed. |
| `cached_network_image` | ^3.3.1 | Caches Unsplash placeholder images after first load. Avoids redundant network calls. |
| `flutter_staggered_animations` | ^1.1.1 | Optional staggered entry for grid items — enhances perceived quality. |
| `intl` | ^0.19.0 | Date/time formatting for journal history display. |
| `uuid` | ^4.4.0 | Generates unique IDs for journal entries reliably. |
| `path_provider` | ^2.1.3 | Required by Hive to locate the app documents directory. |

---

## ⚖️ Tradeoffs

### What I'd improve with 2 more days

1. **Real audio assets per ambience** — Each ambience has its own `audioAsset` field in the JSON, but I'm routing everything through one placeholder MP3. I'd source or generate 6 distinct ambient loops (forest, ocean, rain, etc.) and bundle them.

2. **Offline-first images** — Currently images are loaded from Unsplash URLs. I'd bundle local placeholder images so the app works fully offline and remove the internet permission requirement for basic browsing.

3. **Haptic feedback** — Would add `HapticFeedback.lightImpact()` on play/pause and save to make interactions feel more physical and premium.

4. **App lifecycle handling** — `WidgetsBindingObserver` to pause the session timer (not just audio) when the app backgrounds, and correctly restore elapsed time accounting for real-world time passed.

5. **Animations** — More entrance/exit transitions between screens. A page route that expands from the ambience card would feel much more cohesive.

6. **Tests** — Unit tests for `AmbienceProvider` filtering logic and `SessionProvider` timer state machine. Widget tests for empty states.

7. **Accessibility** — Semantic labels on icon buttons, ensure minimum tap target sizes (48×48), and verify the layout doesn't break at system font scale 2×.

---

## ✅ Feature Checklist

- [x] Ambience library with 6 items from local JSON
- [x] Search bar (client-side filtering)
- [x] Tag filter chips (Focus / Calm / Sleep / Reset)
- [x] Empty state with Clear Filters button
- [x] Ambience detail with hero image, sensory recipe chips
- [x] Session player with play/pause, seek bar, elapsed/total time
- [x] Looping audio playback
- [x] Session ends at duration regardless of audio loop
- [x] Breathing animation (pulsing rings)
- [x] End session confirmation dialog
- [x] Mini-player on home and detail screens
- [x] Mini-player tap navigates back to player
- [x] Post-session reflection journal with mood selector
- [x] Journal history list with date, ambience, mood, preview
- [x] Journal detail view
- [x] Empty states for journal
- [x] Persistence: Hive (journal), SharedPreferences (session + theme)
- [x] Provider state management with separated concerns
- [x] Dark mode with theme tokens (**Bonus Option 2**)
- [x] Responsive layout (2-col grid adapts to screen width)
- [x] Clean architecture with `data/`, `features/`, `shared/` separation
# Arvyax-assignment
