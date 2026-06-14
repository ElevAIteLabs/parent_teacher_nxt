import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

class CustomTextFieldWidget extends StatelessWidget {
  final String labeltext;
  final String hintText;
  final label;
  final errorText;
  final inputFormatters;
  final validator;
  final TextInputType keyboardType;
  final bool isValid;
  final bool readOnly;
  final initialValue;
  final ValueChanged<String> onChanged;

  // final TextEditingController controller;

  CustomTextFieldWidget({
    this.label,
    this.validator,
    this.errorText,
    this.inputFormatters,
    required this.labeltext,
    required this.hintText,
    required this.keyboardType,
    required this.isValid,
    required this.readOnly,
    this.initialValue,
    required this.onChanged,
    // required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(36, 132, 58, 1).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    labeltext,
                    style: GoogleFonts.nunito(
                      color: Colors.black,
                       fontSize:isTab(context)?10.sp:  14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              flex: 6,
              child: TextFormField(
                
                  // controller: controller,
                  keyboardType: TextInputType.numberWithOptions(decimal: true), // Changed to support decimal
                  inputFormatters: [
                    inputFormatters ??
                        DecimalTextInputFormatter(), // Updated to use decimal formatter
                    MaxValueFormatter(
                        1000), // Custom formatter to restrict input to max value
                  ],
                  initialValue: initialValue,
                  readOnly: readOnly,
                  
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFF757575).withOpacity(0.1),
                      hintText: hintText,
                      labelStyle:TextStyle(
                           fontSize:isTab(context)?10.sp:  14.sp,
                        fontWeight: FontWeight.w600,
                        color: isValid ? Colors.grey : Colors.red,
                      ), 
                      hintStyle: TextStyle(
                           fontSize:isTab(context)?10.sp:  14.sp,
                        fontWeight: FontWeight.w600,
                        color: isValid ? Colors.grey : Colors.red,
                      ),
                      contentPadding:   EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 20.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide.none,
                      ),
                      errorText: errorText),
                  onChanged: onChanged,
                  validator: validator),
            ),
          ],
        ),
      ],
    );
  }
}

// New decimal input formatter
class DecimalTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Allow empty input
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Allow only digits and one decimal point
    final RegExp regExp = RegExp(r'^\d*\.?\d*$');
    
    if (regExp.hasMatch(newValue.text)) {
      // Ensure only one decimal point
      final parts = newValue.text.split('.');
      if (parts.length > 2) {
        return oldValue; // Reject if more than one decimal point
      }
      
      // Limit decimal places to 2 (you can adjust this)
      if (parts.length == 2 && parts[1].length > 2) {
        return oldValue;
      }
      
      return newValue;
    }
    
    return oldValue;
  }
}

class MaxValueFormatter extends TextInputFormatter {
  final double maxValue; // Changed to double to support decimal

  MaxValueFormatter(this.maxValue);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // If the new value is empty, allow it
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Try to parse the new value as a double
    double? doubleValue = double.tryParse(newValue.text);

    // If it's a valid number and within the allowed range, allow it
    if (doubleValue != null && doubleValue <= maxValue) {
      return newValue;
    }

    // Otherwise, keep the old value
    return oldValue;
  }
}