import 'package:app/core/utils/app_string.dart';
import 'package:app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomeScreen extends StatefulWidget {
  final String url;

  const HomeScreen({super.key, required this.url});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  WebViewController? _controller;

  // @override
  // void initState() {
  //   super.initState();
  //   if (widget.url.isNotEmpty) {
  //     _controller = WebViewController()
  //       ..setJavaScriptMode(JavaScriptMode.unrestricted)
  //       ..loadRequest(Uri.parse(widget.url));
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: BlocBuilder<SettingsCubit, String>(
        builder: (context, url) {
          if (url.isEmpty) {
            return const Center(
              child: Text(
                "No URL provided",
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 30,
                    fontFamily: AppString.fontFamily,
                    color: Colors.grey),
              ),
            );
          }
          if (_controller == null) {
            _controller = WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
              ..loadRequest(Uri.parse(url));
          } else {
            _controller!.loadRequest(Uri.parse(url));
          }
          return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      top: 80, left: 14.0, right: 14),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                        height: 550,
                        width: 500,
                        child: WebViewWidget(controller: _controller!)),
                  ),
                )
              ]);
        },
      ),
    );
  }
}
