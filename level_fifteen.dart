import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';

// Import the universal level manager
import 'core/level_manager.dart';

// --- Placeholder for game_components.dart ---
// This would typically be in its own file.

enum ShapeType {
  circle, square, triangle, rectangle, diamond, heart, star, pentagon, hexagon, oval, semicircle, trapezoid
}

class ShapeData {
  final ShapeType type;
  final Color color;
  final String name;

  ShapeData({required this.type, required this.color, required this.name});
}
// --- End Placeholder ---


// Responsive Helper Class
class ResponsiveHelper {
  static double getResponsiveSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final screenDiagonal = math.sqrt(screenWidth * screenWidth + screenHeight * screenHeight);

    // Base diagonal for standard phone (375x812 iPhone X)
    const baseDiagonal = 896.0;
    return baseSize * (screenDiagonal / baseDiagonal);
  }

  static double getFontSize(BuildContext context, double baseSize) {
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    return getResponsiveSize(context, baseSize) * textScaleFactor;
  }

  static EdgeInsets getResponsivePadding(BuildContext context, double base) {
    return EdgeInsets.all(getResponsiveSize(context, base));
  }

  static EdgeInsets getResponsiveSymmetricPadding(BuildContext context, double horizontal, double vertical) {
    return EdgeInsets.symmetric(
      horizontal: getResponsiveSize(context, horizontal),
      vertical: getResponsiveSize(context, vertical),
    );
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide >= 600;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  static double getScreenRatio(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return size.width / size.height;
  }
}

// Enhanced Galaxy Background Painter
class UltimateGalaxyBackgroundPainter extends CustomPainter {
  final double animation;

  UltimateGalaxyBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawSpaceBackground(canvas, size);
    _drawStars(canvas, size);
    _drawNebulae(canvas, size);
    _drawPlanets(canvas, size);
    _drawShootingStars(canvas, size);
    _drawGalaxySpiral(canvas, size);
    _drawCosmicDust(canvas, size);
    _drawEnergyWaves(canvas, size);
    _drawCosmicRings(canvas, size);
  }

  void _drawSpaceBackground(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final gradient = RadialGradient(
      center: Alignment.center,
      radius: 1.8,
      colors: [
        Color(0xFF0A0A2E), // Deep navy
        Color(0xFF1A0B3D), // Dark purple
        Color(0xFF2D1B69), // Medium purple
        Color(0xFF4A148C), // Rich purple
        Color(0xFF0F0F23), // Almost black
      ],
      stops: [0.0, 0.2, 0.5, 0.8, 1.0],
    );

    final paint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);
  }

  void _drawStars(Canvas canvas, Size size) {
    final starPaint = Paint()..style = PaintingStyle.fill;
    final stars = List.generate(150, (i) => {
      'x': (i * 37.0) % size.width,
      'y': (i * 71.0) % size.height,
      'size': 0.8 + (i % 5) * 0.4,
      'twinkle': i % 6,
    });
    final starColors = [
      Colors.white, Colors.blue.shade100, Colors.yellow.shade100,
      Colors.purple.shade100, Colors.cyan.shade100, Colors.pink.shade100,
    ];
    for (int i = 0; i < stars.length; i++) {
      double twinkle = math.sin(animation * 4 + i * 0.3) * 0.5 + 0.5;
      double x = stars[i]['x']! as double;
      double y = stars[i]['y']! as double;
      double size = stars[i]['size']! as double;
      int colorIndex = stars[i]['twinkle']! as int;
      starPaint.color = starColors[colorIndex].withOpacity(twinkle);
      _drawTwinklingStar(canvas, Offset(x, y), size * twinkle, starPaint);
    }
  }

  void _drawTwinklingStar(Canvas canvas, Offset center, double size, Paint paint) {
    for (int i = 0; i < 8; i++) {
      double angle = i * math.pi / 4;
      double length = (i % 2 == 0) ? size * 3 : size * 1.5;
      canvas.drawLine(
        Offset(center.dx + length * math.cos(angle), center.dy + length * math.sin(angle)),
        Offset(center.dx - length * math.cos(angle), center.dy - length * math.sin(angle)),
        paint..strokeWidth = 1..style = PaintingStyle.stroke,
      );
    }
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(center, size * 1.5, paint);
  }

  void _drawNebulae(Canvas canvas, Size size) {
    final nebulae = [
      {'x': size.width * 0.15, 'y': size.height * 0.25, 'color': Colors.purple, 'size': 100.0},
      {'x': size.width * 0.75, 'y': size.height * 0.15, 'color': Colors.blue, 'size': 90.0},
      {'x': size.width * 0.85, 'y': size.height * 0.7, 'color': Colors.pink, 'size': 80.0},
      {'x': size.width * 0.1, 'y': size.height * 0.8, 'color': Colors.cyan, 'size': 85.0},
      {'x': size.width * 0.5, 'y': size.height * 0.5, 'color': Colors.indigo, 'size': 120.0},
      {'x': size.width * 0.3, 'y': size.height * 0.1, 'color': Colors.teal, 'size': 70.0},
    ];
    for (int i = 0; i < nebulae.length; i++) {
      double drift = math.sin(animation * 0.4 + i * 0.8) * 25;
      double pulse = math.sin(animation * 0.6 + i) * 0.3 + 0.7;
      double x = (nebulae[i]['x']! as double) + drift;
      double y = nebulae[i]['y']! as double;
      Color color = nebulae[i]['color']! as Color;
      double nebulaSize = (nebulae[i]['size']! as double) * pulse;
      final nebulaPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withOpacity(0.4), color.withOpacity(0.2),
            color.withOpacity(0.05), Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: nebulaSize));
      canvas.drawCircle(Offset(x, y), nebulaSize, nebulaPaint);
    }
  }

  void _drawPlanets(Canvas canvas, Size size) {
    final planets = [
      {'x': size.width * 0.1, 'y': size.height * 0.15, 'size': 30.0, 'color': Colors.red},
      {'x': size.width * 0.9, 'y': size.height * 0.3, 'size': 25.0, 'color': Colors.orange},
      {'x': size.width * 0.05, 'y': size.height * 0.6, 'size': 35.0, 'color': Colors.blue},
      {'x': size.width * 0.95, 'y': size.height * 0.8, 'size': 28.0, 'color': Colors.green},
      {'x': size.width * 0.2, 'y': size.height * 0.9, 'size': 22.0, 'color': Colors.purple},
    ];
    for (int i = 0; i < planets.length; i++) {
      double orbit = math.sin(animation * 0.25 + i * 1.2) * 20;
      double x = (planets[i]['x']! as double) + orbit;
      double y = planets[i]['y']! as double;
      double planetSize = planets[i]['size']! as double;
      Color color = planets[i]['color']! as Color;
      final planetPaint = Paint()
        ..shader = RadialGradient(
          center: Alignment(-0.3, -0.3),
          colors: [
            Colors.white.withOpacity(0.4), color.withOpacity(0.9),
            color.withOpacity(0.6), color.withOpacity(0.3),
          ],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: planetSize));
      canvas.drawCircle(Offset(x, y), planetSize, planetPaint);
      if (planetSize > 25) {
        final ringPaint = Paint()..color = Colors.white.withOpacity(0.3)..style = PaintingStyle.stroke..strokeWidth = 2;
        canvas.drawOval(Rect.fromCenter(center: Offset(x, y), width: planetSize * 2.2, height: planetSize * 0.4), ringPaint);
        canvas.drawOval(Rect.fromCenter(center: Offset(x, y), width: planetSize * 2.6, height: planetSize * 0.5), ringPaint..strokeWidth = 1.5);
      }
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    final meteorPaint = Paint()..style = PaintingStyle.stroke..strokeWidth = 4..strokeCap = StrokeCap.round;
    for (int i = 0; i < 4; i++) {
      double progress = (animation * 0.4 + i * 0.25) % 1.0;
      double x = size.width * progress;
      double y = size.height * (0.1 + i * 0.25) + math.sin(progress * math.pi * 8) * 60;
      final meteorColors = [Colors.cyan, Colors.white, Colors.yellow, Colors.pink];
      meteorPaint.color = meteorColors[i].withOpacity(1.0 - progress);
      for (int j = 0; j < 12; j++) {
        double trailX = x - j * 25;
        double trailY = y + j * 10;
        double trailOpacity = (1.0 - progress) * (1.0 - j * 0.08);
        if (trailOpacity > 0 && trailX > 0) {
          meteorPaint.color = meteorColors[i].withOpacity(trailOpacity);
          meteorPaint.strokeWidth = 4 - j * 0.2;
          canvas.drawLine(Offset(trailX, trailY), Offset(trailX - 20, trailY + 8), meteorPaint);
        }
      }
    }
  }

  void _drawGalaxySpiral(Canvas canvas, Size size) {
    final spiralPaint = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.5;
    final center = Offset(size.width * 0.5, size.height * 0.5);
    for (int arm = 0; arm < 4; arm++) {
      final path = Path();
      bool first = true;
      for (double t = 0; t < 5 * math.pi; t += 0.08) {
        double radius = t * 6;
        double angle = t + arm * math.pi / 2 + animation * 0.15;
        double x = center.dx + radius * math.cos(angle);
        double y = center.dy + radius * math.sin(angle);
        if (x >= 0 && x <= size.width && y >= 0 && y <= size.height) {
          if (first) {
            path.moveTo(x, y);
            first = false;
          } else {
            path.lineTo(x, y);
          }
        }
      }
      double opacity = 0.15 - arm * 0.02;
      spiralPaint.color = Colors.white.withOpacity(opacity);
      canvas.drawPath(path, spiralPaint);
    }
  }

  void _drawCosmicDust(Canvas canvas, Size size) {
    final dustPaint = Paint()..style = PaintingStyle.fill;
    final dustParticles = List.generate(300, (i) => {
      'x': (i * 43.0) % size.width, 'y': (i * 67.0) % size.height,
      'size': 0.3 + (i % 4) * 0.2,
    });
    for (int i = 0; i < dustParticles.length; i++) {
      double drift = math.sin(animation * 1.2 + i * 0.05) * 3;
      double x = (dustParticles[i]['x']! as double) + drift;
      double y = dustParticles[i]['y']! as double;
      double dustSize = dustParticles[i]['size']! as double;
      dustPaint.color = Colors.white.withOpacity(0.08);
      canvas.drawCircle(Offset(x, y), dustSize, dustPaint);
    }
  }

  void _drawEnergyWaves(Canvas canvas, Size size) {
    final wavePaint = Paint()..style = PaintingStyle.stroke..strokeWidth = 2;
    for (int wave = 0; wave < 3; wave++) {
      double waveOffset = animation * 2 + wave * 2;
      Path wavePath = Path();
      for (double x = 0; x <= size.width; x += 10) {
        double y = size.height * 0.5 +
            math.sin((x / size.width) * 4 * math.pi + waveOffset) * 40 +
            math.sin((x / size.width) * 8 * math.pi + waveOffset * 0.5) * 20;
        if (x == 0) wavePath.moveTo(x, y); else wavePath.lineTo(x, y);
      }
      double opacity = 0.1 - wave * 0.02;
      wavePaint.color = Colors.cyan.withOpacity(opacity);
      canvas.drawPath(wavePath, wavePaint);
    }
  }

  void _drawCosmicRings(Canvas canvas, Size size) {
    final ringPaint = Paint()..style = PaintingStyle.stroke..strokeWidth = 3;
    final center = Offset(size.width * 0.5, size.height * 0.5);
    for (int ring = 0; ring < 5; ring++) {
      double pulse = math.sin(animation * 1.5 + ring * 0.8) * 0.3 + 0.7;
      double radius = (ring + 1) * 60 * pulse;
      double opacity = (0.15 - ring * 0.02) * pulse;
      ringPaint.color = Colors.purple.withOpacity(opacity);
      canvas.drawCircle(center, radius, ringPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Galaxy Mascot Widget
class GalaxyMascot extends StatefulWidget {
  final double animation;
  final int score;
  final int timeRemaining;

  const GalaxyMascot({
    Key? key,
    required this.animation,
    required this.score,
    required this.timeRemaining,
  }) : super(key: key);

  @override
  _GalaxyMascotState createState() => _GalaxyMascotState();
}

class _GalaxyMascotState extends State<GalaxyMascot> {
  @override
  Widget build(BuildContext context) {
    final responsiveSize = ResponsiveHelper.getResponsiveSize(context, 80.0);
    return SizedBox(
      width: responsiveSize,
      height: responsiveSize,
      child: CustomPaint(
        painter: GalaxyMascotPainter(
          animation: widget.animation,
          score: widget.score,
          timeRemaining: widget.timeRemaining,
        ),
      ),
    );
  }
}

// Galaxy Mascot Painter
class GalaxyMascotPainter extends CustomPainter {
  final double animation;
  final int score;
  final int timeRemaining;

  GalaxyMascotPainter({required this.animation, required this.score, required this.timeRemaining});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.4;
    bool isExcited = score > 50;
    bool isWorried = timeRemaining < 15;
    final bodyPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.cyan.withOpacity(0.8), Colors.purple.withOpacity(0.6), Colors.blue.withOpacity(0.4)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    double float = math.sin(animation * 3) * 3;
    Offset mascotCenter = Offset(center.dx, center.dy + float);
    canvas.drawCircle(mascotCenter, radius, bodyPaint);
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.white.withOpacity(0.1), Colors.cyan.withOpacity(0.05), Colors.transparent],
      ).createShader(Rect.fromCircle(center: mascotCenter, radius: radius * 1.8));
    canvas.drawCircle(mascotCenter, radius * 1.8, glowPaint);
    final eyePaint = Paint()..color = Colors.white;
    double eyeOffset = radius * 0.3;
    double eyeSize = radius * 0.15;
    if (isWorried) eyeSize *= 1.2;
    canvas.drawCircle(Offset(mascotCenter.dx - eyeOffset, mascotCenter.dy - eyeOffset * 0.5), eyeSize, eyePaint);
    canvas.drawCircle(Offset(mascotCenter.dx + eyeOffset, mascotCenter.dy - eyeOffset * 0.5), eyeSize, eyePaint);
    final pupilPaint = Paint()..color = Colors.black;
    double pupilSize = eyeSize * 0.6;
    double pupilFloat = math.sin(animation * 4) * 2;
    canvas.drawCircle(Offset(mascotCenter.dx - eyeOffset, mascotCenter.dy - eyeOffset * 0.5 + pupilFloat), pupilSize, pupilPaint);
    canvas.drawCircle(Offset(mascotCenter.dx + eyeOffset, mascotCenter.dy - eyeOffset * 0.5 + pupilFloat), pupilSize, pupilPaint);
    final mouthPaint = Paint()
      ..color = isExcited ? Colors.yellow : (isWorried ? Colors.orange : Colors.white)
      ..style = PaintingStyle.stroke..strokeWidth = 3..strokeCap = StrokeCap.round;
    if (isExcited) {
      canvas.drawArc(Rect.fromCenter(center: Offset(mascotCenter.dx, mascotCenter.dy + radius * 0.2), width: radius * 0.6, height: radius * 0.4), 0, math.pi, false, mouthPaint);
    } else if (isWorried) {
      canvas.drawArc(Rect.fromCenter(center: Offset(mascotCenter.dx, mascotCenter.dy + radius * 0.4), width: radius * 0.4, height: radius * 0.3), math.pi, math.pi, false, mouthPaint);
    } else {
      canvas.drawLine(Offset(mascotCenter.dx - radius * 0.2, mascotCenter.dy + radius * 0.3), Offset(mascotCenter.dx + radius * 0.2, mascotCenter.dy + radius * 0.3), mouthPaint);
    }
    for (int i = 0; i < 8; i++) {
      double angle = (i * math.pi / 4) + animation * 0.5;
      double particleDistance = radius * (1.5 + math.sin(animation * 2 + i) * 0.3);
      Offset particlePos = Offset(mascotCenter.dx + particleDistance * math.cos(angle), mascotCenter.dy + particleDistance * math.sin(angle));
      final particlePaint = Paint()..color = Colors.cyan.withOpacity(0.7)..style = PaintingStyle.fill;
      canvas.drawCircle(particlePos, 2, particlePaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Enhanced Timer Widget
class UltimateGalaxyTimer extends StatelessWidget {
  final int remainingSeconds;
  final double progress;

  const UltimateGalaxyTimer({Key? key, required this.remainingSeconds, required this.progress}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final responsiveSize = ResponsiveHelper.getResponsiveSize(context, 70.0);
    final fontSize = ResponsiveHelper.getFontSize(context, 20.0);
    final labelSize = ResponsiveHelper.getFontSize(context, 12.0);
    Color timerColor = remainingSeconds > 40 ? Colors.cyan : remainingSeconds > 20 ? Colors.orange : remainingSeconds > 10 ? Colors.red : Colors.red.shade800;
    return Container(
      padding: ResponsiveHelper.getResponsivePadding(context, 12.0),
      decoration: BoxDecoration(
        gradient: RadialGradient(colors: [timerColor.withOpacity(0.3), Colors.purple.withOpacity(0.2), Colors.transparent]),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 20.0)),
        border: Border.all(color: timerColor.withOpacity(0.8), width: ResponsiveHelper.getResponsiveSize(context, 3.0)),
        boxShadow: [BoxShadow(color: timerColor.withOpacity(0.5), blurRadius: ResponsiveHelper.getResponsiveSize(context, 15.0), spreadRadius: ResponsiveHelper.getResponsiveSize(context, 2.0))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('ULTIMATE', style: TextStyle(color: timerColor, fontSize: labelSize, fontWeight: FontWeight.bold, letterSpacing: 1)),
          SizedBox(height: ResponsiveHelper.getResponsiveSize(context, 4.0)),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: responsiveSize, height: responsiveSize,
                child: CircularProgressIndicator(value: progress, strokeWidth: ResponsiveHelper.getResponsiveSize(context, 8.0), backgroundColor: Colors.white.withOpacity(0.2), valueColor: AlwaysStoppedAnimation<Color>(timerColor)),
              ),
              if (remainingSeconds <= 10)
                SizedBox(
                  width: responsiveSize * 1.2, height: responsiveSize * 1.2,
                  child: CircularProgressIndicator(value: progress, strokeWidth: ResponsiveHelper.getResponsiveSize(context, 4.0), backgroundColor: Colors.transparent, valueColor: AlwaysStoppedAnimation<Color>(Colors.red.withOpacity(0.5))),
                ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$remainingSeconds', style: TextStyle(color: Colors.white, fontSize: fontSize, fontWeight: FontWeight.bold, shadows: [Shadow(color: timerColor, blurRadius: 10)])),
                  Text('SEC', style: TextStyle(color: timerColor, fontSize: labelSize * 0.8, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Enhanced Galaxy Particle Effect
class UltimateGalaxyParticle extends StatefulWidget {
  final Offset position;
  final Color color;
  final double size;
  final String particleType;

  const UltimateGalaxyParticle({
    Key? key,
    required this.position,
    required this.color,
    this.size = 25.0,
    this.particleType = 'star',
  }) : super(key: key);

  @override
  _UltimateGalaxyParticleState createState() => _UltimateGalaxyParticleState();
}

class _UltimateGalaxyParticleState extends State<UltimateGalaxyParticle> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: Duration(milliseconds: 2500), vsync: this);
    _animation = Tween<double>(begin: 1.0, end: 0.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.5).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsiveSize = ResponsiveHelper.getResponsiveSize(context, widget.size);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          left: widget.position.dx - responsiveSize / 2,
          top: widget.position.dy - responsiveSize / 2,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _animation.value,
              child: Container(
                width: responsiveSize,
                height: responsiveSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: widget.color.withOpacity(0.8), blurRadius: ResponsiveHelper.getResponsiveSize(context, 15.0), spreadRadius: ResponsiveHelper.getResponsiveSize(context, 5.0))],
                ),
                child: CustomPaint(
                  painter: ParticleEffectPainter(color: widget.color, particleType: widget.particleType, animation: _animation.value),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Particle Effect Painter
class ParticleEffectPainter extends CustomPainter {
  final Color color;
  final String particleType;
  final double animation;

  ParticleEffectPainter({required this.color, required this.particleType, required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()..color = color.withOpacity(0.8);
    switch (particleType) {
      case 'star': _drawStar(canvas, center, size.width * 0.4, paint); break;
      case 'burst': _drawBurst(canvas, center, size.width * 0.4, paint); break;
      case 'ring': _drawRing(canvas, center, size.width * 0.4, paint); break;
      default: canvas.drawCircle(center, size.width * 0.4, paint);
    }
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    Path starPath = Path();
    for (int i = 0; i < 10; i++) {
      double angle = (i * math.pi / 5) - math.pi / 2;
      double r = (i % 2 == 0) ? radius : radius * 0.5;
      double x = center.dx + r * math.cos(angle);
      double y = center.dy + r * math.sin(angle);
      if (i == 0) starPath.moveTo(x, y); else starPath.lineTo(x, y);
    }
    starPath.close();
    canvas.drawPath(starPath, paint);
  }

  void _drawBurst(Canvas canvas, Offset center, double radius, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    for (int i = 0; i < 12; i++) {
      double angle = i * math.pi / 6;
      double length = radius * (1.0 - animation);
      canvas.drawLine(center, Offset(center.dx + length * math.cos(angle), center.dy + length * math.sin(angle)), paint);
    }
  }

  void _drawRing(Canvas canvas, Offset center, double radius, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 6;
    canvas.drawCircle(center, radius * (1.0 - animation), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Main Level Fifteen Page
class LevelFifteenPage extends StatefulWidget {
  const LevelFifteenPage({Key? key}) : super(key: key);

  @override
  State<LevelFifteenPage> createState() => _LevelFifteenPageState();
}

class _LevelFifteenPageState extends State<LevelFifteenPage> with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _backgroundController;
  late AnimationController _gameController;
  late AnimationController _mascotController;

  // Timer
  Timer? _gameTimer;
  int _remainingSeconds = 60;
  double _timerProgress = 1.0;

  // Game state
  List<ShapeData> _allShapes = [];
  List<ShapeData> _currentRoundShapes = [];
  List<ShapeData> _matchedShapes = [];
  int _score = 0;
  int _targetScore = 150;
  int _currentRound = 1;
  int _totalRounds = 3;
  bool _isGameActive = true;
  bool _gameCompleted = false;
  List<UltimateGalaxyParticle> _particles = [];
  List<Offset> _shapePositions = [];
  bool _isInitialized = false;

  // Difficulty and combo
  double _difficultyMultiplier = 1.0;
  int _consecutiveMatches = 0;

  // Level Manager Integration
  late DateTime _startTime;
  int _attempts = 0;
  int _totalMatchedShapes = 0;
  int _maxConsecutiveMatches = 0;

  @override
  void initState() {
    super.initState();
    _startTime = LevelManager.startLevel(); // INTEGRATION: Mark level start time
    _initializeAnimations();
    _initializeGameData();
    _startGameTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _isInitialized = true;
      _generateNewRound();
    }
  }

  void _initializeAnimations() {
    _backgroundController = AnimationController(duration: Duration(seconds: 25), vsync: this)..repeat();
    _gameController = AnimationController(duration: Duration(seconds: 3), vsync: this)..forward();
    _mascotController = AnimationController(duration: Duration(seconds: 4), vsync: this)..repeat();
  }

  void _initializeGameData() {
    _allShapes = [
      ShapeData(type: ShapeType.circle, color: Colors.red.shade400, name: 'Circle'),
      ShapeData(type: ShapeType.square, color: Colors.blue.shade400, name: 'Square'),
      ShapeData(type: ShapeType.triangle, color: Colors.green.shade400, name: 'Triangle'),
      ShapeData(type: ShapeType.rectangle, color: Colors.orange.shade400, name: 'Rectangle'),
      ShapeData(type: ShapeType.diamond, color: Colors.purple.shade400, name: 'Diamond'),
      ShapeData(type: ShapeType.heart, color: Colors.pink.shade400, name: 'Heart'),
      ShapeData(type: ShapeType.star, color: Colors.yellow.shade400, name: 'Star'),
      ShapeData(type: ShapeType.pentagon, color: Colors.teal.shade400, name: 'Pentagon'),
      ShapeData(type: ShapeType.hexagon, color: Colors.indigo.shade400, name: 'Hexagon'),
      ShapeData(type: ShapeType.oval, color: Colors.cyan.shade400, name: 'Oval'),
      ShapeData(type: ShapeType.semicircle, color: Colors.lime.shade400, name: 'Semi-Circle'),
      ShapeData(type: ShapeType.trapezoid, color: Colors.amber.shade400, name: 'Trapezoid'),
    ];
  }

  void _generateNewRound() {
    if (!_isGameActive || !_isInitialized) return;
    int shapesInRound = math.min(4 + _currentRound * 2, 12);
    final shuffled = List<ShapeData>.from(_allShapes)..shuffle();
    _currentRoundShapes = shuffled.take(shapesInRound).toList();
    _matchedShapes.clear();
    _difficultyMultiplier = 1.0 + (_currentRound - 1) * 0.3;
    _generateShapePositions();
    setState(() {});
  }

  void _generateShapePositions() {
    if (!_isInitialized) return;
    _shapePositions.clear();
    final random = math.Random();
    final screenSize = MediaQuery.of(context).size;
    final minDistance = ResponsiveHelper.getResponsiveSize(context, 110.0);
    final marginHorizontal = ResponsiveHelper.getResponsiveSize(context, 60.0);
    final marginVertical = ResponsiveHelper.getResponsiveSize(context, 180.0);
    final bottomMargin = ResponsiveHelper.getResponsiveSize(context, 350.0);
    for (int i = 0; i < _currentRoundShapes.length; i++) {
      Offset position;
      bool validPosition;
      int attempts = 0;
      do {
        position = Offset(
          marginHorizontal + random.nextDouble() * (screenSize.width - marginHorizontal * 2),
          marginVertical + random.nextDouble() * (screenSize.height - bottomMargin - marginVertical),
        );
        validPosition = _shapePositions.every((p) => (position - p).distance > minDistance);
        attempts++;
      } while (!validPosition && attempts < 50);
      _shapePositions.add(position);
    }
  }

  void _startGameTimer() {
    _gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0 && _isGameActive && !_gameCompleted) {
        setState(() {
          _remainingSeconds--;
          _timerProgress = _remainingSeconds / 60.0;
        });
        if (_remainingSeconds <= 10 && _remainingSeconds % 2 == 0) {
          LevelManager.onWrongAction(); // INTEGRATION: Use manager for warning sound
        }
      } else {
        _endGame(false);
      }
    });
  }

  void _onShapeMatched(ShapeData shape, Offset position) {
    if (!_isGameActive || _gameCompleted) return;
    _attempts++; // INTEGRATION: Track attempts for final result

    setState(() {
      if (!_matchedShapes.any((s) => s.type == shape.type)) {
        _matchedShapes.add(shape);
        _consecutiveMatches++;
        _totalMatchedShapes++; // INTEGRATION: Track total matches
        _maxConsecutiveMatches = math.max(_maxConsecutiveMatches, _consecutiveMatches); // INTEGRATION: Track max combo

        int baseScore = 12;
        int comboBonus = math.min(_consecutiveMatches * 2, 20);
        int roundBonus = _currentRound * 5;
        _score += ((baseScore + comboBonus + roundBonus) * _difficultyMultiplier).round();

        String particleType = _consecutiveMatches > 5 ? 'burst' : _consecutiveMatches > 3 ? 'star' : 'ring';
        _particles.add(UltimateGalaxyParticle(
          position: position, color: shape.color,
          size: ResponsiveHelper.getResponsiveSize(context, 25.0 + _consecutiveMatches * 2),
          particleType: particleType,
        ));

        if (_consecutiveMatches > 3) {
          for (int i = 0; i < 3; i++) {
            _particles.add(UltimateGalaxyParticle(
              position: Offset(position.dx + (i - 1) * 40, position.dy + (i - 1) * 30),
              color: Colors.white, size: 15.0, particleType: 'star',
            ));
          }
        }

        LevelManager.onCorrectAction(); // INTEGRATION: Use manager for success sound

        if (_matchedShapes.length == _currentRoundShapes.length) {
          _completeRound();
        }
      }
    });
  }

  void _completeRound() {
    _score += 30 + (_currentRound * 10) + (_remainingSeconds > 20 ? 20 : 10);
    LevelManager.onLevelSuccess(); // INTEGRATION: Use manager for celebration sound

    for (int i = 0; i < 15; i++) {
      _particles.add(UltimateGalaxyParticle(
        position: Offset(
          MediaQuery.of(context).size.width / 2 + (i - 7) * 25,
          MediaQuery.of(context).size.height / 2 + math.sin(i * 0.5) * 50,
        ),
        color: [Colors.amber, Colors.cyan, Colors.purple, Colors.pink][i % 4],
        size: 30.0, particleType: 'burst',
      ));
    }

    if (_score >= _targetScore) {
      _endGame(true);
    } else if (_currentRound < _totalRounds) {
      _currentRound++;
      _consecutiveMatches = 0;
      Future.delayed(Duration(seconds: 2), () {
        if (_isGameActive) _generateNewRound();
      });
    } else {
      _endGame(_score >= _targetScore * 0.8);
    }
  }

  void _endGame(bool won) {
    if (!_isGameActive) return; // Prevent multiple calls

    setState(() {
      _isGameActive = false;
      _gameCompleted = true;
    });
    _gameTimer?.cancel();

    if (won) {
      // INTEGRATION: Build result and call LevelManager
      final result = LevelManager.buildTimedLevelResult(
        levelNumber: 15,
        startTime: _startTime,
        attempts: _attempts,
        score: _score,
        maxScore: _targetScore,
        targetCount: _targetScore,
        matchedCount: _totalMatchedShapes,
        isPerfect: _score >= _targetScore && _remainingSeconds >= 15,
        timeLimit: 60,
        roundsCompleted: _currentRound,
        perfectStreaks: _maxConsecutiveMatches,
      );
      LevelManager.finishLevel(context, result, showDialog: true);
    } else {
      LevelManager.onWrongAction();
      _showLoseDialog();
    }
  }

  void _showLoseDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF1A0B3D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 25.0)),
          side: BorderSide(color: Colors.red.withOpacity(0.8), width: ResponsiveHelper.getResponsiveSize(context, 3.0)),
        ),
        title: Container(
          padding: ResponsiveHelper.getResponsivePadding(context, 16.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.red.shade700, Colors.orange.shade700]),
            borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 15.0)),
          ),
          child: Text('⏰ ULTIMATE CHALLENGE! ⏰',
            style: TextStyle(fontSize: ResponsiveHelper.getFontSize(context, 22.0), fontWeight: FontWeight.bold, color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('The ultimate test awaits your return!',
              style: TextStyle(fontSize: ResponsiveHelper.getFontSize(context, 18.0), color: Colors.orange, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSize(context, 16.0)),
            Text('Score: $_score / $_targetScore', style: TextStyle(fontSize: ResponsiveHelper.getFontSize(context, 18.0), color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: ResponsiveHelper.getResponsiveSize(context, 8.0)),
            Text('Round: $_currentRound / $_totalRounds', style: TextStyle(fontSize: ResponsiveHelper.getFontSize(context, 16.0), color: Colors.cyan, fontWeight: FontWeight.w500)),
          ],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade600,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 20.0))),
                  padding: ResponsiveHelper.getResponsiveSymmetricPadding(context, 25.0, 12.0),
                ),
                child: Text('Exit', style: TextStyle(color: Colors.white, fontSize: ResponsiveHelper.getFontSize(context, 16.0))),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _restartGame();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade600,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 20.0))),
                  padding: ResponsiveHelper.getResponsiveSymmetricPadding(context, 25.0, 12.0),
                ),
                child: Text('Try Again', style: TextStyle(color: Colors.white, fontSize: ResponsiveHelper.getFontSize(context, 16.0))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _restartGame() {
    setState(() {
      _startTime = LevelManager.startLevel(); // Get a new start time
      _remainingSeconds = 60;
      _timerProgress = 1.0;
      _score = 0;
      _currentRound = 1;
      _consecutiveMatches = 0;
      _difficultyMultiplier = 1.0;
      _isGameActive = true;
      _gameCompleted = false;
      _matchedShapes.clear();
      _particles.clear();
      _attempts = 0;
      _totalMatchedShapes = 0;
      _maxConsecutiveMatches = 0;
    });
    _generateNewRound();
    _startGameTimer();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _backgroundController.dispose();
    _gameController.dispose();
    _mascotController.dispose();
    super.dispose();
  }

  Widget _buildResponsiveHeader() {
    final isTablet = ResponsiveHelper.isTablet(context);
    final headerFontSize = ResponsiveHelper.getFontSize(context, isTablet ? 22.0 : 18.0);

    return Padding(
      padding: ResponsiveHelper.getResponsivePadding(context, 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(colors: [Colors.purple.withOpacity(0.4), Colors.blue.withOpacity(0.3), Colors.transparent]),
              borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 15.0)),
              border: Border.all(color: Colors.cyan.withOpacity(0.6), width: ResponsiveHelper.getResponsiveSize(context, 2.0)),
            ),
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.arrow_back, color: Colors.white, size: ResponsiveHelper.getResponsiveSize(context, 28.0)),
            ),
          ),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: _mascotController,
                  builder: (context, child) => GalaxyMascot(animation: _mascotController.value, score: _score, timeRemaining: _remainingSeconds),
                ),
                SizedBox(width: ResponsiveHelper.getResponsiveSize(context, 12.0)),
                Flexible(
                  child: Container(
                    padding: ResponsiveHelper.getResponsiveSymmetricPadding(context, 16.0, 10.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Colors.purple.shade700.withOpacity(0.9), Colors.cyan.shade600.withOpacity(0.9)]),
                      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 25.0)),
                      border: Border.all(color: Colors.amber.withOpacity(0.8), width: ResponsiveHelper.getResponsiveSize(context, 2.0)),
                      boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.4), blurRadius: ResponsiveHelper.getResponsiveSize(context, 12.0), spreadRadius: ResponsiveHelper.getResponsiveSize(context, 2.0))],
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('🏆 ULTIMATE QUEST 🏆',
                        style: TextStyle(fontSize: headerFontSize, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1, shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 3, offset: Offset(1, 1))]),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          UltimateGalaxyTimer(remainingSeconds: _remainingSeconds, progress: _timerProgress),
        ],
      ),
    );
  }

  Widget _buildResponsiveScorePanel() {
    final isCompactScreen = MediaQuery.of(context).size.height < 700;
    return Container(
      margin: ResponsiveHelper.getResponsiveSymmetricPadding(context, 16.0, isCompactScreen ? 6.0 : 8.0),
      padding: ResponsiveHelper.getResponsiveSymmetricPadding(context, 16.0, isCompactScreen ? 8.0 : 12.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.indigo.withOpacity(0.4), Colors.purple.withOpacity(0.3), Colors.cyan.withOpacity(0.2)]),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 22.0)),
        border: Border.all(color: Colors.amber.withOpacity(0.4), width: ResponsiveHelper.getResponsiveSize(context, 2.0)),
        boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.3), blurRadius: ResponsiveHelper.getResponsiveSize(context, 8.0), spreadRadius: ResponsiveHelper.getResponsiveSize(context, 1.0))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildScoreItem('SCORE', '$_score', Colors.amber, isCompactScreen),
          _buildVerticalDivider(),
          _buildScoreItem('TARGET', '$_targetScore', Colors.cyan, isCompactScreen),
          _buildVerticalDivider(),
          _buildScoreItem('ROUND', '$_currentRound/$_totalRounds', Colors.purple.shade200, isCompactScreen),
          _buildVerticalDivider(),
          _buildScoreItem('COMBO', 'x$_consecutiveMatches', Colors.orange.shade200, isCompactScreen),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, String value, Color color, [bool isCompact = false]) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: TextStyle(color: color, fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 9.0 : 11.0), fontWeight: FontWeight.bold, letterSpacing: 1)),
        SizedBox(height: ResponsiveHelper.getResponsiveSize(context, 2.0)),
        Text(value, style: TextStyle(color: Colors.white, fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 16.0 : 20.0), fontWeight: FontWeight.bold, shadows: [Shadow(color: color.withOpacity(0.5), blurRadius: 5)])),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: ResponsiveHelper.getResponsiveSize(context, 2.0),
      height: ResponsiveHelper.getResponsiveSize(context, 35.0),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.amber, Colors.purple, Colors.cyan], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
    );
  }

  Widget _buildResponsiveInstructions() {
    final isCompactScreen = MediaQuery.of(context).size.height < 700;
    return Container(
      margin: ResponsiveHelper.getResponsiveSymmetricPadding(context, 16.0, isCompactScreen ? 4.0 : 6.0),
      padding: ResponsiveHelper.getResponsiveSymmetricPadding(context, 12.0, isCompactScreen ? 6.0 : 10.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue.withOpacity(0.3), Colors.purple.withOpacity(0.3)]),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 18.0)),
        border: Border.all(color: Colors.amber.withOpacity(0.4), width: ResponsiveHelper.getResponsiveSize(context, 1.5)),
      ),
      child: Text(
        '🏆 Ultimate Challenge: Match all ${_currentRoundShapes.length} shapes! Build combos for bonus points! 🏆',
        style: TextStyle(color: Colors.white, fontSize: ResponsiveHelper.getFontSize(context, isCompactScreen ? 13.0 : 15.0), fontWeight: FontWeight.w600, shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 2)]),
        textAlign: TextAlign.center,
        maxLines: isCompactScreen ? 2 : null,
        overflow: isCompactScreen ? TextOverflow.ellipsis : null,
      ),
    );
  }

  List<Widget> _buildTargetShapes() {
    if (_currentRoundShapes.isEmpty || _shapePositions.length != _currentRoundShapes.length) return [];
    final shapeSize = ResponsiveHelper.getResponsiveSize(context, 70.0);
    return List.generate(_currentRoundShapes.length, (index) {
      final shape = _currentRoundShapes[index];
      final position = _shapePositions[index];
      if (_matchedShapes.any((s) => s.type == shape.type)) return Container();
      return Positioned(
        left: position.dx - shapeSize / 2,
        top: position.dy - shapeSize / 2,
        child: GestureDetector(
          onTap: () => _onShapeMatched(shape, position),
          child: AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              double float = math.sin(_backgroundController.value * 2 * math.pi * 1.5 + index * 0.8) * 10;
              double pulse = 1.0 + math.sin(_backgroundController.value * 2 * math.pi * 2 + index) * 0.1;
              return Transform.translate(
                offset: Offset(0, float),
                child: Transform.scale(
                  scale: pulse,
                  child: Container(
                    width: shapeSize,
                    height: shapeSize,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 18.0)),
                      boxShadow: [
                        BoxShadow(color: shape.color.withOpacity(0.6), blurRadius: ResponsiveHelper.getResponsiveSize(context, 20.0), spreadRadius: ResponsiveHelper.getResponsiveSize(context, 4.0)),
                        BoxShadow(color: Colors.white.withOpacity(0.3), blurRadius: ResponsiveHelper.getResponsiveSize(context, 30.0), spreadRadius: ResponsiveHelper.getResponsiveSize(context, 2.0)),
                      ],
                    ),
                    child: CustomPaint(
                      painter: UltimateShapePainter(shapeType: shape.type, color: shape.color, animation: _backgroundController.value),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) => CustomPaint(
              painter: UltimateGalaxyBackgroundPainter(animation: _backgroundController.value),
              size: Size.infinite,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildResponsiveHeader(),
                _buildResponsiveScorePanel(),
                _buildResponsiveInstructions(),
                Expanded(
                  child: AnimatedBuilder(
                    animation: _gameController,
                    builder: (context, child) => Transform.scale(
                      scale: CurvedAnimation(parent: _gameController, curve: Curves.elasticOut).value,
                      child: Stack(children: [..._buildTargetShapes(), ..._particles]),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Ultimate Shape Painter with enhanced effects
class UltimateShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;
  final double animation;

  UltimateShapePainter({required this.shapeType, required this.color, required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment(-0.3, -0.3),
        colors: [Colors.white.withOpacity(0.3), color, color.withOpacity(0.7)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    final outlinePaint = Paint()..color = Colors.white.withOpacity(0.8)..style = PaintingStyle.stroke..strokeWidth = 3;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.35;

    final glowPaint = Paint()..shader = RadialGradient(colors: [color.withOpacity(0.1), Colors.transparent]).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawCircle(center, radius * 2, glowPaint);

    Path path;
    switch (shapeType) {
      case ShapeType.circle:
        canvas.drawCircle(center, radius, paint);
        canvas.drawCircle(center, radius, outlinePaint);
        break;
      case ShapeType.square:
        final rect = Rect.fromCenter(center: center, width: radius * 1.6, height: radius * 1.6);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(8)), paint);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(8)), outlinePaint);
        break;
      case ShapeType.triangle:
        path = Path()..moveTo(center.dx, center.dy - radius)..lineTo(center.dx - radius * 0.866, center.dy + radius * 0.5)..lineTo(center.dx + radius * 0.866, center.dy + radius * 0.5)..close();
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
      case ShapeType.rectangle:
        final rect = Rect.fromCenter(center: center, width: radius * 1.8, height: radius * 1.2);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(6)), paint);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(6)), outlinePaint);
        break;
      case ShapeType.diamond:
        path = Path()..moveTo(center.dx, center.dy - radius)..lineTo(center.dx + radius, center.dy)..lineTo(center.dx, center.dy + radius)..lineTo(center.dx - radius, center.dy)..close();
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
      case ShapeType.heart:
        final heartSize = radius * 0.8;
        path = Path()..moveTo(center.dx, center.dy + heartSize * 0.3)
          ..cubicTo(center.dx - heartSize, center.dy - heartSize * 0.5, center.dx - heartSize * 0.5, center.dy - heartSize, center.dx, center.dy - heartSize * 0.3)
          ..cubicTo(center.dx + heartSize * 0.5, center.dy - heartSize, center.dx + heartSize, center.dy - heartSize * 0.5, center.dx, center.dy + heartSize * 0.3);
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
      case ShapeType.star:
        path = Path();
        for (int i = 0; i < 10; i++) {
          final angle = (i * math.pi / 5) - math.pi / 2;
          final r = (i % 2 == 0) ? radius : radius * 0.5;
          final x = center.dx + r * math.cos(angle);
          final y = center.dy + r * math.sin(angle);
          if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
        }
        path.close();
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
      case ShapeType.pentagon:
        path = Path();
        for (int i = 0; i < 5; i++) {
          final angle = (i * 2 * math.pi / 5) - math.pi / 2;
          final x = center.dx + radius * math.cos(angle);
          final y = center.dy + radius * math.sin(angle);
          if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
        }
        path.close();
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
      case ShapeType.hexagon:
        path = Path();
        for (int i = 0; i < 6; i++) {
          final angle = i * math.pi / 3;
          final x = center.dx + radius * math.cos(angle);
          final y = center.dy + radius * math.sin(angle);
          if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
        }
        path.close();
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
      case ShapeType.oval:
        final rect = Rect.fromCenter(center: center, width: radius * 1.8, height: radius * 1.2);
        canvas.drawOval(rect, paint);
        canvas.drawOval(rect, outlinePaint);
        break;
      case ShapeType.semicircle:
        final rect = Rect.fromCenter(center: center, width: radius * 1.6, height: radius * 1.6);
        canvas.drawArc(rect, 0, math.pi, true, paint);
        canvas.drawArc(rect, 0, math.pi, true, outlinePaint);
        break;
      case ShapeType.trapezoid:
        path = Path()..moveTo(center.dx - radius * 0.8, center.dy - radius * 0.6)..lineTo(center.dx + radius * 0.8, center.dy - radius * 0.6)..lineTo(center.dx + radius, center.dy + radius * 0.6)..lineTo(center.dx - radius, center.dy + radius * 0.6)..close();
        canvas.drawPath(path, paint);
        canvas.drawPath(path, outlinePaint);
        break;
    }
    _drawSparkles(canvas, center, radius, animation);
  }

  void _drawSparkles(Canvas canvas, Offset center, double radius, double animation) {
    final sparklePaint = Paint()..color = Colors.white.withOpacity(0.8)..style = PaintingStyle.fill;
    for (int i = 0; i < 4; i++) {
      double angle = (i * math.pi / 2) + animation * 2 * math.pi;
      double distance = radius * 1.2;
      double sparkleSize = 3 + math.sin(animation * 4 * math.pi + i) * 2;
      Offset sparklePos = Offset(center.dx + distance * math.cos(angle), center.dy + distance * math.sin(angle));
      canvas.drawCircle(sparklePos, sparkleSize, sparklePaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}