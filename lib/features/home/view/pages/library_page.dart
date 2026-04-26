

import 'package:first_video/core/provider/current_song_notifier.dart';
import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/features/home/view/pages/upload_song_page.dart';
import 'package:first_video/features/home/viewmodel/homeviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(getAllSongsProvider).when(
      data: (data){
        return ListView.builder(
          itemBuilder: (context, index) {
            if(data.length == index){
              return ListTile(
                onTap: () {
                  
                  Navigator.push(context,
                  MaterialPageRoute(builder: (context)=>UploadSongPage() ));
                },
              leading: CircleAvatar(

                
                radius: 35,
                backgroundColor:AppPallete.backgroundColor ,
                child: Icon(
                  Icons.add
                ),

                
              ),
              title: Text(
                "Upload your song" , 
                style: TextStyle(
                  fontSize: 15 ,
                  fontWeight: FontWeight.w600
                ),
              ),
            );
            }

          final song = data[index];
            return ListTile(
              onTap: (){
                ref.read(currentSongNotifierProvider.notifier).updateSong(song);
              },
              leading: CircleAvatar(

                backgroundImage: NetworkImage(
                  song.thumbnails_url
                ),
                radius: 35,
                backgroundColor:AppPallete.backgroundColor ,
                
              ),
              title: Text(
                song.song_name , 
                style: TextStyle(
                  fontSize: 15 ,
                  fontWeight: FontWeight.w600
                ),
              ),
              subtitle: Text(
                song.artist , 
                style: TextStyle(
                  fontSize: 13 ,
                  fontWeight: FontWeight.w400
                ),
                
              ),

            );
          },
          itemCount: data.length + 1,
        );
      },
      error: (error, stackTrace){
        return Center(child: Text('${error.toString()}'),);
      },
      loading: () {
        return const CircularProgressIndicator();
      },
    );
  }
}