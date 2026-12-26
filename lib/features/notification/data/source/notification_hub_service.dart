import 'package:flutter/foundation.dart';
import 'package:signalr_netcore/signalr_client.dart';

class NotificationHubService {
  HubConnection? _connection;

  final String hubUrl;
  final Future<String?> Function() getToken;

  final void Function(Map<String, dynamic>? payload) onNotification;

  NotificationHubService({
    required this.hubUrl,
    required this.getToken,
    required this.onNotification,
  });

  Future<void> connect() async {
    if (_connection?.state == HubConnectionState.Connected) return;

    debugPrint('SIGNALR connecting to: $hubUrl');

    _connection = HubConnectionBuilder()
        .withUrl(
          hubUrl,
          options: HttpConnectionOptions(
            accessTokenFactory: () async => await getToken() ?? '',
          ),
        )
        .withAutomaticReconnect()
        .build();

    _connection!.on('ReceiveNotification', (args) {
      debugPrint('SIGNALR received: $args');
      Map<String, dynamic>? payload;
      try {
        payload = Map<String, dynamic>.from(args![0] as Map);
      } catch (_) {}
      onNotification(payload);
    });

    _connection!.onclose(({error}) => debugPrint('SIGNALR closed: $error'));
    _connection!.onreconnected(({connectionId}) {
      debugPrint('SIGNALR reconnected');
      onNotification(null);
    });

    try {
      await _connection!.start();
      debugPrint('SIGNALR connected');
    } catch (e) {
      debugPrint('SIGNALR connect error: $e');
    }
  }

  Future<void> disconnect() async {
    await _connection?.stop();
    _connection = null;
  }
}