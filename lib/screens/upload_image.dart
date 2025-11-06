import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase/widgets/round_button.dart';
import 'package:image_picker/image_picker.dart';

class UploadImage extends StatefulWidget {
  const UploadImage({super.key});

  @override
  State<UploadImage> createState() => _UploadImageState();
}

class _UploadImageState extends State<UploadImage> {
  firebase_storage.FirebaseStorage storage = firebase_storage.FirebaseStorage.instance;

  File? _image;
  Uint8List? _webImage;
  final picker = ImagePicker();

  Future getImageGallery() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      if (kIsWeb) {
        var bytes = await pickedFile.readAsBytes();
        setState(() {
          _webImage = bytes;
        });
      } else {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } else {
      print('No image picked');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Upload Image',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: InkWell(
                onTap: () {
                  getImageGallery();
                },
                child: Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: kIsWeb
                      ? (_webImage != null
                            ? Image.memory(_webImage!, fit: BoxFit.cover)
                            : const Center(child: Icon(Icons.image)))
                      : (_image != null
                            ? Image.file(_image!.absolute, fit: BoxFit.cover)
                            : const Center(child: Icon(Icons.image))),
                ),
              ),
            ),
            const SizedBox(height: 30),
            RoundButton(
              title: 'Upload Image',
              onTap: () {
                firebase_storage.Reference ref = firebase_storage.FirebaseStorage.instance.ref();
              },
            ),
          ],
        ),
      ),
    );
  }
}
