import 'package:first_video/core/provider/current_song_notifier.dart';
import 'package:first_video/core/utils/to_hex.dart';
import 'package:first_video/features/home/viewmodel/homeviewmodel.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MusicPlayer extends ConsumerWidget {
  const MusicPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currensong = ref.watch(currentSongNotifierProvider);
    final songnotifier = ref.watch(currentSongNotifierProvider.notifier);

    final fixedthumbnail = currensong!.thumbnails_url.replaceFirst(
      'http://',
      'https://',
    );
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,

          end: Alignment.bottomCenter,
          colors: [hextoColor(currensong.hex_code), Colors.black],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,

          leading: Transform.translate(
            offset: Offset(-15, 0),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.keyboard_arrow_down, color: Colors.white),
              ),
            ),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 30.0),
                child: Hero(
                  tag: 'music-image',
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      image: DecorationImage(
                        image: NetworkImage(fixedthumbnail),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currensong.song_name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            currensong.artist,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withOpacity(0.7),
                            ),

                            // maxLines: 1,
                            // overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      const Expanded(child: SizedBox()),
                      IconButton(
                        onPressed: () async{
                           await ref.watch(homeviewmodelProvider.notifier).favSong(
                        songId: currensong.id
                        );
                        },
                        icon: Icon(Icons.favorite_border, color: Colors.white),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  StreamBuilder(
                    stream: songnotifier.audioPlayer!.positionStream,
                    builder: (context, asyncSnapshot) {
                      if (asyncSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const SizedBox();
                      }
                      final position = asyncSnapshot.data ?? Duration.zero;
                      var duration =
                          songnotifier.audioPlayer?.duration ?? Duration.zero;
                      
                      double slider = 0.0 ;
                      if(position != null && duration != null && duration.inMilliseconds > 0){
                        slider = (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);
                      }
                      return Column(
                        children: [
                          SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: Colors.white,
                              inactiveTrackColor: Colors.white.withOpacity(0.3),
                              thumbShape: RoundSliderThumbShape(
                                enabledThumbRadius: 8,
                              ),
                              thumbColor: Colors.white,
                              trackHeight: 4,
                              overlayShape: SliderComponentShape.noOverlay,
                            ),
                            child: Slider(value: slider,
                            min: 0,
                            max: 1,
                             onChanged: (value) {
                              slider  = value;
                             } , 
                             onChangeEnd: (value) {
                                songnotifier.seek(value);
                             },
                             ),
                          ),
                          Row(
                            children: [
                              Text(
                                '${position.inMinutes}:${(position.inSeconds % 60).toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                              const Expanded(child: SizedBox()),
                              Text(
                                '${duration.inMinutes}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(Icons.shuffle, color: Colors.white),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(Icons.skip_previous, color: Colors.white),
                      ),

                      IconButton(
                        onPressed: songnotifier.playSong,
                        icon: Icon(
                          songnotifier.isPlaying
                              ? Icons.pause_circle
                              : Icons.play_circle,
                        ),
                        style: ButtonStyle(
                          iconColor: MaterialStateProperty.all(Colors.white),
                          iconSize: WidgetStateProperty.all(60),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(Icons.skip_next, color: Colors.white),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(Icons.repeat, color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(
                          Icons.speaker_outlined,
                          color: Colors.white,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(
                          Icons.playlist_add_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
