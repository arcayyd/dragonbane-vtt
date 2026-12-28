import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/audio/vtt_audio_service.dart';
import '../core/sync/sync_interface.dart';
import '../core/theme.dart';

class GmMusicMenuButton extends StatelessWidget {
  const GmMusicMenuButton({super.key});

  Widget _buildTrackTile(VttAudioTrack track, VttAudioTrack? current, VttAudioService audio, VttSyncService syncService) {
    final isSelected = current?.id == track.id;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xff1d3324)
            : Colors.black.withOpacity(0.35),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected ? Colors.greenAccent : Colors.white12,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: ListTile(
        leading: Icon(
          track.icon,
          color: isSelected ? Colors.greenAccent : VttTheme.accent,
        ),
        title: Text(
          track.label.toUpperCase(),
          style: GoogleFonts.cinzel(
            color: isSelected ? Colors.greenAccent : Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        subtitle: Text(
          isSelected ? "In riproduzione (loop)" : "Clicca per avviare in loop",
          style: TextStyle(
            color: isSelected ? Colors.greenAccent.withOpacity(0.8) : VttTheme.textMuted,
            fontSize: 11,
          ),
        ),
        trailing: Icon(
          isSelected ? Icons.stop_circle : Icons.play_circle_fill,
          color: isSelected ? Colors.redAccent : VttTheme.accent,
          size: 28,
        ),
        onTap: () {
          audio.toggleTrack(track);
          syncService.setActiveMusicTrack(audio.currentTrack?.id);
        },
      ),
    );
  }

  void _showMusicDialog(BuildContext context) {
    final audio = VttAudioService.instance;
    final syncService = Provider.of<VttSyncService>(context, listen: false);
    showDialog(
      context: context,
      builder: (ctx) {
        return ListenableBuilder(
          listenable: audio,
          builder: (ctx, _) {
            final current = audio.currentTrack;
            final generalTracks = vttAudioTracks.where((t) => t.group == null).toList();
            final cavernaTracks = vttAudioTracks.where((t) => t.group == 'Caverna Oracolo').toList();
            final isCavernaPlaying = current != null && current.group == 'Caverna Oracolo';
            return AlertDialog(
              backgroundColor: const Color(0xff1b1714),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: VttTheme.accent, width: 1.5),
              ),
              title: Row(
                children: [
                  Icon(
                    current != null ? Icons.graphic_eq : Icons.music_note,
                    color: current != null ? Colors.greenAccent : VttTheme.accent,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "MUSICA AMBIENTE (GM + TV)",
                      style: GoogleFonts.cinzel(
                        color: VttTheme.accent,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 380,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 380),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ...generalTracks.map((t) => _buildTrackTile(t, current, audio, syncService)),
                            if (cavernaTracks.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.28),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isCavernaPlaying ? Colors.greenAccent.withOpacity(0.6) : Colors.white12,
                                  ),
                                ),
                                child: Theme(
                                  data: Theme.of(ctx).copyWith(dividerColor: Colors.transparent),
                                  child: ExpansionTile(
                                    initiallyExpanded: isCavernaPlaying,
                                    leading: Icon(
                                      Icons.folder_open,
                                      color: isCavernaPlaying ? Colors.greenAccent : VttTheme.accent,
                                    ),
                                    title: Text(
                                      "CAVERNA DELL'ORACOLO",
                                      style: GoogleFonts.cinzel(
                                        color: isCavernaPlaying ? Colors.greenAccent : VttTheme.accent,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                    subtitle: Text(
                                      "${cavernaTracks.length} tracce",
                                      style: const TextStyle(color: VttTheme.textMuted, fontSize: 11),
                                    ),
                                    iconColor: VttTheme.accent,
                                    collapsedIconColor: VttTheme.accent,
                                    childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
                                    children: cavernaTracks.map((t) => _buildTrackTile(t, current, audio, syncService)).toList(),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(color: Colors.white12, height: 20),
                    Row(
                      children: [
                        const Icon(Icons.volume_up, color: VttTheme.accent, size: 18),
                        Expanded(
                          child: Slider(
                            value: audio.volume,
                            min: 0.0,
                            max: 1.0,
                            activeColor: VttTheme.accent,
                            inactiveColor: Colors.white24,
                            onChanged: (v) => audio.setVolume(v),
                          ),
                        ),
                        SizedBox(
                          width: 38,
                          child: Text(
                            "${(audio.volume * 100).round()}%",
                            style: const TextStyle(color: VttTheme.textMuted, fontSize: 11),
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                if (current != null)
                  TextButton.icon(
                    onPressed: () {
                      audio.stop();
                      syncService.setActiveMusicTrack(null);
                    },
                    icon: const Icon(Icons.volume_off, color: Colors.redAccent, size: 16),
                    label: const Text("STOP", style: TextStyle(color: Colors.redAccent)),
                  ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff2d221a)),
                  child: const Text("CHIUDI", style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final audio = VttAudioService.instance;
    return ListenableBuilder(
      listenable: audio,
      builder: (context, _) {
        final current = audio.currentTrack;
        return TextButton.icon(
          icon: Icon(
            current != null ? Icons.graphic_eq : Icons.music_note,
            color: current != null ? Colors.greenAccent : VttTheme.accent,
            size: 18,
          ),
          label: Text(
            current != null ? current.label.toUpperCase() : "MUSICA",
            style: GoogleFonts.cinzel(
              color: current != null ? Colors.greenAccent : VttTheme.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          onPressed: () => _showMusicDialog(context),
        );
      },
    );
  }
}
