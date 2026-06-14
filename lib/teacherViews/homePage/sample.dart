import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';



class FaceCaptureScreen extends StatefulWidget {
  const FaceCaptureScreen({Key? key}) : super(key: key);

  @override
  _FaceCaptureScreenState createState() => _FaceCaptureScreenState();
}

class _FaceCaptureScreenState extends State<FaceCaptureScreen> {
  final List<String> angles = ['Front', 'Left', 'Right', 'Up', 'Down'];
  final Map<String, File?> capturedImages = {};
  int currentIndex = 0;

  final ImagePicker _picker = ImagePicker();

  Future<void> captureImage(String angle) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        capturedImages[angle] = File(image.path);
      });
    } else {
      // If the user cancels, exit the process
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Capture for $angle angle canceled.')),
      );
    }
  }

  Future<void> startCaptureProcess() async {
    for (int i = 0; i < angles.length; i++) {
      setState(() {
        currentIndex = i;
      });

      await captureImage(angles[i]);

      if (capturedImages[angles[i]] == null) {
        // User canceled the process; stop further capturing
        break;
      }
    }

    // After capturing all images
    if (capturedImages.values.every((image) => image != null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All angles captured successfully!')),
      );
      // Call a function to process or upload these images
      processCapturedImages();
    }
  }

  void processCapturedImages() {
    // Process the captured images here
    capturedImages.forEach((angle, file) {
    if (file != null) {
      print('$angle Angle: ${file.path}');
    } else {
      print('$angle Angle: No image captured');
    }
  });

    // For example, upload to a server or display them in a grid
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ImagePreviewScreen(images: capturedImages),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Face Angle Capture'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (currentIndex < angles.length)
              Text(
                'Please capture your ${angles[currentIndex]} angle',
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: startCaptureProcess,
              child: const Text('Start Capture Process'),
            ),
          ],
        ),
      ),
    );
  }
}

class ImagePreviewScreen extends StatelessWidget {
  final Map<String, File?> images;

  const ImagePreviewScreen({Key? key, required this.images}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Captured Images Preview')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: images.entries.map((entry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${entry.key} Angle',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              entry.value != null
                  ? Image.file(
                      entry.value!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : const Text('No image captured'),
              const SizedBox(height: 20),
            ],
          );
        }).toList(),
      ),
    );
  }
}
