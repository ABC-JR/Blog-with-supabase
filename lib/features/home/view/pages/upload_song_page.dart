import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/core/utils/pickers.dart';
import 'package:first_video/features/home/view/widgets/audio_wave.dart';
import 'package:first_video/features/home/view/widgets/my_textfield.dart';
import 'package:first_video/features/home/viewmodel/homeviewmodel.dart';
import 'package:flex_color_picker/flex_color_picker.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

class UploadSongPage extends ConsumerStatefulWidget {
  const UploadSongPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _UploadSongPageState();
}

class _UploadSongPageState extends ConsumerState<UploadSongPage> {
  final songnamecontroller = TextEditingController();
  final artiscontorller = TextEditingController();
  Color selectedColor = AppPallete.backgroundColor;

  final _keyform = GlobalKey<FormState>();

  File? selectedImage;
  File? selectedAudio;

  @override
  void dispose() {
    // TODO: implement dispose
    songnamecontroller.dispose();
    artiscontorller.dispose();

    super.dispose();
  }

  Future<File> saveFilePermanently(String path) async {
    final directory = await getApplicationDocumentsDirectory();
    final name = path.split('/').last;
    final newFile = File('${directory.path}/$name');

    return File(path).copy(newFile.path);
  }

  void selectImage() async {
    final pickedImage = await pickImage();

    if (pickedImage != null) {
      final savedImage = await saveFilePermanently(pickedImage.path);

      setState(() {
        selectedImage = savedImage;
      });
    }
  }

  void selectAudio() async {
    final pickedAudio = await pickAudio();

    if (pickedAudio != null) {
      final savedAudio = await saveFilePermanently(pickedAudio.path);

      setState(() {
        selectedAudio = savedAudio;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isloading = ref.watch(homeviewmodelProvider)?.isLoading ?? false;



    return Scaffold(
      appBar: AppBar(
        title: Text("Upload Song"),
        actions: [
          IconButton(
            onPressed: () async {
              if (_keyform.currentState!.validate()) {
                if (selectedAudio == null || selectedImage == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Please select both audio and image"),
                    ),
                  );
                  return;
                } else {
                  ref
                      .read(homeviewmodelProvider.notifier)
                      .uploadSong(
                        selectedAudio: selectedAudio!,
                        selectedThumbnail: selectedImage!,
                        songName: songnamecontroller.text,
                        artist: artiscontorller.text,
                        selectedColor: selectedColor,
                      );
                }
              }
            },
            icon: Icon(Icons.check),
          ),
        ],
      ),
      body: 
      isloading
          ? Center(child: CircularProgressIndicator())
          :
      
      SingleChildScrollView(
        child: Form(
          key: _keyform,
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  selectImage();
                },
                child: Container(
                  padding: EdgeInsets.all(15),
                  // margin: EdgeInsets.all(15),
                  child: selectedImage == null
                      ? DottedBorder(
                          options: RoundedRectDottedBorderOptions(
                            dashPattern: [10, 4],
                            padding: EdgeInsets.all(5),
                            radius: Radius.circular(10),
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                          child: Container(
                            height: 200,
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.folder_open_rounded, size: 50),
                                SizedBox(height: 25),
                                Text("Upload your song image here"),
                              ],
                            ),
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          height: 250,
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(15),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.error,
                                        size: 40,
                                        color: Colors.red,
                                      ),
                                      SizedBox(height: 10),
                                      Text('Failed to load image'),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),
              selectedAudio == null
                  ? Mytextfield(
                      text: 'Pick Song',
                      textcontroller: null,
                      readonly: true,
                      action: () {
                        selectAudio();
                      },
                    )
                  : SizedBox(
                      width: double.infinity,
                      height: 100,
                      child: AudioWave(path: selectedAudio!.path),
                    ),
              const SizedBox(height: 20),
              Mytextfield(text: 'Artist', textcontroller: artiscontorller),
              const SizedBox(height: 20),
              Mytextfield(
                text: 'Song Name',
                textcontroller: songnamecontroller,
              ),
              const SizedBox(height: 20),

              ColorPicker(
                pickersEnabled: {ColorPickerType.wheel: true},
                color: selectedColor,
                onColorChanged: (Color value) {
                  setState(() {
                    selectedColor = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
