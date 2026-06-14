// import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/upload_marksheet_textfild.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:google_fonts/google_fonts.dart';

// class CustomListViewWidget extends StatelessWidget {
//   final bool isValid;
//   final TextEditingController sub1Controller;
//   final TextEditingController sub2Controller;
//   final TextEditingController sub3Controller;
//   final TextEditingController sub4Controller;
//   final TextEditingController sub5Controller;
//   final TextEditingController sub6Controller;

//   CustomListViewWidget({
//     required this.isValid,
//     required this.sub1Controller,
//     required this.sub2Controller,
//     required this.sub3Controller,
//     required this.sub4Controller,
//     required this.sub5Controller,
//     required this.sub6Controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       physics: ScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: 2, // Number of items in the list
//       itemBuilder: (context, index) {
//         return Container(
//           margin: EdgeInsets.symmetric(vertical: 10),
//           padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
//           decoration: BoxDecoration(
//             color: Colors.green.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Text(
//                     "Hindi",
//                     style: GoogleFonts.nunito(
//                       color: Colors.green,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),
//               CustomTextFieldWidget(
//                 keyboardType: TextInputType.number,
//                 label: "P.T",
//                 hintText: isValid ? 'Enter a Marks' : 'Invalid input',
//                 isValid: isValid,
//                 readOnly: false,
//                 color: Colors.grey,
//                 controller: sub1Controller,
//               ),
//               SizedBox(height: 10),
//               CustomTextFieldWidget(
//                 keyboardType: TextInputType.number,
//                 label: "N.B.S",
//                 hintText: isValid ? 'Enter a Marks' : 'Invalid input',
//                 isValid: isValid,
//                 readOnly: false,
//                 color: Colors.grey,
//                 controller: sub2Controller,
//               ),
//               SizedBox(height: 10),
//               CustomTextFieldWidget(
//                 keyboardType: TextInputType.number,
//                 label: "S.A 1",
//                 hintText: isValid ? 'Enter a Marks' : 'Invalid input',
//                 isValid: isValid,
//                 readOnly: false,
//                 color: Colors.grey,
//                 controller: sub3Controller,
//               ),
//               SizedBox(height: 10),
//               CustomTextFieldWidget(
//                 keyboardType: TextInputType.number,
//                 label: "S.E.A",
//                 hintText: isValid ? 'Enter a Marks' : 'Invalid input',
//                 isValid: isValid,
//                 readOnly: false,
//                 color: Colors.grey,
//                 controller: sub4Controller,
//               ),
//               SizedBox(height: 10),
//               CustomTextFieldWidget(
//                 keyboardType: TextInputType.number,
//                 label: "Total",
//                 hintText: isValid ? '100' : 'Invalid input',
//                 isValid: isValid,
//                 readOnly: true,
//                 color: Colors.grey,
//                 controller: sub5Controller,
//               ),
//               SizedBox(height: 10),
//               CustomTextFieldWidget(
//                 keyboardType: TextInputType.text,
//                 label: "Grade",
//                 hintText: isValid ? 'A' : 'Invalid input',
//                 isValid: isValid,
//                 readOnly: false,
//                 color: Colors.blue,
//                 controller: sub6Controller,
//               ),
//               SizedBox(height: 10),
//               Consumer<PartnerProvider>(builder: (context, provider, _) {
//                 return GestureDetector(
//                   onTap: provider.storeMarksheetUrl != null ? () {} : () async {
//                     FocusManager.instance.primaryFocus?.unfocus();
//                     // Your bottom sheet and image upload logic here
//                   },
//                   child: UploadMarksheetContainer(provider: provider),
//                 );
//               }),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// class UploadMarksheetContainer extends StatelessWidget {
//   final PartnerProvider provider;

//   const UploadMarksheetContainer({required this.provider});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: 45,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey, width: 1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: provider.storeMarksheetUrl != null
//           ? Stack(
//               children: [
//                 Center(
//                   child: Image.network(
//                     provider.storeMarksheetUrl.toString(),
//                     width: MediaQuery.of(context).size.width * 0.7,
//                     filterQuality: FilterQuality.high,
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//                 Positioned(
//                   right: 0,
//                   child: GestureDetector(
//                     onTap: () {
//                       provider.storeMarsheetImage(null);
//                     },
//                     child: CircleAvatar(
//                       backgroundColor: Colors.red,
//                       radius: 10,
//                       child: Icon(
//                         Icons.clear,
//                         color: Colors.white,
//                         size: 15,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             )
//           : Padding(
//               padding: EdgeInsets.symmetric(horizontal: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(Icons.upload),
//                       SizedBox(width: 10),
//                       Text(
//                         'Upload Mark-sheet',
//                         style: GoogleFonts.nunito(
//                           color: Colors.grey,
//                           fontSize: 10,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Text(
//                     'Browse files',
//                     style: GoogleFonts.nunito(
//                       color: Colors.blue,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }
