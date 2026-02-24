import 'dart:async';

import 'package:flutter/material.dart';

class TimerViewModel extends ChangeNotifier {
  bool _isPlaying = false;

  Timer? timer;
  Duration _duration = Duration.zero;

  bool get isPlaying => _isPlaying;
  Duration get duration => _duration;

  void startTimer(int initialMinutes, ValueNotifier<bool> isPause) {
    _duration = Duration.zero;
    _isPlaying = true;
    notifyListeners();

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (isPause.value) return;

      if (duration.inMinutes < initialMinutes) {
        _duration += Duration(seconds: 1);
        notifyListeners();
      } else {
        stopTimer();
      }
    });
  }

  void stopTimer() {
    _isPlaying = false;
    timer?.cancel();
    notifyListeners();
  }
}
