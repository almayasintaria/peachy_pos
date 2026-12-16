import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PeachyPosApp());
}

class PeachyPosApp extends StatelessWidget {
  const PeachyPosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Peachy POS',
      home: PeachyWebViewPage(),
    );
  }
}

class PeachyWebViewPage extends StatefulWidget {
  const PeachyWebViewPage({super.key});

  @override
  State<PeachyWebViewPage> createState() => _PeachyWebViewPageState();
}

class _PeachyWebViewPageState extends State<PeachyWebViewPage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('http://peachypos.infinityfree.io'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}