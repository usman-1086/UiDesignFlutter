import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:ui_design/utils/app_background.dart';
import 'package:intl/intl.dart' show DateFormat;

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {

  late double screenHeight = MediaQuery.sizeOf(context).height;
  late double screenWidth = MediaQuery.sizeOf(context).width;

  String formattedDate = DateFormat('dd MMM').format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return AppBackground(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            children: [

              SizedBox(
                height: screenHeight * 0.01,
              ),

              Center(
                child: Text("Manage your time",style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 24
                ),),
              ),

              SizedBox(
                height: screenHeight * 0.04,
              ),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(30),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withAlpha(20)),
                ),
                child: TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: DateTime.now(),

                  weekNumbersVisible: false,

                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
                    leftChevronIcon: Icon(Icons.chevron_left, color: Colors.lightBlue),
                    rightChevronIcon: Icon(Icons.chevron_right, color: Colors.lightBlue),
                  ),

                  calendarStyle: CalendarStyle(
                    defaultTextStyle: TextStyle(color: Colors.white),
                    weekendTextStyle: TextStyle(color: Colors.lightBlue),
                    outsideDaysVisible: true,
                    outsideTextStyle: TextStyle(color: Colors.white24),

                    selectedDecoration: BoxDecoration(
                      color: Colors.lightBlue,
                      shape: BoxShape.circle,
                    ),

                  ),

                  calendarBuilders: CalendarBuilders(
                    weekNumberBuilder: (context, weekNumber) {
                      return Container(
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            weekNumber.toString(),
                            style: TextStyle(color: Colors.white54),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              SizedBox(
                height: screenHeight * 0.05,
              ),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      "Set task for ${formattedDate}",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: screenHeight * 0.013),
                            decoration: BoxDecoration(
                              color:  Color(0xFF0A1931),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              "Task",
                              style: TextStyle(color: Colors.white54),
                            ),
                          ),
                        ),
                         SizedBox(width: screenWidth * 0.03),
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: screenHeight * 0.013),
                            decoration: BoxDecoration(
                              color: Colors.lightBlueAccent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Text(
                                "submit",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )


            ],
          ),
        ),
    );
  }
}
