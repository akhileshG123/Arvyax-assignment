import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';
import '../data/models/ambience.dart';
import '../data/models/session_state.dart';
import '../data/repositories/session_repository.dart';

class SessionProvider extends ChangeNotifier {
  final SessionRepository _repository;
  final AudioPlayer _audioPlayer = AudioPlayer();

  SessionProvider(this._repository) {
    _audioPlayer.setReleaseMode(ReleaseMode.loop);
  }

  SessionState? _session;
  Timer? _timer;
  bool _isMinimized = false;

  SessionState? get session => _session;
  bool get isMinimized => _isMinimized;
  bool get hasActiveSession => _session != null && _session!.isActive;

  Future<void> startSession(Ambience ambience) async {
    await _stopTimer();
    await _audioPlayer.stop();

    _session = SessionState(
      ambience: ambience,
      isPlaying: true,
      elapsedSeconds: 0,
      isActive: true,
    );
    _isMinimized = false;

    await _audioPlayer.play(AssetSource(
      ambience.audioAsset.replaceFirst('assets/', ''),
    ));

    _startTimer();
    await _repository.saveSession(_session!);
    notifyListeners();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_session == null || !_session!.isPlaying) return;

      final newElapsed = _session!.elapsedSeconds + 1;
      _session = _session!.copyWith(elapsedSeconds: newElapsed);

      if (_session!.isComplete) {
        _handleSessionComplete();
      } else {
        _repository.saveSession(_session!);
      }
      notifyListeners();
    });
  }

  Future<void> _handleSessionComplete() async {
    await _stopTimer();
    await _audioPlayer.stop();
    _session = _session?.copyWith(isPlaying: false);
    notifyListeners();
  }

  Future<void> togglePlayPause() async {
    if (_session == null) return;

    if (_session!.isPlaying) {
      await _audioPlayer.pause();
      _session = _session!.copyWith(isPlaying: false);
    } else {
      await _audioPlayer.resume();
      _session = _session!.copyWith(isPlaying: true);
    }

    await _repository.saveSession(_session!);
    notifyListeners();
  }

  Future<void> seek(double progress) async {
    if (_session == null) return;
    final targetSeconds = (progress * _session!.ambience.duration).round();
    _session = _session!.copyWith(elapsedSeconds: targetSeconds);
    final targetMs = targetSeconds * 1000;
    await _audioPlayer.seek(Duration(milliseconds: targetMs));
    notifyListeners();
  }

  Future<void> endSession() async {
    await _stopTimer();
    await _audioPlayer.stop();
    _session = _session?.copyWith(isActive: false);
    await _repository.clearSession();
    notifyListeners();
  }

  void minimizePlayer() {
    _isMinimized = true;
    notifyListeners();
  }

  void maximizePlayer() {
    _isMinimized = false;
    notifyListeners();
  }

  Future<void> restoreSession() async {
    final saved = await _repository.loadSession();
    if (saved != null && saved.isActive) {
      _session = saved;
      if (saved.isPlaying) {
        await _audioPlayer.play(AssetSource(
          saved.ambience.audioAsset.replaceFirst('assets/', ''),
        ));
        _startTimer();
      }
      notifyListeners();
    }
  }

  Future<void> _stopTimer() async {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopTimer();
    _audioPlayer.dispose();
    super.dispose();
  }
}
