class SocketConfig {
  const SocketConfig({this.host = '', this.port = 0});

  final String host;
  final int port;

  bool get isConfigured => host.isNotEmpty && port >= 1 && port <= 65535;
}
