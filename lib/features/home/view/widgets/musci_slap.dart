import 'package:first_video/core/provider/current_song_notifier.dart';
import 'package:first_video/core/utils/to_hex.dart';
import 'package:first_video/features/home/view/widgets/music_player.dart';
import 'package:first_video/features/home/viewmodel/homeviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MusicSlap extends ConsumerWidget {
  const MusicSlap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currensong = ref.watch(currentSongNotifierProvider);
    final songnotifier = ref.watch(currentSongNotifierProvider.notifier);
    String fixedthumbnail =
        currensong?.thumbnails_url.replaceFirst('http://', 'https://') ??
        'https://res.cloudinary.com/dt4pptknx/image/upload/v1774628544/songs/6e3f1bb2-df18-4d6d-90f9-614eafcc2ba8/rzjwipfjdoeu6omwwzbf.jpg';

    if (currensong == null) {
      return Container();
    }
    return Stack(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 500),
          padding: EdgeInsets.all(8),
          height: 58,
          width: MediaQuery.of(context).size.width - 16,
          decoration: BoxDecoration(
            color: hextoColor(currensong.hex_code),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return MusicPlayer();
                      },
                    ),
                  );
                },
                child: Row(
                  children: [
                    Hero(
                      tag: 'music-image',
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          image: DecorationImage(
                            image: NetworkImage(fixedthumbnail),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currensong.song_name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          currensong.artist,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withOpacity(0.7),
                          ),

                          // maxLines: 1,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  
                  ],
                ),
              ),

              Row(
                children: [
                  IconButton(
                    onPressed: () async{
                      await ref.watch(homeviewmodelProvider.notifier).favSong(
                        songId: currensong.id
                        );
                    },
                    icon: Icon(Icons.favorite_border, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: songnotifier.playSong,
                    icon: Icon(
                      songnotifier.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                    style: ButtonStyle(
                      iconColor: MaterialStateProperty.all(Colors.white),
                    ),
                  ),
                ],
              ),
            
            ],
          ),
        ),

        StreamBuilder(
          stream: songnotifier.durationStream,
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.connectionState == ConnectionState.waiting ||
                !asyncSnapshot.hasData) {
              return SizedBox.shrink();
            }
            final position = asyncSnapshot.data ?? Duration.zero;
            final duration =
                songnotifier.audioPlayer?.duration ?? Duration.zero;

            // Защита от деления на ноль
            if (duration.inMilliseconds == 0) {
              return SizedBox.shrink();
            }

            double slider = position.inMilliseconds / duration.inMilliseconds;
            // Ограничиваем slider между 0 и 1
            slider = slider.clamp(0.0, 1.0);

            return Positioned(
              bottom: 0,
              left: 8,
              child: Container(
                height: 2,
                width: slider * (MediaQuery.of(context).size.width - 32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            );
          },
        ),

        Positioned(
          bottom: 0,
          left: 8,
          child: Container(
            height: 2,

            width: MediaQuery.of(context).size.width - 32,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(7),
            ),
          ),
        ),
      ],
    );
  }
}
