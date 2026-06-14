import 'package:flutter/material.dart';
import '../utils/secure_screen.dart';
import 'skill_tyro_homepage.dart'; // Import SkillTyroHomepageScreen

class ExamplePage extends StatefulWidget {
  @override
  _ExamplePageState createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  @override
  void initState() {
    super.initState();
    SecureScreen.enableSecureScreen(); // Enable secure screen
  }

  @override
  void dispose() {
    SecureScreen.disableSecureScreen(); // Disable secure screen
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Close Assessment"),
        content: Text("Are you sure you want to close the assessment?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false), // Stay on page
            child: Text("No"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true); // Close dialog
              Navigator.of(context).pushReplacement(MaterialPageRoute(
                builder: (context) => SkillTyroHomepageScreen(
                  studntDetails: {}, // Pass appropriate student details
                ),
              ));
            },
            child: Text("Yes"),
          ),
        ],
      ),
    ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop, // Handle back button press
      child: Scaffold(
        appBar: AppBar(title: Text("Secure Screen Example")),
        body: Center(child: Text("This screen is secure.")),
      ),
    );
  }
}
