import 'dart:async';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const String _videoPath = 'assets/videos/splash_bg.mp4';
  static const double _logoSize = 220;
  static const double _logoShift = 50;

  late final VideoPlayerController _videoController;
  late final AnimationController _animationController;
  late final Animation<double> _taglineFade;
  late final Animation<double> _logoOffset;

  Timer? _revealTimer;
  Timer? _navigateTimer;

  @override
  void initState() {
    super.initState();

    _initVideo();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    final curve = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _taglineFade = Tween<double>(begin: 0.0, end: 1.0).animate(curve);
    _logoOffset = Tween<double>(begin: 0.0, end: -_logoShift).animate(curve);

    // 1 sec por logo upore uthbe + tagline ashbe
    _revealTimer = Timer(const Duration(seconds: 1), () {
      if (mounted) _animationController.forward();
    });

    // 3.5 sec por next screen
    _navigateTimer = Timer(const Duration(milliseconds: 3500), () {
      // TokenService ready hole:
      // if (TokenService.isLoggedIn()) {
      //   Get.offAllNamed(AppRoutes.NAVIGATIONBAR);
      // } else {
      //   Get.offAllNamed(AppRoutes.WELCOMESCREEN);
      // }
      if (mounted) Get.offAllNamed(AppRoutes.NAVIGATIONBAR);
    });
  }

  Future<void> _initVideo() async {
    _videoController = VideoPlayerController.asset(
      _videoPath,
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );

    try {
      await _videoController.initialize();
      await _videoController.setLooping(true);
      await _videoController.setVolume(0);
      await _videoController.play();
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint('Splash video load failed: $e');
    }
  }

  @override
  void dispose() {
    _revealTimer?.cancel();
    _navigateTimer?.cancel();
    _animationController.dispose();
    _videoController.dispose();
    super.dispose();
  }

  Widget _buildVideoBackground() {
    if (!_videoController.value.isInitialized) {
      // Video load hoar age fallback color
      return Container(color: const Color(0xFF3B7FBF));
    }

    // BoxFit.cover moto full screen fill korbe
    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _videoController.value.size.width,
          height: _videoController.value.size.height,
          child: VideoPlayer(_videoController),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B7FBF),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Video background
          _buildVideoBackground(),

          // 2. Logo + tagline
          Center(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, _) {
                return Transform.translate(
                  offset: Offset(0, _logoOffset.value),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        ImagesLink.logo,
                        width: _logoSize,
                        height: _logoSize,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 26),
                      Opacity(
                        opacity: _taglineFade.value,
                        child: Text(
                          'Where Luxury Meets\nKosher',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.cormorantGaramond(
                            color: Colors.white,
                            fontSize: 38,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}