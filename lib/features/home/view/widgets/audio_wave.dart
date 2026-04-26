import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:first_video/core/theme/AppPallete.dart';
import 'package:flutter/material.dart';

class AudioWave extends StatefulWidget {
  String path;
   AudioWave({super.key , required this.path});

  @override
  State<AudioWave> createState() => _AudioWaveState();
}

class _AudioWaveState extends State<AudioWave> {
  final PlayerController playercontroller = PlayerController();

  @override
  void initState() {
    initPlayer();
    super.initState();
  }



  void initPlayer() async{
    await playercontroller.preparePlayer(path: widget.path);
  }


  Future<void> init_play_pause() async{
    if(!playercontroller.playerState.isPlaying){
      await playercontroller.startPlayer();
    }
    else if(!playercontroller.playerState.isPaused){
      await playercontroller.pausePlayer();
    }

    setState(() {
      
    });
  }


  @override
  void dispose() {
    // TODO: implement dispose
    playercontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: init_play_pause, 
          icon: playercontroller.playerState.isPlaying ?  
            Icon(Icons.play_arrow_outlined)
            : Icon(Icons.pause_circle_outline_sharp)
        ), 
        Expanded(
          child: AudioFileWaveforms(
            size: Size(double.infinity, 150), 
            playerController: playercontroller ,
            playerWaveStyle: PlayerWaveStyle(
              fixedWaveColor: AppPallete.borderColor , 
              liveWaveColor: AppPallete.gradient1 , 
              spacing: 6 , 
              showSeekLine: false 
            ),
            
          ),
        )
      ],
    );
  }
}