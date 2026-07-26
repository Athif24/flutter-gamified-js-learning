import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IframeWidget extends StatefulWidget {
  final String src;
  final BloomTheme t;
  const IframeWidget({super.key, required this.src, required this.t});

  @override
  State<IframeWidget> createState() => _IframeWidgetState();
}

class _IframeWidgetState extends State<IframeWidget> {
  late final WebViewController _controller;
  bool _loading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) {
          if (mounted) { setState(() => _loading = false); }
        },
        onWebResourceError: (_) {
          if (mounted) { setState(() {
            _loading = false;
            _hasError = true;
          }); }
        },
      ))
      ..loadRequest(Uri.parse(widget.src));
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all((24).w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.videocam_off_rounded, size: (48).w, color: widget.t.mutedText),
              SizedBox(height: (12).w),
              Text(
                'Konten tidak dapat dimuat',
                style: GoogleFonts.nunito(
                  color: widget.t.mutedText,
                  fontWeight: FontWeight.w600,
                  fontSize: (14).sp,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }
    return Stack(children: [
      WebViewWidget(controller: _controller),
      if (_loading)
        const Center(child: CircularProgressIndicator()),
    ]);
  }
}
