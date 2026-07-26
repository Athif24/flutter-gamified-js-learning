import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoNodeWidget extends StatefulWidget {
  final String src;
  final BloomTheme t;
  const VideoNodeWidget({super.key, required this.src, required this.t});

  @override
  State<VideoNodeWidget> createState() => _VideoNodeWidgetState();
}

class _VideoNodeWidgetState extends State<VideoNodeWidget> {
  VideoPlayerController? _controller;
  bool _initialized = false;
  bool _playing = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    try {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.src));
      await _controller!.initialize();
      if (mounted) setState(() => _initialized = true);
    } catch (e) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        decoration: BoxDecoration(color: widget.t.bgSurface2),
        clipBehavior: Clip.antiAlias,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_off_rounded, color: widget.t.mutedText, size: (32).w),
                SizedBox(height: (8).w),
                Text(
                  'Video tidak dapat dimuat',
                  style: TextStyle(color: widget.t.mutedText, fontSize: (13).sp),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (!_initialized) {
      return Container(
        decoration: BoxDecoration(
          color: widget.t.bgSurface2,
        ),
        clipBehavior: Clip.antiAlias,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Center(
            child: CircularProgressIndicator(color: widget.t.primary),
          ),
        ),
      );
    }

    return Column(mainAxisSize: MainAxisSize.min, children: [
      Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: _controller!.value.aspectRatio,
            child: VideoPlayer(_controller!),
          ),
          Semantics(
            button: true,
            label: _playing ? 'Jeda video' : 'Putar video',
            child: GestureDetector(
              onTap: () {
                setState(() => _playing = !_playing);
                _playing ? _controller!.play() : _controller!.pause();
              },
              child: Container(
                width: (56).w,
                height: (56).w,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _playing
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: (32).w,
                ),
              ),
            ),
          ),
        ],
      ),
      VideoProgressIndicator(
        _controller!,
        allowScrubbing: true,
        padding: EdgeInsets.all((8).w),
        colors: VideoProgressColors(
          playedColor: widget.t.primary,
          bufferedColor: widget.t.primary.withValues(alpha: 0.3),
          backgroundColor: widget.t.bgSurface2,
        ),
      ),
    ]);
  }
}
