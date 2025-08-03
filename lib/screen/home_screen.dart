import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pomodoro/config/app_colors.dart';
import 'package:pomodoro/config/app_strings.dart';
import 'package:pomodoro/config/enum.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int countPomodoro = 0;
  Timer? timer;
  int seconds = 1500;

  void switchToNextSession() {
    if (pomodoroState == Pomodoro.work) {
      countPomodoro++;
      if (countPomodoro % 4 == 0) {
        pomodoroState = Pomodoro.longBreak;
        seconds = 900;
      } else {
        pomodoroState = Pomodoro.shortBreak;
        seconds = 300;
      }
    } else {
      pomodoroState = Pomodoro.work;
      seconds = 1500;
    }
  }

  void resetTimer() {
    timer?.cancel();
    setState(() {
      pomodoroState = Pomodoro.work;
      seconds = 5;
      countPomodoro = 0;
    });
  }

  void pomodoro() {
    if (timer != null && timer!.isActive) return;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (seconds > 0) {
          seconds--;
        } else {
          timer.cancel();
          switchToNextSession();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    int displayMinutes = seconds~/60;
    int displaySeconds = seconds % 60;
    Color? backgroundC;
    String title = "";
    String buttonText = "";
    switch (pomodoroState) {
      case Pomodoro.work:
        backgroundC = AppColors.redColor;
        title = AppString.startToWork;
        buttonText = AppString.startToWork;
      case Pomodoro.longBreak:
        backgroundC = AppColors.greenColor;
        title = AppString.longBreak;
        buttonText = AppString.startRest;
      case Pomodoro.shortBreak:
        backgroundC = AppColors.greenColor;
        title = AppString.shortBreak;
        buttonText = AppString.startRest;
    }
    return Scaffold(
      backgroundColor:
          backgroundC,
      appBar: AppBar(
        backgroundColor:
            backgroundC,
        centerTitle: true,
        title: Text(
          AppString.pomodoroTitle,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 32,
            color: AppColors.whiteColor,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 100),
          Text(
            title,
            style: TextStyle(color: AppColors.whiteColor, fontSize: 20),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Container(
              width: double.infinity,
              height: 250,
              color: AppColors.whiteColorShade,
              child: Center(
                child: Text(
                  "$displayMinutes : $displaySeconds",
                  style: TextStyle(
                    color: AppColors.blackColor,
                    fontSize: 100,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.only(left: 15, right: 15),
            child: GestureDetector(
              onTap: () {
                pomodoro();
              },
              child: Container(
                width: double.infinity,
                height: 80,
                color: AppColors.whiteColorShade,
                child: Center(
                  child: Text(
                    buttonText,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
