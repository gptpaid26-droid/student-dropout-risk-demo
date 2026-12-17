import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

const siteUrl = String.fromEnvironment(
  'SITE_URL',
  defaultValue: 'https://gptpaid26-droid.github.io/student-dropout-risk-demo/',
);

void main() => runApp(const RiskWebViewApp());

class RiskWebViewApp extends StatelessWidget {
  const RiskWebViewApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Student Risk Portal',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff315fe7)), useMaterial3: true),
        home: const PortalPage(),
      );
}

class PortalPage extends StatefulWidget {
  const PortalPage({super.key});

  @override
  State<PortalPage> createState() => _PortalPageState();
}

class _PortalPageState extends State<PortalPage> {
  late final WebViewController controller;
  int progress = 0;
  String? loadError;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onProgress: (value) => setState(() => progress = value),
        onPageStarted: (_) => setState(() => loadError = null),
        onWebResourceError: (error) {
          if (error.isForMainFrame == true) setState(() => loadError = 'Could not load the website. Check your internet connection and try again.');
        },
      ))
      ..loadRequest(Uri.parse(siteUrl));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Student Risk Portal'),
          actions: [IconButton(tooltip: 'Refresh', onPressed: () => controller.reload(), icon: const Icon(Icons.refresh))],
          bottom: progress < 100 ? PreferredSize(preferredSize: const Size.fromHeight(2), child: LinearProgressIndicator(value: progress == 0 ? null : progress / 100)) : null,
        ),
        body: loadError == null
            ? WebViewWidget(controller: controller)
            : Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(loadError!, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton(onPressed: () { setState(() => loadError = null); controller.reload(); }, child: const Text('Try again')),
              ]))),
      );
}
