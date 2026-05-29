import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ChooseTimeDialog extends StatefulWidget {
  const ChooseTimeDialog({super.key});

  @override
  State<ChooseTimeDialog> createState() => _ChooseTimeDialogState();
}

class _ChooseTimeDialogState extends State<ChooseTimeDialog> {
  int step = 1;
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF363636),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: step == 1 ? _buildDateSelection() : _buildTimeSelection(),
    );
  }

  Widget _buildDateSelection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFF8687E7),
                onPrimary: Colors.white,
                surface: Color(0xFF363636),
                onSurface: Colors.white,
              ),
              dialogTheme: const DialogThemeData(
                backgroundColor: Color(0xFF363636),
              ),
            ),
            child: CalendarDatePicker(
              initialDate: selectedDate,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
              onDateChanged: (date) {
                setState(() {
                  selectedDate = date;
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Color(0xFF8687E7)),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8687E7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    step = 2;
                  });
                },
                child: const Text(
                  'Choose Time',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSelection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Choose Time',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(color: Colors.white24, thickness: 1, height: 32),

          SizedBox(
            height: 200,
            child: Theme(
              data: ThemeData.dark().copyWith(
                timePickerTheme: const TimePickerThemeData(
                  backgroundColor: Color(0xFF363636),
                  dialBackgroundColor: Color(0xFF272727),
                  dialHandColor: Color(0xFF8687E7),
                ),
              ),
              child: Builder(
                builder: (context) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildNumberScroll(
                        12,
                        selectedTime.hour % 12 == 0
                            ? 11
                            : (selectedTime.hour % 12) - 1,
                        (val) {
                          setState(() {
                            int actualHour = val + 1;
                            if (selectedTime.period == DayPeriod.pm &&
                                actualHour < 12) {
                              actualHour += 12;
                            } else if (selectedTime.period == DayPeriod.am &&
                                actualHour == 12) {
                              actualHour = 0;
                            }
                            selectedTime = TimeOfDay(
                              hour: actualHour,
                              minute: selectedTime.minute,
                            );
                          });
                        },
                        isHour: true,
                      ),
                      const Text(
                        ' : ',
                        style: TextStyle(color: Colors.white, fontSize: 24),
                      ),
                      _buildNumberScroll(60, selectedTime.minute, (val) {
                        setState(() {
                          selectedTime = TimeOfDay(
                            hour: selectedTime.hour,
                            minute: val,
                          );
                        });
                      }),
                      const SizedBox(width: 16),
                      _buildAMPMScroll(),
                    ],
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    step = 1;
                  });
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Color(0xFF8687E7)),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8687E7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onPressed: () {
                  Get.back(
                    result: DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      selectedDate.day,
                      selectedTime.hour,
                      selectedTime.minute,
                    ),
                  );
                },
                child: const Text(
                  'Save',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAMPMScroll() {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: const Color(0xFF272727),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ListWheelScrollView.useDelegate(
        itemExtent: 32,
        perspective: 0.005,
        diameterRatio: 1.2,
        physics: const FixedExtentScrollPhysics(),
        controller: FixedExtentScrollController(
          initialItem: selectedTime.period == DayPeriod.am ? 0 : 1,
        ),
        onSelectedItemChanged: (index) {
          setState(() {
            int newHour = selectedTime.hour;
            if (index == 0 && newHour >= 12) {
              newHour -= 12;
            } else if (index == 1 && newHour < 12) {
              newHour += 12;
            }
            selectedTime = TimeOfDay(
              hour: newHour,
              minute: selectedTime.minute,
            );
          });
        },
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: 2,
          builder: (context, index) {
            return Center(
              child: Text(
                index == 0 ? 'AM' : 'PM',
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNumberScroll(
    int count,
    int currentValue,
    ValueChanged<int> onChanged, {
    bool isHour = false,
  }) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: const Color(0xFF272727),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ListWheelScrollView.useDelegate(
        itemExtent: 32,
        perspective: 0.005,
        diameterRatio: 1.2,
        physics: const FixedExtentScrollPhysics(),
        controller: FixedExtentScrollController(initialItem: currentValue),
        onSelectedItemChanged: onChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: count,
          builder: (context, index) {
            int displayValue = isHour ? index + 1 : index;
            return Center(
              child: Text(
                displayValue.toString().padLeft(2, '0'),
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            );
          },
        ),
      ),
    );
  }
}
