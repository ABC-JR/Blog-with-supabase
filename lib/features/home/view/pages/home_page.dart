import 'package:first_video/core/provider/current_user_notifier.dart';
import 'package:first_video/features/home/view/pages/library_page.dart';
import 'package:first_video/features/home/view/pages/song_page.dart';
import 'package:first_video/features/home/view/widgets/musci_slap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int selectedindex = 0 ;


 
  @override
  Widget build(BuildContext context) {
     final user = ref.watch(currentUserNotifierProvider);
     final pages = [
        SongPage() , 
        LibraryPage() ,
     ];
    return Scaffold(
      
      body: Stack(children: [
        pages[selectedindex] ,
        const Positioned(
          bottom: 0,
          child: MusicSlap(),
        )
      ]
      ) ,
      bottomNavigationBar: 
      BottomNavigationBar(
        currentIndex: selectedindex ,
        onTap: (value){
          setState(() {
            selectedindex = value;
          });
        } , 
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home ) , label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.my_library_music_outlined ) , label: "Library"),
        ],

      ),
    );
  }
}