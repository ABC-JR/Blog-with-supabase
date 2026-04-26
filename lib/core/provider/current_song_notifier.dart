

import 'package:first_video/features/home/models/songmodel.dart';
import 'package:first_video/features/home/repository/home_local_repository.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:audio_session/audio_session.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'current_song_notifier.g.dart';


@riverpod 
class CurrentSongNotifier extends _$CurrentSongNotifier{
  late HomeLocalRepository homeLocalRepository;
  AudioPlayer? audioPlayer;
  bool isPlaying = false;

  @override
  SongModel? build(){
    homeLocalRepository = ref.watch(homeLocalRepositoryProvider);
    
    // Create SINGLE AudioPlayer instance (required by just_audio_background)
    if (audioPlayer == null) {
      audioPlayer = AudioPlayer();
      _initializeAudio();
    }
    
    // Cleanup audio player when notifier is disposed
    ref.onDispose(() {
      audioPlayer?.dispose();
      audioPlayer = null;
    });
    return null;
  }

  /// Инициализация аудиосессии
  Future<void> _initializeAudio() async {
    final session = await AudioSession.instance;
    await session.configure(
      AudioSessionConfiguration.music(),
    );
  }

  /// Stream of current playback position
  Stream<Duration> get durationStream {
    if (audioPlayer == null) {
      return Stream.empty();
    }
    return audioPlayer!.positionStream;
  }

  Future<void> updateSong(SongModel song) async {
    try {
      // ВАЖНО: Используем ТОТ ЖЕ плеер, просто меняем источник!
      if (audioPlayer == null) {
        audioPlayer = AudioPlayer();
      }
      
      print('playing song: ${song.song_url}');
      final fixedurl = song.song_url.replaceFirst('http://', 'https://');

      // Set audio source with MediaItem tag (required for just_audio_background)
      await audioPlayer!.setAudioSource(
        AudioSource.uri(
          Uri.parse(fixedurl),
          tag: MediaItem(
            id: song.id,
            title: song.song_name,
            artist: song.artist,
            artUri: Uri.parse(song.thumbnails_url),
          ),
        ),
      );
      
      // Play after source is loaded
      audioPlayer!.playerStateStream.listen((state) {
        print("🎵 Player State: processingState=${state.processingState}, playing=${state.playing}");
        if(state.processingState == ProcessingState.completed) {
          audioPlayer!.seek(Duration.zero);
          audioPlayer!.pause();
          isPlaying = false;
          this.state = this.state?.copyWith(hex_code: this.state?.hex_code);
        }
      });
      homeLocalRepository.uploadLocalSong(song);
      audioPlayer!.play();

      isPlaying = true;
      state = song;
    } catch (e, stackTrace) {
      print("❌ Error playing song: $e");
      print("📍 Stack trace: $stackTrace");
      isPlaying = false;
    }
  }

  void playSong() {
    if (audioPlayer == null) {
      print("Error: AudioPlayer is not initialized");
      return;
    }

    try {
      if (isPlaying) {
        audioPlayer?.pause();
      } else {
        audioPlayer?.play();
      }
      isPlaying = !isPlaying;
      state = state?.copyWith(hex_code: state?.hex_code);
    } catch (e) {
      print("Error toggling play/pause: $e");
    }
  }

  void seek(double val){
    audioPlayer!.seek(Duration(milliseconds: (val * audioPlayer!.duration!.inMilliseconds).toInt()));
  }

  void dispose() {
    audioPlayer?.dispose();
    audioPlayer = null;
  }
}
