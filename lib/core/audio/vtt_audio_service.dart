import 'dart:js' as js;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class VttAudioTrack {
  final String id;
  final String label;
  final String asset;
  final IconData icon;

  const VttAudioTrack({
    required this.id,
    required this.label,
    required this.asset,
    required this.icon,
  });
}

const List<VttAudioTrack> vttAudioTracks = [
  VttAudioTrack(
    id: 'dungeon',
    label: 'Dungeon',
    asset: 'assets/audio/dungeon.mp3',
    icon: Icons.castle,
  ),
];

/// Local-only singleton audio manager for the GM using HTML5 Audio on web.
class VttAudioService extends ChangeNotifier {
  VttAudioService._();
  static final VttAudioService instance = VttAudioService._();

  VttAudioTrack? _currentTrack;
  double _volume = 0.65;

  VttAudioTrack? get currentTrack => _currentTrack;
  double get volume => _volume;
  bool get isPlaying => _currentTrack != null;

  void _ensureJsAudio() {
    if (!kIsWeb) return;
    js.context.callMethod('eval', [
      '''
      if (!window.__vttAudio) {
        window.__vttAudio = new Audio();
        window.__vttAudio.loop = true;
      }
      '''
    ]);
  }

  void toggleTrack(VttAudioTrack track) {
    if (_currentTrack?.id == track.id) {
      stop();
    } else {
      playTrack(track);
    }
  }

  void playTrack(VttAudioTrack track) {
    _currentTrack = track;
    if (kIsWeb) {
      _ensureJsAudio();
      // Flutter Web serves pubspec assets under "assets/<asset_path>"
      final webPath = 'assets/${track.asset}';
      final safePath = webPath.replaceAll("'", "\\'");
      js.context.callMethod('eval', [
        '''
        if (window.__vttAudio) {
          window.__vttAudio.pause();
          window.__vttAudio.currentTime = 0;
          window.__vttAudio.src = '$safePath';
          window.__vttAudio.loop = true;
          window.__vttAudio.volume = $_volume;
          window.__vttAudio.play().catch(function(e) { console.warn('Audio play error:', e); });
        }
        '''
      ]);
    }
    notifyListeners();
  }

  void stop() {
    _currentTrack = null;
    if (kIsWeb) {
      js.context.callMethod('eval', [
        '''
        if (window.__vttAudio) {
          window.__vttAudio.pause();
          window.__vttAudio.currentTime = 0;
        }
        '''
      ]);
    }
    notifyListeners();
  }

  void setVolume(double newVolume) {
    _volume = newVolume.clamp(0.0, 1.0);
    if (kIsWeb) {
      js.context.callMethod('eval', [
        '''
        if (window.__vttAudio) {
          window.__vttAudio.volume = $_volume;
        }
        '''
      ]);
    }
    notifyListeners();
  }
}
