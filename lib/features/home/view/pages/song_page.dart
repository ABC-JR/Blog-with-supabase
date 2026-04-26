import 'package:first_video/core/provider/current_song_notifier.dart';
import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/core/utils/to_hex.dart';
import 'package:first_video/features/home/viewmodel/homeviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class SongPage extends ConsumerWidget {
  const SongPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentlyPLayedSongs = ref
        .watch(homeviewmodelProvider.notifier)
        .getRecentlyPlayedSongs();

    final currensong = ref.watch(currentSongNotifierProvider);

    return AnimatedContainer(
      duration: Duration(milliseconds:500),
      child: Container(
        decoration: currensong == null
            ? null
            : BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [hextoColor(currensong.hex_code), Colors.transparent],
                  stops: [
                    0.0 ,
                    0.3 , 
                  ]
                ),
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
              child: SizedBox(
                height: 280,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    childAspectRatio: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: recentlyPLayedSongs.length,
                  itemBuilder: (context, index) {
                    final currentsong = recentlyPLayedSongs[index];
                    final fixedthumbnail =
                        recentlyPLayedSongs[index].thumbnails_url;
                    return GestureDetector(
                      onTap: () {
                        if(currentsong != null){
                          ref.read(currentSongNotifierProvider.notifier)
                            .updateSong(currentsong);
                        }
                        
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppPallete.borderColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
      
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(5),
                                  bottomLeft: Radius.circular(5),
                                ),
                                image: DecorationImage(
                                  image: NetworkImage(fixedthumbnail),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              currentsong.song_name,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
      
            Text(
              'Latest today',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
            ),
      
            ref
                .watch(getAllSongsProvider)
                .when(
                  data: (data) {
                    return Expanded(
                      child: ListView.builder(
                        itemCount: data.length,
                        scrollDirection: Axis.horizontal,
      
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              if(data[index] != null){
                                 print("Tapped on song: ${data[index].song_name}");
                                ref
                                  .read(currentSongNotifierProvider.notifier)
                                  .updateSong(data[index]);
                              }
                             
                              
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                children: [
                                  Container(
                                    height: 200,
                                    width: 200,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(7),
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          data[index].thumbnails_url,
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
      
                                  const SizedBox(height: 10),
      
                                  SizedBox(
                                    width: 200,
                                    child: Text(
                                      data[index].song_name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
      
                                  SizedBox(
                                    width: 200,
                                    child: Text(
                                      data[index].song_name,
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                  error: (e, st) {
                    return Center(child: Text(e.toString()));
                  },
                  loading: () {
                    return CircularProgressIndicator();
                  },
                ),
          ],
        ),
      ),
    );
  }
}
