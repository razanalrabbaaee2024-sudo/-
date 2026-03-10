import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset('assets/video/Jordan.mp4')
      ..initialize().then((_) {
        _controller.setLooping(true); // 🔁 يعيد الفيديو تلقائي
        _controller.play(); // ▶ يشغل الفيديو مباشرة
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('فيديو سياحي'),
          backgroundColor: Colors.brown,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange.shade300, Colors.red.shade800],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // الفيديو
                _controller.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: VideoPlayer(_controller),
                        ),
                      )
                    : Container(
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),

                const SizedBox(height: 16),

                const Text(
                  'فيديو تعريفي عن السياحة في الأردن',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                            color: Colors.black54,
                            offset: Offset(1, 1),
                            blurRadius: 2)
                      ]),
                ),

                const SizedBox(height: 8),

                const Text(
                  'يعرض هذا الفيديو أهم المعالم السياحية في الأردن مثل البتراء، '
                  'وادي رم، البحر الميت، جرش، وجبل نيبو، مع معلومات مختصرة عن كل معلم.',
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 14, color: Colors.white, shadows: [
                    Shadow(
                        color: Colors.black54,
                        offset: Offset(1, 1),
                        blurRadius: 2)
                  ]),
                ),

                const SizedBox(height: 24),

                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _controller.value.isPlaying
                          ? _controller.pause()
                          : _controller.play();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 12)),
                  icon: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                  ),
                  label: Text(
                    _controller.value.isPlaying
                        ? 'إيقاف الفيديو'
                        : 'تشغيل الفيديو',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
