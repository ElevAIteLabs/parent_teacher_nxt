import 'dart:async';
import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../constants/constants.dart';
import '../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../homePage/components/viewStudentsHomePage.dart';

class AttendanceApp extends StatefulWidget {
  const AttendanceApp(
      {Key? key, this.subjecttimetableId, this.sectionId, required this.date})
      : super(key: key);
  final subjecttimetableId;
  final sectionId;
  final DateTime date;
  @override
  _AttendanceAppState createState() => _AttendanceAppState();
}

class _AttendanceAppState extends State<AttendanceApp> {
  CameraController? _cameraController;
  Future<void>? _initializeCameraControllerFuture;
  List<CameraDescription>? cameras;
  int selectedCameraIndex = 0;

  final FaceDetector faceDetector = GoogleMlKit.vision.faceDetector(
    FaceDetectorOptions(
      // enableContours: true,
      enableTracking: true,
      // enableLandmarks: true,
      performanceMode: FaceDetectorMode.accurate,
      // enableClassification: true,
    ),
  );
  bool isDetecting = false;
  bool isRunning = false;
  XFile? capturedImage;
  int totalFacesDetected = 0;

  List<String> attendanceLog = [];

  @override
  void initState() {
    super.initState();
    _initializeCamerasAndController();
    _loadAttendanceLog();
  }

  double _currentZoomLevel = 1.0;
  double _minZoomLevel = 1.0;
  double _maxZoomLevel = 1.0;

  /// Initialize the camera controller and fetch zoom capabilities
  Future<void> _initializeCamera(int cameraIndex) async {
    try {
      _cameraController =
          CameraController(cameras![cameraIndex], ResolutionPreset.medium);
      _initializeCameraControllerFuture = _cameraController!.initialize();
      await _initializeCameraControllerFuture;

      // Get max zoom level
      _maxZoomLevel = await _cameraController!.getMaxZoomLevel();

      setState(() {}); // Update UI
    } catch (e) {
      print("Error initializing camera: $e");
    }
  }

  /// Zoom in
  void _zoomIn() async {
    if (_cameraController != null && _currentZoomLevel < _maxZoomLevel) {
      _currentZoomLevel += 0.1; // Increment zoom level
      if (_currentZoomLevel > _maxZoomLevel) _currentZoomLevel = _maxZoomLevel;
      await _cameraController!.setZoomLevel(_currentZoomLevel);
      setState(() {});
    }
  }

  /// Zoom out
  void _zoomOut() async {
    if (_cameraController != null && _currentZoomLevel > 1.0) {
      _currentZoomLevel -= 0.1; // Decrement zoom level
      if (_currentZoomLevel < 1.0) _currentZoomLevel = 1.0;
      await _cameraController!.setZoomLevel(_currentZoomLevel);
      setState(() {});
    }
  }

  Future<void> _initializeCamerasAndController() async {
    try {
      cameras = await availableCameras();
      if (cameras != null && cameras!.isNotEmpty) {
        _cameraController = CameraController(
          cameras![selectedCameraIndex],
          ResolutionPreset.medium,
        );
        _initializeCameraControllerFuture = _cameraController!.initialize();
        await _initializeCameraControllerFuture;

        // Get the zoom levels
        _minZoomLevel = await _cameraController!.getMinZoomLevel();
        _maxZoomLevel = await _cameraController!.getMaxZoomLevel();

        setState(() {}); // Update UI after successful initialization
      } else {
        print("No cameras found.");
      }
    } catch (e) {
      print("Error initializing cameras and controller: $e");
    }
  }

  /// Toggle between front and back cameras
  void _toggleCamera() async {
    if (cameras == null || cameras!.isEmpty) return;
    selectedCameraIndex = (selectedCameraIndex + 1) % cameras!.length;
    await _initializeCamera(selectedCameraIndex);
  }

  /// Start face detection
  void _startDetection() {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      print("Camera not initialized.");
      return;
    }

    setState(() {
      isRunning = true;
      capturedImage = null;
    });

