import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, this.studentId});
  final studentId;
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  
  // final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _classController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  File? _pickedImage;

//   File? _image;
//   String _resultText = '';
//   final ImagePicker _picker = ImagePicker();
//   final FaceDetector _faceDetector = GoogleMlKit.vision.faceDetector(
//     FaceDetectorOptions(
//       enableContours: true,
//       enableClassification: true,
//       enableTracking: true,
//       // performanceMode: FaceDetectorMode.accurate
//     ),
//   );
// Future<void> _picknewImage(ImageSource source) async {
//     final XFile? pickedImage = await _picker.pickImage(source: source);

//     if (pickedImage != null) {
//       setState(() {
//         _image = File(pickedImage.path);
//         print('image>>>>>>>>>>>>>>$_image');
//         _resultText = "Detecting faces...";
//       });
//       _detectFaces(File(pickedImage.path));
//     }
//   }

// Future<void> _detectFaces(File imageFile) async {
//     final inputImage = InputImage.fromFile(imageFile);

//     try {
//       final faces = await _faceDetector.processImage(inputImage);
//       setState(() {
//         _resultText = faces.isEmpty
//             ? "No faces detected"
//             : "Detected ${faces.length} face(s)";
//       });

//       for (Face face in faces) {
//         final boundingBox = face.boundingBox;
//         final uniqueId = face.trackingId.toString();
//         final smileProb = face.smilingProbability ?? 0.0;
//         final leftEyeOpenProb = face.leftEyeOpenProbability ?? 0.0;

//         print("Face bounding box: $boundingBox");
//         print("Face uniqueId: $uniqueId");
//         print("Smiling probability: $smileProb");
//         print("Left eye open probability: $leftEyeOpenProb");
//       }
//     } catch (e) {
//       setState(() {
//         _resultText = "Error detecting faces: $e";
//         print(_resultText);
//       });
//     }
//   }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  void _submitForm() {
//     if (_formKey.currentState!.validate() && _pickedImage != null) {
//       // Process form data
      final name = _nameController.text;
      final studentClass = _classController.text;
      final address = _addressController.text;

      print("Name: $name");
      print("Class: $studentClass");
      print("Address: $address");
      print("Image Path: ${_pickedImage}");
//  registerStudentApi();
      // You can now send the data to the backend
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registration successful!')),
      );
//     } else if (_pickedImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Please upload an image.')),
//       );
//     }
  }

  var response;
  var hostelDetails;
  var resNok;
//   registerStudentApi() async {
//   if (_pickedImage == null) {
//     print("No image selected");
//     return;
//   }

//   // Pass the file path instead of the File object
//   var response = await UserAPI().getRegisterStudent(
//     context,
//     '24259',
//     _pickedImage!.path,
//   );

//   if (response['status'] != null && response['status'] == 'OK') {
//     setState(() {
//       hostelDetails = response['details'];
//       print('hostelDetails<<<<<<<.......>>>>>>>>>');
//       print(hostelDetails);
//     });
//   } else {
//     setState(() {
//       resNok = response['message'] ?? 'Unknown error';
//     });
//   }
// }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registration Form'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              //    if (_image != null)
              // Image.file(
              //   _image!,
              //   height: 300,
              //   width: double.infinity,
              //   fit: BoxFit.cover,
              // ),
              // ElevatedButton(
              //     onPressed: () => _picknewImage(ImageSource.camera),
              //     child: Text("Use Camera"),
              //   ),
              // SizedBox(height: 20),
              //    Text(_resultText, style: TextStyle(fontSize: 18)),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 100, // Circle size
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: _pickedImage != null
                        ? DecorationImage(
                            image: FileImage(_pickedImage!),
                            fit: BoxFit
                                .fitHeight, // Ensures the image fits properly
                          )
                        : null,
                    color: Colors.grey[300],
                  ),
                  child: _pickedImage == null
                      ? Icon(Icons.camera_alt,
                          size: 50, color: Colors.grey[700])
                      : null,
                ),
              ),
              SizedBox(height: 16),
           
              ElevatedButton(
                onPressed: _submitForm,
                // onPressed: ()async{
                //   print('object');
                //   request.files.add(await http.MultipartFile.fromPath('', '/C:/Users/ADMIN/Downloads/WhatsApp Image 2024-12-16 at 3.40.18 PM.jpeg'));
                // },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
