import 'dart:async';

class Debouncer {
  Duration? delay;
  Timer? _timer;

  Debouncer({
    this.delay,
  });

  void call(void Function() callback) {
    _timer?.cancel();
    _timer = Timer(delay!, callback);
  }

  void dispose() {
    _timer?.cancel();
  }
}
