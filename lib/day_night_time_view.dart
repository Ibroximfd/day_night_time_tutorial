// ignore_for_file: deprecated_member_use

import 'package:day_night_time_picker/day_night_time_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DayNightTime extends StatefulWidget {
  const DayNightTime({super.key});

  @override
  _DayNightTimeState createState() => _DayNightTimeState();
}

class _DayNightTimeState extends State<DayNightTime> {
  @override
  Widget build(BuildContext context) {
    Time time = Time(hour: 8, minute: 0);

    return Scaffold(
      appBar: AppBar(title: const Text("Day Night Time")),
      backgroundColor: Colors.blueGrey[900],
      body: Center(
        child: CupertinoButton(
          color: Colors.lightGreen,
          onPressed: () {
            Navigator.of(context).push(
              showPicker(
                context: context,
                value: time,
                onChange: (val) {
                  setState(() {
                    time = val;
                  });
                },
                minuteInterval: TimePickerInterval.FIVE,
                disableHour: false,
                disableMinute: false,
                minMinute: 0,
                maxMinute: 59,
                onChangeDateTime: (DateTime dateTime) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${dateTime.hour}:${dateTime.minute}"),
                      duration: const Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                elevation: 5.0,
              ),
            );
          },
          child: const Text(
            "Open Time Of Day",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}
