import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shimmer/shimmer.dart';

// ✅ Add your LevelSelectPage import
import 'level_select_page.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> with TickerProviderStateMixin {
  late final AudioPlayer _player;
  late final AudioPlayer _tapPlayer;
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late AnimationController _bounceController;
  late AnimationController _wiggleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _showContent = false;
  bool _isButtonPressed = false;

  // Toddler-friendly fun elements
  final List<String> toddlerEmojis = ['🐶', '🐱', '🐻', '🦁', '🐸', '🐵', '🐰', '🦆', '🐨', '🦊', '🐷', '🐭'];
  final List<Color> softColors = [
    const Color(0xFFFFB3BA), // Soft pink
    const Color(0xFFBAE1FF), // Soft blue
    const Color(0xFFFFFFBA), // Soft yellow
    const Color(0xFFBAFFBA), // Soft green
    const Color(0xFFFFBAFF), // Soft purple
    const Color(0xFFFFD4BA), // Soft orange
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _player = AudioPlayer();
    _tapPlayer = AudioPlayer();
    _startIntroSequence();
  }

  void _initializeAnimations() {
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500), // Slower for toddlers
    )..repeat(reverse: true);

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500), // Slower entrance
    );

    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _wiggleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3), // Gentler slide
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.elasticOut,
    ));
  }

  void _startIntroSequence() async {
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() {
      _showContent = true;
    });
    _slideController.forward();
  }

  @override
  void dispose() {
    _player.dispose();
    _tapPlayer.dispose();
    _pulseController.dispose();
    _slideController.dispose();
    _bounceController.dispose();
    _wiggleController.dispose();
    super.dispose();
  }

  // Helper method to get responsive values
  double _getResponsiveValue({
    required BuildContext context,
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 600) {
      return mobile;
    } else if (screenWidth < 1200) {
      return tablet;
    } else {
      return desktop;
    }
  }

  // Helper method to check if device is tablet or larger
  bool _isTabletOrLarger(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600;
  }

  // Helper method to get screen size category
  String _getScreenSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 600) return 'mobile';
    if (screenWidth < 1200) return 'tablet';
    return 'desktop';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              _buildToddlerBackground(),
              ..._buildInteractiveElements(constraints),
              if (_showContent) _buildMainContent(constraints),
              _buildCornerElements(constraints),
            ],
          );
        },
      ),
    );
  }

  Widget _buildToddlerBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE6F3FF), // Very soft blue
            Color(0xFFE6FFFA), // Very soft mint
            Color(0xFFFFF0E6), // Very soft cream
            Color(0xFFFFE6F3), // Very soft pink
          ],
        ),
      ),
      child: CustomPaint(
        painter: ToddlerBackgroundPainter(),
        size: Size.infinite,
      ),
    );
  }

  List<Widget> _buildInteractiveElements(BoxConstraints constraints) {
    final screenSize = _getScreenSize(context);
    final animalCount = screenSize == 'mobile' ? 6 : (screenSize == 'tablet' ? 8 : 10);
    final padding = constraints.maxWidth * 0.1; // 10% padding from edges
    final availableWidth = constraints.maxWidth - (2 * padding);
    final availableHeight = constraints.maxHeight - (2 * padding);

    return List.generate(animalCount, (index) {
      final emoji = toddlerEmojis[index % toddlerEmojis.length];
      final color = softColors[index % softColors.length];

      return Positioned(
        left: padding + Random().nextDouble() * (availableWidth - 100), // Account for animal size
        top: padding + Random().nextDouble() * (availableHeight - 100),
        child: InteractiveAnimal(
          emoji: emoji,
          color: color,
          delay: index * 0.4,
          onTap: _playTapSound,
          size: _getResponsiveValue(
            context: context,
            mobile: 70,
            tablet: 85,
            desktop: 100,
          ),
        ),
      );
    });
  }

  Widget _buildMainContent(BoxConstraints constraints) {
    return Center(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth * 0.9, // 90% of screen width
                minHeight: constraints.maxHeight * 0.8, // Minimum 80% height
              ),
              child: IntrinsicHeight(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildToddlerTitle(),
                    SizedBox(height: constraints.maxHeight * 0.03),
                    _buildFunSubtitle(),
                    SizedBox(height: constraints.maxHeight * 0.05),
                    _buildBigStartButton(),
                    SizedBox(height: constraints.maxHeight * 0.04),
                    _buildSimpleFeatures(constraints),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToddlerTitle() {
    final titleFontSize = _getResponsiveValue(
      context: context,
      mobile: 24,
      tablet: 32,
      desktop: 40,
    );

    final titlePadding = _getResponsiveValue(
      context: context,
      mobile: 20,
      tablet: 40,
      desktop: 50,
    );

    return GestureDetector(
      onTap: () {
        _playTapSound();
        _wiggleController.forward().then((_) => _wiggleController.reverse());
      },
      child: AnimatedBuilder(
        animation: _wiggleController,
        builder: (context, child) {
          final wiggle = sin(_wiggleController.value * pi * 4) * 0.02;
          return Transform.rotate(
            angle: wiggle,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: titlePadding,
                vertical: titlePadding * 0.5,
              ),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.85,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFFB3E6), // Soft magenta
                    Color(0xFFB3E5FF), // Soft sky blue
                    Color(0xFFFFF0B3), // Soft yellow
                  ],
                ),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color: Colors.white,
                  width: _isTabletOrLarger(context) ? 6 : 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Shimmer.fromColors(
                baseColor: Colors.white,
                highlightColor: const Color(0xFFFFF0B3),
                child: Text(
                  '✨ LITTLE GENIUS SHAPES ✨',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w900,
                    letterSpacing: _isTabletOrLarger(context) ? 2 : 1,
                    shadows: const [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 8,
                        color: Colors.black26,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFunSubtitle() {
    final subtitleFontSize = _getResponsiveValue(
      context: context,
      mobile: 18,
      tablet: 24,
      desktop: 28,
    );

    final subtitlePadding = _getResponsiveValue(
      context: context,
      mobile: 20,
      tablet: 30,
      desktop: 35,
    );

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Transform.scale(
          scale: 1.0 + (_pulseController.value * 0.03), // Gentler pulse
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: subtitlePadding,
              vertical: subtitlePadding * 0.5,
            ),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.8,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: const Color(0xFFFFB3E6),
                width: _isTabletOrLarger(context) ? 4 : 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFB3E6).withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: Text(
              '🌈 Touch & Discover Magic! 🌈',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: subtitleFontSize,
                color: const Color(0xFF8B4A9C),
                fontWeight: FontWeight.bold,
                letterSpacing: _isTabletOrLarger(context) ? 1 : 0.5,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBigStartButton() {
    final buttonFontSize = _getResponsiveValue(
      context: context,
      mobile: 22,
      tablet: 28,
      desktop: 32,
    );

    final buttonPadding = _getResponsiveValue(
      context: context,
      mobile: 30,
      tablet: 50,
      desktop: 60,
    );

    final emojiSize = _getResponsiveValue(
      context: context,
      mobile: 28,
      tablet: 35,
      desktop: 40,
    );

    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _isButtonPressed = true;
        });
        _playTapSound();
      },
      onTapUp: (_) {
        setState(() {
          _isButtonPressed = false;
        });
        Future.delayed(const Duration(milliseconds: 150), _onStartPressed);
      },
      onTapCancel: () {
        setState(() {
          _isButtonPressed = false;
        });
      },
      child: AnimatedScale(
        scale: _isButtonPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: ScaleTransition(
          scale: Tween(begin: 0.97, end: 1.03).animate(
            CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: buttonPadding,
              vertical: buttonPadding * 0.5,
            ),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.8,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFB3FFB3), // Soft green
                  Color(0xFFB3E5FF), // Soft blue
                  Color(0xFFE6B3FF), // Soft purple
                ],
              ),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white,
                width: _isTabletOrLarger(context) ? 6 : 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: _isButtonPressed
                      ? const Color(0xFFB3FFB3).withOpacity(0.4)
                      : const Color(0xFFB3FFB3).withOpacity(0.6),
                  blurRadius: _isButtonPressed ? 15 : 25,
                  spreadRadius: _isButtonPressed ? 3 : 8,
                  offset: Offset(0, _isButtonPressed ? 5 : 12),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '🎈',
                  style: TextStyle(fontSize: emojiSize),
                ),
                SizedBox(width: buttonPadding * 0.4),
                Flexible(
                  child: Text(
                    'LET\'S PLAY!',
                    style: TextStyle(
                      fontSize: buttonFontSize,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: _isTabletOrLarger(context) ? 2 : 1,
                      shadows: const [
                        Shadow(
                          offset: Offset(2, 2),
                          blurRadius: 5,
                          color: Colors.black26,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: buttonPadding * 0.4),
                Text(
                  '🎨',
                  style: TextStyle(fontSize: emojiSize),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleFeatures(BoxConstraints constraints) {
    final features = [
      {'emoji': '🔴', 'label': 'SHAPES'},
      {'emoji': '🎨', 'label': 'COLORS'},
      {'emoji': '🎵', 'label': 'SOUNDS'},
    ];

    final featureSize = _getResponsiveValue(
      context: context,
      mobile: 70,
      tablet: 90,
      desktop: 110,
    );

    final emojiSize = _getResponsiveValue(
      context: context,
      mobile: 35,
      tablet: 40,
      desktop: 45,
    );

    final labelFontSize = _getResponsiveValue(
      context: context,
      mobile: 14,
      tablet: 16,
      desktop: 18,
    );

    final spacing = _getResponsiveValue(
      context: context,
      mobile: 15,
      tablet: 25,
      desktop: 35,
    );

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: spacing,
      runSpacing: 20,
      children: features.map((feature) {
        final index = features.indexOf(feature);
        return AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            final delay = index * 0.4;
            final animValue = (_pulseController.value + delay) % 1.0;
            return GestureDetector(
              onTap: () {
                _playTapSound();
                _bounceController.forward().then((_) => _bounceController.reverse());
              },
              child: Transform.translate(
                offset: Offset(0, sin(animValue * 2 * pi) * 6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: featureSize,
                      height: featureSize,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            Colors.white,
                            softColors[index % softColors.length],
                          ],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: _isTabletOrLarger(context) ? 4 : 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: softColors[index % softColors.length].withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          feature['emoji'] as String,
                          style: TextStyle(fontSize: emojiSize),
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.015),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: _isTabletOrLarger(context) ? 16 : 12,
                        vertical: _isTabletOrLarger(context) ? 6 : 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: softColors[index % softColors.length],
                          width: 3,
                        ),
                      ),
                      child: Text(
                        feature['label'] as String,
                        style: TextStyle(
                          color: softColors[index % softColors.length],
                          fontSize: labelFontSize,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildCornerElements(BoxConstraints constraints) {
    final cornerSize = _getResponsiveValue(
      context: context,
      mobile: 60,
      tablet: 70,
      desktop: 80,
    );

    final cornerOffset = _getResponsiveValue(
      context: context,
      mobile: 20,
      tablet: 30,
      desktop: 40,
    );

    final topOffset = _getResponsiveValue(
      context: context,
      mobile: 50,
      tablet: 60,
      desktop: 70,
    );

    final bottomOffset = _getResponsiveValue(
      context: context,
      mobile: 50,
      tablet: 60,
      desktop: 70,
    );

    return Stack(
      children: [
        // Top corners with gentle bouncing animals
        Positioned(
          top: topOffset,
          left: cornerOffset,
          child: _buildBouncingAnimal('🦋', 0, cornerSize),
        ),
        Positioned(
          top: topOffset,
          right: cornerOffset,
          child: _buildBouncingAnimal('🌻', 1, cornerSize),
        ),
        // Bottom corners
        Positioned(
          bottom: bottomOffset,
          left: cornerOffset,
          child: _buildBouncingAnimal('🐝', 2, cornerSize),
        ),
        Positioned(
          bottom: bottomOffset,
          right: cornerOffset,
          child: _buildBouncingAnimal('🌺', 3, cornerSize),
        ),
      ],
    );
  }

  Widget _buildBouncingAnimal(String emoji, int index, double size) {
    final emojiSize = _getResponsiveValue(
      context: context,
      mobile: 30,
      tablet: 35,
      desktop: 40,
    );

    return GestureDetector(
      onTap: () {
        _playTapSound();
        _bounceController.forward().then((_) => _bounceController.reverse());
      },
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final offset = sin((_pulseController.value + index * 0.3) * 2 * pi) * 8;
          return Transform.translate(
            offset: Offset(0, offset),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: softColors[index % softColors.length].withOpacity(0.9),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: _isTabletOrLarger(context) ? 4 : 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: softColors[index % softColors.length].withOpacity(0.5),
                    blurRadius: 15,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  emoji,
                  style: TextStyle(fontSize: emojiSize),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _playTapSound() async {
    try {
      await _tapPlayer.play(AssetSource('assets/sounds/click.wav'));
    } catch (e) {
      print('Error playing tap sound: $e');
    }
  }

  // ✅ Updated with correct sound path
  void _onStartPressed() async {
    try {
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.setVolume(0.4);
      await _player.play(AssetSource('assets/sounds/bg_music.wav'));
    } catch (e) {
      print('Error playing background music: $e');
    }

    _slideController.reverse().then((_) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LevelSelectPage()),
      );
    });
  }
}

// Custom painter for toddler-friendly background
class ToddlerBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    _drawSoftClouds(canvas, size);
    _drawFriendlySun(canvas, size);
    _drawGentleRainbow(canvas, size);
    _drawSoftStars(canvas, size);
  }

  void _drawSoftClouds(Canvas canvas, Size size) {
    final cloudPaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final clouds = [
      {'x': size.width * 0.15, 'y': size.height * 0.12},
      {'x': size.width * 0.75, 'y': size.height * 0.08},
      {'x': size.width * 0.85, 'y': size.height * 0.85},
      {'x': size.width * 0.05, 'y': size.height * 0.88},
    ];

    // Scale cloud size based on screen size
    final baseCloudSize = (size.width + size.height) / 120;

    for (final cloud in clouds) {
      double x = cloud['x']! as double;
      double y = cloud['y']! as double;

      // Draw softer, fluffier clouds
      for (int i = 0; i < 5; i++) {
        canvas.drawCircle(
          Offset(x + i * (baseCloudSize * 0.6), y + sin(i * 0.5) * 5),
          baseCloudSize + i * 2,
          cloudPaint,
        );
      }
    }
  }

  void _drawFriendlySun(Canvas canvas, Size size) {
    double sunX = size.width * 0.88;
    double sunY = size.height * 0.12;
    final sunRadius = (size.width + size.height) / 80; // Responsive sun size

    // Soft sun face
    final sunPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFFF0B3),
          const Color(0xFFFFE066),
        ],
      ).createShader(Rect.fromCircle(center: Offset(sunX, sunY), radius: sunRadius));

    canvas.drawCircle(Offset(sunX, sunY), sunRadius, sunPaint);

    // Gentle sun rays
    final rayPaint = Paint()
      ..color = const Color(0xFFFFE066).withOpacity(0.8)
      ..strokeWidth = size.width / 200 // Responsive stroke width
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rayLength = sunRadius * 1.5;
    for (int i = 0; i < 8; i++) {
      double angle = (i * pi / 4);
      canvas.drawLine(
        Offset(sunX + (sunRadius + 5) * cos(angle), sunY + (sunRadius + 5) * sin(angle)),
        Offset(sunX + rayLength * cos(angle), sunY + rayLength * sin(angle)),
        rayPaint,
      );
    }

    // Happy face with responsive features
    final facePaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.fill;

    final eyeSize = sunRadius / 8;
    final eyeOffset = sunRadius / 3;

    // Eyes
    canvas.drawCircle(Offset(sunX - eyeOffset, sunY - eyeOffset), eyeSize, facePaint);
    canvas.drawCircle(Offset(sunX + eyeOffset, sunY - eyeOffset), eyeSize, facePaint);

    // Smile
    final smilePaint = Paint()
      ..color = Colors.black87
      ..strokeWidth = sunRadius / 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(sunX, sunY + sunRadius / 4),
        width: sunRadius,
        height: sunRadius * 0.8,
      ),
      0,
      pi,
      false,
      smilePaint,
    );
  }

  void _drawGentleRainbow(Canvas canvas, Size size) {
    double centerX = size.width * 0.5;
    double centerY = size.height * 0.35;
    final baseRadius = size.width * 0.25; // Responsive rainbow size

    final softColors = [
      const Color(0xFFFFB3B3), // Soft red
      const Color(0xFFFFD4B3), // Soft orange
      const Color(0xFFFFFFC8), // Soft yellow
      const Color(0xFFB3FFB3), // Soft green
      const Color(0xFFB3E5FF), // Soft blue
      const Color(0xFFE6B3FF), // Soft purple
    ];

    final strokeWidth = size.width / 80; // Responsive stroke width

    for (int i = 0; i < softColors.length; i++) {
      final paint = Paint()
        ..color = softColors[i].withOpacity(0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(centerX, centerY),
          width: baseRadius + i * (strokeWidth * 1.5),
          height: baseRadius + i * (strokeWidth * 1.5),
        ),
        pi * 0.15,
        pi * 0.7,
        false,
        paint,
      );
    }
  }

  void _drawSoftStars(Canvas canvas, Size size) {
    final starPaint = Paint()
      ..color = const Color(0xFFFFF0B3).withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final stars = [
      {'x': size.width * 0.1, 'y': size.height * 0.2},
      {'x': size.width * 0.9, 'y': size.height * 0.3},
      {'x': size.width * 0.2, 'y': size.height * 0.7},
      {'x': size.width * 0.8, 'y': size.height * 0.8},
    ];

    final starSize = (size.width + size.height) / 200; // Responsive star size

    for (final star in stars) {
      double x = star['x']! as double;
      double y = star['y']! as double;

      // Draw simple star shape
      Path starPath = Path();
      for (int i = 0; i < 5; i++) {
        double angle = (i * 2 * pi / 5) - pi / 2;
        double radius = i % 2 == 0 ? starSize : starSize * 0.5;
        double pointX = x + radius * cos(angle);
        double pointY = y + radius * sin(angle);

        if (i == 0) {
          starPath.moveTo(pointX, pointY);
        } else {
          starPath.lineTo(pointX, pointY);
        }
      }
      starPath.close();
      canvas.drawPath(starPath, starPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// Interactive animal widget for toddlers - Now with responsive size
class InteractiveAnimal extends StatefulWidget {
  final String emoji;
  final Color color;
  final double delay;
  final VoidCallback onTap;
  final double size;

  const InteractiveAnimal({
    required this.emoji,
    required this.color,
    required this.delay,
    required this.onTap,
    required this.size,
    super.key,
  });

  @override
  State<InteractiveAnimal> createState() => _InteractiveAnimalState();
}

class _InteractiveAnimalState extends State<InteractiveAnimal>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _scaleController;
  late AnimationController _wiggleController;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4 + Random().nextInt(3)), // Slower floating
    );

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300), // Gentler scale
    );

    _wiggleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _offsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(
        (Random().nextDouble() - 0.5) * 0.15, // Gentler movement
        -0.08,
      ),
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.85,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOut,
    ));

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).round()), () {
      if (mounted) {
        _floatController.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    _scaleController.dispose();
    _wiggleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Responsive emoji size based on container size
    final emojiSize = widget.size * 0.47;
    final borderWidth = widget.size > 80 ? 4.0 : 3.0;

    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _scaleController.forward();
        _wiggleController.forward().then((_) => _wiggleController.reverse());
        widget.onTap();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _scaleController.reverse();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _scaleController.reverse();
      },
      child: AnimatedBuilder(
        animation: Listenable.merge(
            [_floatController, _scaleController, _wiggleController]),
        builder: (context, child) {
          final wiggle = sin(_wiggleController.value * pi * 6) * 0.05;
          return SlideTransition(
            position: _offsetAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Transform.rotate(
                angle: wiggle,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        Colors.white,
                        widget.color,
                        widget.color.withOpacity(0.9),
                      ],
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: borderWidth),
                    boxShadow: [
                      BoxShadow(
                        color: widget.color.withOpacity(0.5),
                        blurRadius: _isPressed ? 12 : 20,
                        spreadRadius: _isPressed ? 2 : 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      widget.emoji,
                      style: TextStyle(fontSize: emojiSize),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}