    _cameraController!.startImageStream((image) async {
      if (isRunning && !isDetecting) {
        isDetecting = true;
        final avgBrightness = _calculateAverageBrightness(image);

        // Adjusted thresholds for better-lit photos
        if (avgBrightness > 90 && avgBrightness < 210) {
          await _detectFaces(image);
        } else {
          print("Brightness out of acceptable range: $avgBrightness");
        }
        isDetecting = false;
      }
    });
  }

  /// Stop face detection
  void _stopDetection() async {
    if (_cameraController == null) return;
    setState(() {
      isRunning = false;
    });
    await _cameraController!.stopImageStream();
  }

  /// Calculate average brightness of the image
  double _calculateAverageBrightness(CameraImage image) {
    int totalBrightness = 10;
    int pixelCount = 0;
    for (Plane plane in image.planes) {
      final bytes = plane.bytes;
      for (int i = 0; i < bytes.length; i += plane.bytesPerPixel ?? 1) {
        totalBrightness += bytes[i];
        pixelCount++;
      }
    }
    return totalBrightness / pixelCount;
  }

  /// Detect faces and capture an image with confidence validation
  Future<void> _detectFaces(CameraImage image) async {
    try {
      final inputImage = _convertToInputImage(image);
      final List<Face> faces = await faceDetector.processImage(inputImage);
      if (faces.isNotEmpty) {
        // Check confidence for all detected faces
        final validFaces = faces
            .where((face) =>
                face.headEulerAngleY != null &&
                face.headEulerAngleY!.abs() < 45)
            .toList();
        if (validFaces.isNotEmpty) {
          totalFacesDetected = validFaces.length;
          _captureAndStop();
        } else {
          print("No faces meet the confidence or angle threshold.");
        }
      }
    } catch (e) {
      print("Error detecting faces: $e");
    }
  }

  /// Capture the current frame and stop the camera
  Future<void> _captureAndStop() async {
    if (_cameraController == null) return;
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagePath =
          '${appDir.path}/face_${DateTime.now().millisecondsSinceEpoch}.jpg';
      // Save the captured image to the specified path
      final XFile imageFile = await _cameraController!.takePicture();
      await imageFile.saveTo(imagePath);
      // Stop the camera stream
      await _cameraController!.stopImageStream();
      // Update state and log details
      // Update state and log details
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          capturedImage = XFile(imagePath);
          isRunning = false;
        });
      });
      // Print full file path and total faces detected
      print("Captured Image Full Path: $imagePath");
      print("Total Faces Detected: $totalFacesDetected");
      var verifiedDetails;
      var resNok;       
      var response = await UserAPI.getVerifyStudent(
        context,
        widget.subjecttimetableId, widget.sectionId, widget.date.toString(),
        imagePath, // Pass all image paths to the API
      );
      if (response != null) {
        Future.microtask(() {
          setState(() {
            verifiedDetails = response;
            print('verifiedDetails<<<<<<<.......>>>>>>>>>${verifiedDetails}');
            print(verifiedDetails['message']);
            // print(verifiedDetails['message']['status']);
            Navigator.pop(context, true);
            // showCustomDialog(
            //     context,
            //     verifiedDetails['success'] == true
            //         ? verifiedDetails['message']
            //         : verifiedDetails['error']);
          });
        });
      } else {
        setState(() {
          resNok = response['message'] ?? 'Unknown error';
          print('error............heree');
        });
      }
      _saveAttendanceLog();
    } catch (e) {
      print("Error capturing image: $e");
    }
  }

  /// Convert CameraImage to InputImage for Google ML Kit
  InputImage _convertToInputImage(CameraImage image) {
    final WriteBuffer buffer = WriteBuffer();
    for (Plane plane in image.planes) {
      buffer.putUint8List(plane.bytes);
    }
    final bytes = buffer.done().buffer.asUint8List();
    final size = Size(image.width.toDouble(), image.height.toDouble());
    return InputImage.fromBytes(
      bytes: bytes,
      metadata: InputImageMetadata(
        size: size,
        rotation: InputImageRotation.rotation0deg,
        format: InputImageFormat.nv21,
        bytesPerRow: image.planes[0].bytesPerRow,
      ),
    );
  }

  /// Save attendance log with timestamp
  Future<void> _saveAttendanceLog() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final timestamp = DateTime.now().toString();
      final logEntry = 'Image captured at ${capturedImage!.path}\n'
          'Faces Detected: $totalFacesDetected\n'
          'Timestamp: $timestamp';
      setState(() {
        attendanceLog.add(logEntry);
      });
      print("Attendance Log Entry:\n$logEntry");
      await prefs.setStringList('attendance_log', attendanceLog);
    } catch (e) {
      print("Error saving attendance log: $e");
    }
  }

  /// Load previous attendance logs
  Future<void> _loadAttendanceLog() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        attendanceLog = prefs.getStringList('attendance_log') ?? [];
      });
    } catch (e) {
      print("Error loading attendance log: $e");
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    faceDetector.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<void>(
        future: _initializeCameraControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            final scale = 1 /
                (_cameraController!.value.aspectRatio *
                    MediaQuery.of(context).size.aspectRatio);
            return Column(
              children: [
                Stack(
                  children: [
                    if (_cameraController != null &&
                        _cameraController!.value.isInitialized)
                      Transform.scale(
                          scale: scale,
                          alignment: Alignment.topCenter,
                          child: CameraPreview(_cameraController!)),
                    if (capturedImage != null)
                      Transform.scale(
                        scale: scale,
                        alignment: Alignment.topCenter,
                        child: Image.file(
                          File(capturedImage!.path),
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    Positioned(
                        top: 20,
                        right: 0,
                        left: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    Estu.navigateBack(context);
                                  },
                                  child: Image.asset(
                                    Images.BACK_ICON,
                                    scale: 5,
                                    color: tWhite,
                                  )),
                              GestureDetector(
                                onTap: () {
                                  _toggleCamera();
                                  print('object');
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: tPrimaryColor),
                                  child: Icon(
                                    Icons.cameraswitch_sharp,
                                    color: tWhite,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ))
                  ],
                ),
                Row(
                  children: [
                    RotatedBox(
                      quarterTurns: 3, // Rotates the slider vertically
                      child: Slider(
                        activeColor: Colors
                            .green, // Color for the active portion of the slider
                        inactiveColor: Colors
                            .grey, // Color for the inactive portion of the slide
                        value: _currentZoomLevel,

                        min: _minZoomLevel,
                        max: _maxZoomLevel,
                        onChanged: (value) async {
                          setState(() {
                            _currentZoomLevel = value;
                          });
                          await _cameraController!.setZoomLevel(value);
                        },
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Button2(
                      width: 60.w,
                      height: 6.5.h,
                      borderSide: BorderSide(
                        color: tPrimaryColor,
                      ),
                      color: isRunning ? tWhite : tPrimaryColor,
                      textcolor: isRunning ? tBlack : tWhite,
                      bottonText: isRunning ? "Loading.." : 'Start',
                      onTap: (startLoading, stopLoading, btnState) async {
                        isRunning ? null : _startDetection();
                      },
                    ),
                  ],
                ),
              ],
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
