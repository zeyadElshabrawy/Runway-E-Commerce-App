import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class AssetVideoWidget extends StatefulWidget {
  final String videoPath;
  final double? width;  // عرض الفيديو (اختياري)
  final double? height;  // طول الفيديو (افتراضي 250)

  const AssetVideoWidget({
    super.key,
    this.videoPath = 'assets/videos/vid3.mp4',
    this.width = double.infinity, // يجعل العرض يأخذ الشاشة كاملة افتراضياً
    this.height = 530, // يجعل العرض يأخذ الشاشة كاملة افتراضياً
    // this.height = 500.0,          // الارتفاع الافتراضي
  });

  @override
  State<AssetVideoWidget> createState() => _AssetVideoWidgetState();
}

class _AssetVideoWidgetState extends State<AssetVideoWidget> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath);

    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      setState(() {});
      _controller.setLooping(true); // إعادة الفيديو تلقائياً
      _controller.play(); // تشغيل تلقائي
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return SizedBox(
            width: widget.width,
            height: widget.height,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // لجعل الفيديو يملأ المساحة المحددة بدون تشويه
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover, // يمكنك تغييرها لـ BoxFit.contain إذا لا تريد قص أي جزء
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),
                // زر التشغيل والإيقاف عند الضغط
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (_controller.value.isPlaying) {
                        _controller.pause();
                      } else {
                        _controller.play();
                      }
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: _controller.value.isPlaying ? 0.0 : 1.0,
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black45,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            size: 50.0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          // مؤشر التحميل بنفس الأبعاد لمنع القفز في الواجهة (Layout Shift)
          return SizedBox(
            width: widget.width,
            height: widget.height,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}