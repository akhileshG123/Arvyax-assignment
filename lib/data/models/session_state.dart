import 'ambience.dart';

class SessionState {
  final Ambience ambience;
  final bool isPlaying;
  final int elapsedSeconds;
  final bool isActive;

  const SessionState({
    required this.ambience,
    required this.isPlaying,
    required this.elapsedSeconds,
    required this.isActive,
  });

  double get progress =>
      ambience.duration > 0 ? elapsedSeconds / ambience.duration : 0.0;

  int get remainingSeconds => ambience.duration - elapsedSeconds;

  bool get isComplete => elapsedSeconds >= ambience.duration;

  SessionState copyWith({
    Ambience? ambience,
    bool? isPlaying,
    int? elapsedSeconds,
    bool? isActive,
  }) {
    return SessionState(
      ambience: ambience ?? this.ambience,
      isPlaying: isPlaying ?? this.isPlaying,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ambienceJson': ambience.toJson(),
      'isPlaying': isPlaying,
      'elapsedSeconds': elapsedSeconds,
      'isActive': isActive,
    };
  }

  factory SessionState.fromJson(Map<String, dynamic> json) {
    return SessionState(
      ambience: Ambience.fromJson(json['ambienceJson'] as Map<String, dynamic>),
      isPlaying: json['isPlaying'] as bool,
      elapsedSeconds: json['elapsedSeconds'] as int,
      isActive: json['isActive'] as bool,
    );
  }
}
