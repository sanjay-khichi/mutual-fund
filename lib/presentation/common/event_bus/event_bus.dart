import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';

class EventBus {
  static EventBus? _instance;
  final List<Function(dynamic)> listeners = [];

  factory EventBus() {
    _instance ??= EventBus._();
    return _instance!;
  }

  EventBus._();

  Future<void> publish(dynamic event) async {
    for (var element in listeners) {
      await element(event);
    }

    RequestData requestData = event as RequestData;
    if (requestData.key == "access-key" && requestData.value != null) {
      _accessTokenStreamController.add(event.value.toString());
    } else if (event.key == "new-token" && requestData.value != null) {
      _refreshTokenStreamController.add(event.value);
    } else if (event.key == "test" && requestData.value != null) {
      commonSnackBar(requestData.value);
    }
  }

  Future<dynamic> subscribe(listener) async {
    listeners.add(listener);
  }

  void unsubscribe(void Function(dynamic) listener) {
    listeners.remove(listener);
  }

  final StreamController<String> _accessTokenStreamController = StreamController<String>.broadcast();

  Stream<String> get accessTokenStream => _accessTokenStreamController.stream;

  final StreamController<String> _refreshTokenStreamController = StreamController<String>.broadcast();

  Stream<String> get refreshTokenStream => _refreshTokenStreamController.stream;
}

class ClassB extends ChangeNotifier {
  void requestDataFromA() async {
    EventBus().publish(RequestData(key: "test", value: null));
  }
}

class RequestData {
  RequestData({this.key, this.value});
  String? key;
  dynamic value;
}
