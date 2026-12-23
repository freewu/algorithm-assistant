import 'dart:async';

import 'package:flutter/foundation.dart';

/// 动画演示的通用播放器：持有帧数与当前帧，负责播放 / 暂停 / 单步 / 回退。
///
/// 帧列表由各演示自己生成，播放器只保存下标并按速度推进。
class StepPlayer extends ChangeNotifier {
  StepPlayer({this.speed = 1.0});

  int _totalFrames = 0;
  int _index = 0;
  bool _playing = false;
  double speed;
  Timer? _timer;

  int get totalFrames => _totalFrames;

  /// 当前帧下标（0 为初始状态）。
  int get index => _index;

  /// 总步数（帧数 - 1）。
  int get totalSteps => _totalFrames > 1 ? _totalFrames - 1 : 0;

  bool get isPlaying => _playing;

  bool get hasFrames => _totalFrames > 0;

  bool get canStepForward => _index < _totalFrames - 1;

  bool get canStepBack => _index > 0;

  bool get atEnd => _totalFrames > 0 && _index >= _totalFrames - 1;

  /// 载入新的帧序列并回到起点。
  void load(int frames, {bool autoPlay = false}) {
    _stopTimer();
    _totalFrames = frames < 0 ? 0 : frames;
    _index = 0;
    _playing = false;
    notifyListeners();
    if (autoPlay && _totalFrames > 1) play();
  }

  /// 回到起点并停止播放。
  void reset() {
    _stopTimer();
    _index = 0;
    _playing = false;
    notifyListeners();
  }

  void togglePlay() {
    if (_playing) {
      pause();
    } else {
      play();
    }
  }

  void play() {
    if (_totalFrames <= 1) return;
    // 播到末尾后再按播放，从头重播。
    if (_index >= _totalFrames - 1) _index = 0;
    _playing = true;
    _scheduleNext();
    notifyListeners();
  }

  void pause() {
    _stopTimer();
    if (!_playing) return;
    _playing = false;
    notifyListeners();
  }

  /// 前进一步；播放中手动单步会先暂停。
  void stepForward() {
    _stopTimer();
    _playing = false;
    if (_index < _totalFrames - 1) _index++;
    notifyListeners();
  }

  /// 后退一步；播放中手动回退会先暂停。
  void stepBack() {
    _stopTimer();
    _playing = false;
    if (_index > 0) _index--;
    notifyListeners();
  }

  void jumpTo(int index) {
    final target = index.clamp(0, _totalFrames > 0 ? _totalFrames - 1 : 0);
    if (target == _index) return;
    _stopTimer();
    _playing = false;
    _index = target;
    notifyListeners();
  }

  /// 在帧列表末尾追加新帧后调用：定位到追加前的最后一帧并向后播放。
  void appendFrom(
    int previousTotal,
    int newTotal, {
    bool autoPlay = true,
  }) {
    _stopTimer();
    _totalFrames = newTotal < 0 ? 0 : newTotal;
    if (_totalFrames == 0) {
      _index = 0;
      _playing = false;
      notifyListeners();
      return;
    }
    _index = (previousTotal - 1).clamp(0, _totalFrames - 1);
    _playing = false;
    if (autoPlay && _index < _totalFrames - 1) {
      _playing = true;
      _scheduleNext();
    }
    notifyListeners();
  }

  void setSpeed(double value) {
    final next = value.clamp(0.25, 16.0).toDouble();
    if (next == speed) return;
    speed = next;
    if (_playing) _scheduleNext();
    notifyListeners();
  }

  void _scheduleNext() {
    _stopTimer();
    final ms = (600 / speed).round().clamp(30, 4000);
    _timer = Timer(Duration(milliseconds: ms), _tick);
  }

  void _tick() {
    if (!_playing) return;
    if (_index >= _totalFrames - 1) {
      _playing = false;
      notifyListeners();
      return;
    }
    _index++;
    if (_index >= _totalFrames - 1) {
      _playing = false;
      notifyListeners();
      return;
    }
    notifyListeners();
    _scheduleNext();
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}
