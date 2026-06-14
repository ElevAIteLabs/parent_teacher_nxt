import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class datePickerwidget extends StatefulWidget {
  const datePickerwidget({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  State<datePickerwidget> createState() => _datePickerwidgetState();
}

class _datePickerwidgetState extends State<datePickerwidget> {
  String _selectedDate = 'Tap to select date';

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2015),
      lastDate: DateTime(2020),
    );
    if (d != null)
      setState(() {
        _selectedDate = new DateFormat.yMMMMd("en_US").format(d);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(width: 1.0, color: tBlack),
                left: BorderSide(width: 1.0, color: tBlack),
                right: BorderSide(width: 1.0, color: tBlack),
                bottom: BorderSide(width: 1.0, color: tBlack),
              ),
              borderRadius: BorderRadius.all(Radius.circular(5))),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                InkWell(
                  child: Text(_selectedDate,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: tBlack)),
                  onTap: () {
                    _selectDate(context);
                  },
                ),
                IconButton(
                  icon: Icon(Icons.calendar_today),
                  tooltip: 'Tap to open date picker',
                  onPressed: () {
                    _selectDate(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
