import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';
import '../api_services/totorixApiServices/totorixConstants.dart';
import '../constants/imageConstant.dart';
import '../globalFuctions/globalFunctions.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AddmitionInquaryPage extends StatefulWidget {
  const AddmitionInquaryPage({super.key});

  @override
  State<AddmitionInquaryPage> createState() => _AddmitionInquaryPageState();
}

class _AddmitionInquaryPageState extends State<AddmitionInquaryPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _studentNameController = TextEditingController();
  final TextEditingController _parentNameController = TextEditingController();
  final TextEditingController _nextClassController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _previousClassController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  void dispose() {
    // _nameController.dispose();
    // _emailController.dispose();
    // _phoneController.dispose();
    // _addressController.dispose();

    _searchController.dispose();
    _scrollController.dispose(); // Dispose of the ScrollController
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
     DateTime today = DateTime.now();
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: today,
    );
    if (selectedDate != null) {
      setState(() {
        _dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
      });
    }
  }

  List<dynamic> campusData = [];
  bool isLoading = true;
  bool isLoadingtwo = true;
  bool showDropdown = false;
  var institideID;
  @override
  void initState() {
    super.initState();
    fetchCampusDetails(''); // Provide an initial search key
    // submitCampusDetails(''); // Provide an initial search key
  }

  Future<void> fetchCampusDetails(String searchKey) async {
    const String url = tutorixBaseUrl + 'api/v1/parent/campus';
    try {
      final Map<String, String> body = {'search_key': searchKey};

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Debug: Print the full response
        print('Full Response: $data');
        print('Full Response: $data[id]');

        setState(() {
          campusData =
              data['data'] ?? []; // Use 'data' key instead of 'message'
          isLoading = false;
          print('Full Response: $data');
          print('Full Response: $data[id]');
        });
      } else {
        print('Failed to fetch data. Status code: ${response.statusCode}');
        print('Error: ${response.body}');
        setState(() {
          campusData = [];
          isLoading = false;
        });
      }
    } catch (e) {
      print('An error occurred: $e');
      setState(() {
        campusData = [];
        isLoading = false;
      });
    }
  }

  void _onSearchChanged(String value) {
    if (value.isNotEmpty) {
      fetchCampusDetails(value); // Fetch campuses with search query
    } else {
      setState(() {
        campusData = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 backgroundColor: tBackground ,
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0.0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          title: Text(
            'Admission Enquiry',
            style: GoogleFonts.nunito(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 15.sp,
                fontWeight: FontWeight.w700),
          ),
          leading: GestureDetector(
            onTap: () {
              Estu.navigateBack(context);
            },
            child: Container(
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  scale: 4,
                  color: tPrimaryColor,
                )),
          ),
        ),
        body: campusData.isNotEmpty != null
            ? Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            'kindly fill in the details to submit your enquiry.',style: GoogleFonts.nunito(
        color: Colors.black,
        fontSize: isTab(context) ? 9.sp : 11.sp,
        fontWeight: FontWeight.w600,
      ),),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Select Campus Name",
                        ),
                        SizedBox(height: 2),
                        TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                                vertical: isTab(context) ? 12 : 12,
                                horizontal: isTab(context) ? 15 : 15),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: tGray.withOpacity(0.6), width: 1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: tGray.withOpacity(0.6), width: 1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: tGray.withOpacity(0.6), width: 1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: tGray.withOpacity(0.6), width: 1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            // labelText: 'Search Campus',
                            filled: true,
                            hintText: 'Search Campus',
                            fillColor: tWhite,
                            border: OutlineInputBorder(),
                            suffixIcon: isLoading
                                ? SpinKitFadingCircle(
                                    color: Colors.blue,
                                    size: 20.0, // Adjust the size
                                  )
                                : Icon(Icons.search),

                            // ),
                          ),
                          onChanged: _onSearchChanged,
                          onTap: () {
                            setState(() {
                              showDropdown = true; // Show dropdown when tapped
                            });
                          },
                        ),
                        if (showDropdown && campusData.isNotEmpty)
                          Container(
                            decoration: BoxDecoration(
                                color: tWhite,
                                boxShadow: [tBoxShadow],
                                borderRadius: BorderRadius.circular(10)),
                            // height:22.h,
                            constraints: BoxConstraints(
                                maxHeight: 300), // Limit dropdown height
                            child: Scrollbar(
                              thumbVisibility:
                                  true, // Ensure scrollbar is visible
                              trackVisibility:
                                  true, // Optional: Show scrollbar track
                              thickness: 6.0, // Width of the scrollbar
                              radius: Radius.circular(8.0), // Rounded scrollbar
                              controller: _scrollController,
                              scrollbarOrientation: ScrollbarOrientation
                                  .right, // Place scrollbar on the left
                              child: ListView.builder(
                                controller: _scrollController,
                                shrinkWrap: true, // Adjust size to fit content
                                physics:
                                    ClampingScrollPhysics(), // Prevent nested scroll conflicts
                                itemCount: campusData.length,
                                itemBuilder: (context, index) {
                                  final campusName = campusData[index][
                                          'name_of_the_educational_Institution'] ??
                                      'Unknown Name';

                                  return ListTile(
                                    title: Text(campusName),
                                    onTap: () {
                                      setState(() {
                                        _searchController.text =
                                            campusName; // Set selected name in TextField
                                        showDropdown = false; // Hide dropdown

                                        print(campusData[index][
                                            'name_of_the_educational_Institution']);
                                        print(
                                            campusData[index]['institute_id']);
                                        institideID =
                                            campusData[index]['institute_id'];
                                      });
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Parent Name",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: false,
                          controllers: _parentNameController,
                          hinttext: 'Enter Full Name of Parent/Guardian',
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter full name of parent/guardian';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Student Name",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: false,
                          controllers: _studentNameController,
                          hinttext: 'Enter Full Name of student',
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter full name of student';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Next Class",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: false,
                          controllers: _nextClassController,
                          hinttext: 'Next Class(e.g. Grade 5)',
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your Next Class';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Previous Class",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: false,
                          controllers: _previousClassController,
                          hinttext: 'Enter Last Completed Class(e.g. Grade 4)',
                          keyboardtype: TextInputType.text,
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your Last Completed Class';
                            }

                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Date Of Birth",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: true,
                          controllers: _dateController,
                          hinttext: _dateController.text.isEmpty
                              ? 'Select Date Of Birth'
                              : _dateController.text,
                          suffixIcon: Icon(Icons.calendar_month_outlined),
                          // Make the field non-editable
                          onTap: () =>
                              _selectDate(context), // Trigger date selection
                          // validators: (value) {
                          //   if (value == null || value.isEmpty) {
                          //     return 'Please select a date';
                          //   }
                          //   return null;
                          // },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Email Address",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: false,
                          controllers: _emailController,
                          hinttext: 'Enter your email address',
                          keyboardtype: TextInputType.emailAddress,
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email address';
                            } else if (!RegExp(
                                    r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}")
                                .hasMatch(value)) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Contact Number",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(RegExp(
                              "[0-9]",
                            )),
                            LengthLimitingTextInputFormatter(10),
                          ],
                          readOnly: false,
                          controllers: _phoneController,
                          hinttext: 'Enter 10-digit contact number',
                          keyboardtype: TextInputType.phone,
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your contact number';
                            } else if (!RegExp(r"^\d{10}$").hasMatch(value)) {
                              return 'Please enter a valid 10-digit Contact number';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextLabelInquiry(
                          text: "Address",
                        ),
                        SizedBox(height: 2),
                        CustomTextFormFieldinqury(
                          readOnly: false,
                          controllers: _addressController,
                          hinttext:
                              'Enter Full Address(e.g. House No.Street, City, ZIP Code)',
                          maxLines: 4,
                          keyboardtype: TextInputType.text,
                          validators: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter full address';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                ),
              )
            : Container(
                child: Text("Campus Not Found!"),
              ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Container(
            margin: EdgeInsets.only(bottom: 10),
            width: 50.w, // Set width to control the size
            height: 6.h, // Set height for better appearance
            child: GestureDetector(
              onTap: () async {
                if (_formKey.currentState!.validate()) {
                  // Collect all data into a map
                  Map<String, String> formData = {
                    "Student Name": _studentNameController.text.isNotEmpty
                        ? _studentNameController.text
                        : "Not Provided",
                    "Parent Name": _parentNameController.text.isNotEmpty
                        ? _parentNameController.text
                        : "Not Provided",
                    "Next Class": _nextClassController.text.isNotEmpty
                        ? _nextClassController.text
                        : "Not Provided",
                    "Date of Birth": _dateController.text.isNotEmpty
                        ? _dateController.text
                        : "Not Provided",
                    "Phone Number": _phoneController.text.isNotEmpty
                        ? _phoneController.text
                        : "Not Provided",
                    "Previous Class": _previousClassController.text.isNotEmpty
                        ? _previousClassController.text
                        : "Not Provided",
                    "Email": _emailController.text.isNotEmpty
                        ? _emailController.text
                        : "Not Provided",
                    "Address": _addressController.text.isNotEmpty
                        ? _addressController.text
                        : "Not Provided",
                  };

                  print("Form Data: $formData");

                  // API call to submit data
                  setState(() {
                    isLoadingtwo = true;
                  });
// const String url = tutorixBaseUrl + 'api/v1/parent/campus';
                  const String url =
                      tutorixBaseUrl + 'api/v1/parent/submit-enquiry';
 
                  final Map<String, String> apiBody = {
                    'campus_id': institideID.toString(), // Example campus ID
                    'student_name': _studentNameController.text,
                    'parent_name': _parentNameController.text,
                    'next_class': _nextClassController.text,
                    'dob': _dateController.text,
                    'contact_no': _phoneController.text,
                    'previous_class': _previousClassController.text,
                    'address': _addressController.text,
                    'email': _emailController.text,
                  };

                  try {
                    final response = await http.post(
                      Uri.parse(url),
                      headers: {'Content-Type': 'application/json'},
                      body: jsonEncode(apiBody),
                    );

                    if (response.statusCode == 200) {
                      final data = jsonDecode(response.body);
                      // ScaffoldMessenger.of(context).showSnackBar(
                      // SnackBar(
                      //     content: Text('Inquiry submitted successfully!')),
                      // );
                      print('Response: $data');

                      Estu.navigateBack(context);
                      await _showSuccessPopup(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to submit inquiry.')),
                      );
                      print('Error: ${response.body}');
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('An error occurred: $e')),
                    );
                    print('An error occurred: $e');
                  } finally {
                    setState(() {
                      isLoadingtwo = false;
                    });

                    // Clear the form fields
                    _studentNameController.clear();
                    _parentNameController.clear();
                    _nextClassController.clear();
                    _dateController.clear();
                    _phoneController.clear();
                    _previousClassController.clear();
                    _emailController.clear();
                    _addressController.clear();
                  }
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color:  tPrimaryColor ,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Submit",
                    style: GoogleFonts.nunito(
                        color: tWhite,
                        fontSize: isTab(context) ? 14.sp : 16.sp,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            )));
  }
}

class CustomTextFormFieldinqury extends StatelessWidget {
  const CustomTextFormFieldinqury(
      {Key? key,
      this.hinttext,
      this.hintStyle,
      this.labelText,
      this.controllers,
      this.suffixStyle,
      this.suffixIcon,
      this.contentPadding,
      this.style,
      this.inputFormatters,
      this.suffixText,
      this.prefix,
      this.prefixicon,
      this.keyboardtype,
      this.validators,
      this.maxLines,
      this.readOnly,
      this.onChanged,
      this.onTap})
      : super(key: key);
  final hinttext;
  final controllers;
  final prefix;
  final keyboardtype;
  final prefixicon;
  final hintStyle;
  final inputFormatters;
  final contentPadding;
  final style;
  final suffixStyle;
  final suffixText;
  final labelText;
  final suffixIcon;
  final readOnly;

  final validators;
  final maxLines;
  final VoidCallback? onTap;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(
          fontSize: isTab(context) ? 10.sp : 12.sp,
          color: tBlack,
          fontWeight: FontWeight.w400),
      validator: validators,
      maxLines: maxLines,
      readOnly: readOnly,
      controller: controllers,
      onTap: onTap,
      onChanged: onChanged,
      keyboardType: keyboardtype,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        errorStyle: TextStyle(
            fontSize: isTab(context) ? 8.sp : 10.sp,
            color: tBlack,
            fontWeight: FontWeight.w500),
        hintStyle: TextStyle(
            fontSize: isTab(context) ? 9.sp : 11.sp,
            color: tGray,
            fontWeight: FontWeight.w400),
        hintText: hinttext,
        prefix: prefix,
        prefixIcon: prefixicon,
        labelText: labelText,
        labelStyle: TextStyle(
            height: 0.1,
            fontSize: isTab(context) ? 10.sp : 12.sp,
            fontWeight: FontWeight.w600,
            color: tGray),
        suffixStyle: suffixStyle,
        suffixIcon: suffixIcon,
        suffixText: suffixText,
        fillColor: tWhite,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12.0),
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
            vertical: isTab(context) ? 12 : 12,
            horizontal: isTab(context) ? 15 : 15),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tGray.withOpacity(0.6), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tGray.withOpacity(0.6), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tGray.withOpacity(0.6), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tGray.withOpacity(0.6), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

class CustomTextLabelInquiry extends StatelessWidget {
  final String text;

  const CustomTextLabelInquiry({Key? key, required this.text})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.nunito(
        color: Colors.black,
        fontSize: isTab(context) ? 9.sp : 11.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

Future<void> _showSuccessPopup(BuildContext context) async {
  await showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: tWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          '🎉 Inquiry Submitted!',
          style: TextStyle(
            fontWeight: FontWeight.bold,
        fontSize: isTab(context) ? 10.sp : 16.sp,
            color: Colors.green,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Thank you for submitting your admission inquiry! \n\n'
              'We’ve received your details and will get back to you soon.',
          
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: isTab(context) ? 9.sp : 11.sp,),
            ),
            SizedBox(height: 20),
            Icon(Icons.check_circle, color: Colors.green, size:  isTab(context) ? 40 :   50),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(
              'OK',
              style: TextStyle(color: Colors.green,   fontSize: isTab(context) ? 9.sp : 11.sp,),
            ),
          ),
        ],
      );
    },
  );
}
