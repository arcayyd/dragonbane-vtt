import 'dart:js' as js;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class VttAudioTrack {
  final String id;
  final String label;
  final String asset;
  final IconData icon;
  final String? group;

  const VttAudioTrack({
    required this.id,
    required this.label,
    required this.asset,
    required this.icon,
    this.group,
  });
}

const List<VttAudioTrack> vttAudioTracks = [
  VttAudioTrack(
    id: 'dungeon',
    label: 'Dungeon',
    asset: 'assets/audio/dungeon.mp3',
    icon: Icons.castle,
  ),
  VttAudioTrack(
    id: 'profezie',
    label: 'Profezie',
    asset: 'assets/audio/profezie.mp3',
    icon: Icons.auto_awesome,
  ),
  VttAudioTrack(
    id: 'downtime',
    label: 'Downtime',
    asset: 'assets/audio/downtime.mp3',
    icon: Icons.local_fire_department,
  ),
  VttAudioTrack(
    id: 'gilberds_theme',
    label: "Gilberd's Theme",
    asset: 'assets/audio/gilberds_theme.mp3',
    icon: Icons.explore,
  ),
  VttAudioTrack(
    id: 'morgans_theme',
    label: "Morgan's Theme",
    asset: 'assets/audio/morgans_theme.mp3',
    icon: Icons.person,
  ),
  VttAudioTrack(
    id: 'heartbeat',
    label: 'Heartbeat',
    asset: 'assets/audio/heartbeat.mp3',
    icon: Icons.favorite,
  ),
  VttAudioTrack(
    id: 'caverna_oracolo',
    label: 'Caverna Oracolo',
    asset: 'assets/audio/caverna_oracolo.mp3',
    icon: Icons.landscape,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'tema_saakshal',
    label: 'Tema Saak’shal',
    asset: 'assets/audio/tema_saakshal.mp3',
    icon: Icons.music_note,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'fight_saakshal',
    label: 'Fight Saak’shal',
    asset: 'assets/audio/fight_saakshal.mp3',
    icon: Icons.whatshot,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'spider_battle',
    label: 'Spider Battle',
    asset: 'assets/audio/spider_battle.mp3',
    icon: Icons.bug_report,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'acqua_sotterranea',
    label: 'Acqua sotterranea',
    asset: 'assets/audio/acqua_sotterranea.mp3',
    icon: Icons.water,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'fight_orchi',
    label: 'Fight Orchi',
    asset: 'assets/audio/fight_orchi.mp3',
    icon: Icons.shield,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'fight_bestiale',
    label: 'Fight Bestiale',
    asset: 'assets/audio/fight_bestiale.mp3',
    icon: Icons.waves,
    group: 'Caverna Oracolo',
  ),
  VttAudioTrack(
    id: 'guglia_cripta',
    label: 'Cripta',
    asset: 'assets/audio/guglia_cripta.mp3',
    icon: Icons.door_front_door,
    group: 'Guglia del Troll',
  ),
  VttAudioTrack(
    id: 'fight_scheletro',
    label: 'Fight scheletro',
    asset: 'assets/audio/fight_scheletro.mp3',
    icon: Icons.security,
    group: 'Guglia del Troll',
  ),
  VttAudioTrack(
    id: 'secret_garden',
    label: 'Tempio Superficie',
    asset: 'assets/audio/secret_garden.mp3',
    icon: Icons.park,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'cold_presence',
    label: 'Sotterranei / Sathmog',
    asset: 'assets/audio/cold_presence.mp3',
    icon: Icons.ac_unit,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'mournweald_encounter',
    label: 'Fight Rovi',
    asset: 'assets/audio/mournweald_encounter.mp3',
    icon: Icons.warning_amber,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'nine_blades',
    label: 'Fight Cultisti',
    asset: 'assets/audio/nine_blades.mp3',
    icon: Icons.gavel,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'witch_of_hemwick',
    label: 'Fight Cultisti Corrotti',
    asset: 'assets/audio/witch_of_hemwick.mp3',
    icon: Icons.whatshot,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'hunt_is_coming',
    label: 'Fight Manticora',
    asset: 'assets/audio/hunt_is_coming.mp3',
    icon: Icons.pets,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'crimson_gate',
    label: 'Il Portale',
    asset: 'assets/audio/crimson_gate.mp3',
    icon: Icons.blur_on,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'black_star',
    label: 'Regno Demoniaco',
    asset: 'assets/audio/black_star.mp3',
    icon: Icons.nights_stay,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'druidic_dreams',
    label: 'Tema Hafamal',
    asset: 'assets/audio/druidic_dreams.mp3',
    icon: Icons.eco,
    group: 'Tempio Fiamma Purpurea',
  ),
  VttAudioTrack(
    id: 'ceremonial_spell',
    label: 'Oscuri rituali',
    asset: 'assets/audio/ceremonial_spell.mp3',
    icon: Icons.auto_fix_high,
    group: 'Tempio Fiamma Purpurea',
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
        window.__vttAudio.onerror = function(e) {
          console.warn('Audio load/playback error:', e);
        };
        window.__vttAudioNeedsUnlock = false;
        window.addEventListener('pointerdown', function() {
          if (window.__vttAudioNeedsUnlock && window.__vttAudio && window.__vttAudio.src) {
            window.__vttAudioNeedsUnlock = false;
            window.__vttAudio.play().catch(function(e) { console.warn('Audio retry error:', e); });
          }
        });
      }
      '''
    ]);
  }

  /// Starts [trackId] in loop if it is not already the active track.
  /// If it is already playing, keeps playing from the current position.
  void ensureTrackById(String trackId) {
    if (_currentTrack?.id == trackId) return;
    for (final track in vttAudioTracks) {
      if (track.id == trackId) {
        playTrack(track);
        return;
      }
    }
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
          window.__vttAudio.play().then(function() {
            window.__vttAudioNeedsUnlock = false;
          }).catch(function(e) {
            window.__vttAudioNeedsUnlock = true;
            console.warn('Audio play error:', e);
          });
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
