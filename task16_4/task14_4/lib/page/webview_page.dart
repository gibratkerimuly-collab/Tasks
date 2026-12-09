import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

enum MenuOptions { clearCache, clearCookies }

class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _webController;
  double _progress = 0;

  bool isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
  if (didPop) return;

  if (await _webController.canGoBack()) {
    await _webController.goBack();
  } else {
    log('Нет записи в истории');
  }
},
      child: Scaffold(
        appBar: AppBar(
          title: const Text('WebView'),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () async {
                if (await _webController.canGoBack()) {
                  await _webController.goBack();
                } else {
                  log('Нет записи в истории');
                }
                return;
              },
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: () async {
                if (await _webController.canGoForward()) {
                  await _webController.goForward();
                } else {
                  log('Нет записи в истории');
                }
                return;
              },
            ),
            IconButton(
              icon: const Icon(Icons.replay),
              onPressed: () => _webController.reload(),
            ),
            PopupMenuButton<MenuOptions>(
              onSelected: (value) {
                switch (value) {
                  case MenuOptions.clearCache:
                    break;
                  case MenuOptions.clearCookies:
                    break;
                }
              },
              itemBuilder: (context) => <PopupMenuItem<MenuOptions>>[
                const PopupMenuItem(
                  value: MenuOptions.clearCache,
                  child: Text('Удалить кеш'),
                ),
                const PopupMenuItem(
                  value: MenuOptions.clearCookies,
                  child: Text('Удалить Cookies'),
                ),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            LinearProgressIndicator(
              value: _progress,
              color: Colors.red,
              backgroundColor: Colors.black,
            ),
            Expanded(
              child: WebView(
                javascriptMode: JavascriptMode.unrestricted,
                initialUrl: 'https://flutter.dev',
                onWebViewCreated: (controller) {
                  _webController = controller;
                },
                onProgress: (progress) {
                  if (mounted) {
                    setState(() => _progress = progress / 100);
                  }
                },
                onPageStarted: (url) {
                  log('Новый сайт: $url');
                  // if (url.contains('https://flutter.dev')) {
                  //   Future.delayed(const Duration(microseconds: 300), () {
                  //     _webController.runJavascript(
                  //       "document.getElementsByTagName('footer')[0].style.display='none'",
                  //     );
                  //   }); // Future.delayed
                  // }
                },
                onPageFinished: (url) {
                  log('Страница полностью загружена');
                  if (url.contains('https://m.facebook.com/')) {
                    if (isSubmitting) {
                      _webController.loadUrl('https://m.facebook.com/');
                      isSubmitting = false;
                    }
                  }
                },
                navigationDelegate: (request) {
                  if (request.url.startsWith('https://m.youtube.com')) {
                    log('Навигация заблокирована к $request');
                    return NavigationDecision.prevent;
                  }
                  log('Навигация разрешена к $request');
                  return NavigationDecision.navigate;
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.next_plan, size: 32),
          onPressed: () async {
            const email = 'dias.niyazaly@jihc.edu.kz';
            const pass = 'Aa123456+';

            _webController.runJavascript(
              "document.getElementById('m_login_email').value='$email'",
            );

            _webController.runJavascript(
              "document.getElementById('m_login_password').value='$pass'",
            );

            await Future.delayed(const Duration(seconds: 1));
            isSubmitting = true;
            await _webController.runJavascript("document.forms[0].submit()");
            // final currentUrl = await _webController.currentUrl();
            // log('Предыдущий сайт: $currentUrl');
            // _webController.loadUrl('https://www.youtube.com');
            // _webController.runJavascript(
            //   "document.getElementsByTagName('footer')[0].style.display='none'",
            // );
          },
        ),
      ),
    );
  }
}