import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'core/level_manager.dart'; // Import the level manager

// Shape types enum
enum ShapeType {
  circle,
  diamond,
  heart,
  hexagon,
  oval,
  pentagon,
  rectangle,
  square,
  star,
  trapezoid,
  semicircle,
  triangle,
}

// Mascot types enum
enum MascotType {
  lion,
  panda,
  elephant,
  monkey,
  bunny,
}

// Animation states for mascots
enum MascotState {
  idle,
  correct,
  wrong,
  celebrate,
}

// Responsive helper class
class ResponsiveHelper {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600 && width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }

  static double getShapeSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 400) return 70;
    if (screenWidth < 600) return 90;
    if (screenWidth < 900) return 110;
    return 130;
  }

  static double getTargetSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 400) return 80;
    if (screenWidth < 600) return 100;
    if (screenWidth < 900) return 120;
    return 140;
  }

  static double getMascotSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 400) return 60;
    if (screenWidth < 600) return 70;
    if (screenWidth < 900) return 80;
    return 90;
  }

  static double getFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth < 400 ? 0.8 : screenWidth < 600 ? 0.9 : 1.0;
    return baseSize * scaleFactor;
  }

  static int getCrossAxisCount(BuildContext context, int itemCount) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 400) return math.min(2, itemCount);
    if (screenWidth < 600) return math.min(3, itemCount);
    if (screenWidth < 900) return math.min(4, itemCount);
    return math.min(5, itemCount);
  }

  static EdgeInsets getScreenPadding(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 400) return EdgeInsets.all(12);
    if (screenWidth < 600) return EdgeInsets.all(16);
    return EdgeInsets.all(20);
  }
}

// Custom painter for enhanced vibrant toddler background
class ToddlerBackgroundPainter extends CustomPainter {
  final double animation;

  ToddlerBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw animated gradient background with moving colors
    _drawAnimatedBackground(canvas, size);
    // Draw floating magical particles
    _drawMagicalParticles(canvas, size);
    // Draw animated clouds
    _drawClouds(canvas, size);
    // Draw bouncing balloons
    _drawBalloons(canvas, size);
    // Draw floating bubbles
    _drawBubbles(canvas, size);
    // Draw happy sun
    _drawSun(canvas, size);
    // Draw animated rainbow
    _drawRainbow(canvas, size);
    // Draw flying butterflies
    _drawButterflies(canvas, size);
    // Draw floating stars
    _drawFloatingStars(canvas, size);
    // Draw playful flowers
    _drawFlowers(canvas, size);
    // Draw animated shooting stars
    _drawShootingStars(canvas, size);
    // Draw floating hearts
    _drawFloatingHearts(canvas, size);
  }

  void _drawAnimatedBackground(Canvas canvas, Size size) {
    // Create moving gradient background
    final paint = Paint();

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color.lerp(Colors.lightBlue.shade100, Colors.purple.shade100, (math.sin(animation * 2) + 1) / 2)!,
        Color.lerp(Colors.lightGreen.shade100, Colors.yellow.shade100, (math.cos(animation * 1.5) + 1) / 2)!,
        Color.lerp(Colors.pink.shade100, Colors.orange.shade100, (math.sin(animation * 1.8 + 1) + 1) / 2)!,
      ],
      stops: [0.0, 0.5, 1.0],
    );

    paint.shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);
  }

  void _drawMagicalParticles(Canvas canvas, Size size) {
    final particlePaint = Paint()..style = PaintingStyle.fill;

    // Scale particle count based on screen size
    final particleCount = (size.width * size.height / 30000).clamp(15, 35).toInt();

    final particles = List.generate(particleCount, (i) => {
      'x': (i * 131.0) % size.width,
      'y': (i * 97.0) % size.height,
      'size': 2.0 + (i % 3) * 2,
      'color': i % 4,
    });

    final particleColors = [
      Colors.yellow.shade300.withOpacity(0.8),
      Colors.pink.shade200.withOpacity(0.8),
      Colors.cyan.shade200.withOpacity(0.8),
      Colors.purple.shade200.withOpacity(0.8),
    ];

    for (int i = 0; i < particles.length; i++) {
      double float = math.sin(animation * 2.5 + i * 0.5) * (size.height * 0.05);
      double drift = math.cos(animation * 1.8 + i * 0.3) * (size.width * 0.02);
      double x = (particles[i]['x']! as double) + drift;
      double y = (particles[i]['y']! as double) + float;
      double size_ = (particles[i]['size']! as double) * (size.width / 400);
      int colorIndex = particles[i]['color']! as int;

      particlePaint.color = particleColors[colorIndex];

      // Draw sparkle effect
      _drawSparkle(canvas, Offset(x, y), size_, particlePaint);
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Paint paint) {
    // Draw cross-shaped sparkle
    canvas.drawLine(
        Offset(center.dx - size, center.dy),
        Offset(center.dx + size, center.dy),
        paint..strokeWidth = 2..style = PaintingStyle.stroke
    );
    canvas.drawLine(
        Offset(center.dx, center.dy - size),
        Offset(center.dx, center.dy + size),
        paint
    );

    // Draw diagonal lines for more sparkle
    canvas.drawLine(
        Offset(center.dx - size * 0.7, center.dy - size * 0.7),
        Offset(center.dx + size * 0.7, center.dy + size * 0.7),
        paint
    );
    canvas.drawLine(
        Offset(center.dx - size * 0.7, center.dy + size * 0.7),
        Offset(center.dx + size * 0.7, center.dy - size * 0.7),
        paint
    );

    paint.style = PaintingStyle.fill;
  }

  void _drawFloatingHearts(Canvas canvas, Size size) {
    final heartPaint = Paint()..style = PaintingStyle.fill;

    final hearts = [
      {'x': size.width * 0.2, 'y': size.height * 0.7},
      {'x': size.width * 0.8, 'y': size.height * 0.3},
      {'x': size.width * 0.1, 'y': size.height * 0.4},
      {'x': size.width * 0.9, 'y': size.height * 0.8},
    ];

    final heartColors = [
      Colors.pink.shade300,
      Colors.red.shade300,
      Colors.purple.shade300,
      Colors.orange.shade300,
    ];

    for (int i = 0; i < hearts.length; i++) {
      double float = math.sin(animation * 1.5 + i * 1.2) * (size.height * 0.03);
      double x = hearts[i]['x']! as double;
      double y = (hearts[i]['y']! as double) + float;

      heartPaint.color = heartColors[i].withOpacity(0.7);
      _drawHeart(canvas, Offset(x, y), size.width * 0.02, heartPaint);
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    final starPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 3; i++) {
      double progress = (animation + i * 0.3) % 1.0;
      double x = size.width * progress;
      double y = size.height * (0.2 + i * 0.3) + math.sin(progress * math.pi * 4) * (size.height * 0.05);

      starPaint.color = Colors.yellow.shade400.withOpacity(1.0 - progress);

      // Draw shooting star trail
      for (int j = 0; j < 5; j++) {
        double trailX = x - j * (size.width * 0.025);
        double trailY = y + j * (size.height * 0.008);
        double trailOpacity = (1.0 - progress) * (1.0 - j * 0.2);

        if (trailOpacity > 0 && trailX > 0) {
          starPaint.color = Colors.yellow.shade400.withOpacity(trailOpacity);
          canvas.drawLine(
            Offset(trailX, trailY),
            Offset(trailX - size.width * 0.02, trailY + size.height * 0.005),
            starPaint,
          );
        }
      }
    }
  }

  void _drawClouds(Canvas canvas, Size size) {
    final cloudPaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final cloudSize = size.width * 0.06;
    final clouds = [
      {'x': size.width * 0.1, 'y': size.height * 0.15, 'size': cloudSize},
      {'x': size.width * 0.8, 'y': size.height * 0.1, 'size': cloudSize * 0.9},
      {'x': size.width * 0.15, 'y': size.height * 0.8, 'size': cloudSize * 0.8},
      {'x': size.width * 0.85, 'y': size.height * 0.85, 'size': cloudSize * 0.85},
      {'x': size.width * 0.4, 'y': size.height * 0.05, 'size': cloudSize * 0.7},
      {'x': size.width * 0.6, 'y': size.height * 0.9, 'size': cloudSize * 0.9},
    ];

    for (int i = 0; i < clouds.length; i++) {
      final cloud = clouds[i];
      double offsetY = math.sin(animation * 0.8 + i) * (size.height * 0.025);
      double x = cloud['x']! as double;
      double y = (cloud['y']! as double) + offsetY;
      double size_ = cloud['size']! as double;

      // Draw fluffy cloud with more puffs
      for (int j = 0; j < 5; j++) {
        double circleX = x + (j - 2) * size_ * 0.3;
        double circleY = y + (j % 2 == 0 ? 0 : -size_ * 0.25);
        double circleSize = size_ * (0.6 + (j == 2 ? 0.5 : 0.2));
        canvas.drawCircle(Offset(circleX, circleY), circleSize, cloudPaint);
      }
    }
  }

  void _drawBalloons(Canvas canvas, Size size) {
    final balloonColors = [
      Colors.red.shade400,
      Colors.blue.shade400,
      Colors.yellow.shade400,
      Colors.green.shade400,
      Colors.purple.shade400,
      Colors.pink.shade400,
      Colors.orange.shade400,
    ];

    final balloons = [
      {'x': size.width * 0.2, 'y': size.height * 0.3},
      {'x': size.width * 0.7, 'y': size.height * 0.25},
      {'x': size.width * 0.9, 'y': size.height * 0.4},
      {'x': size.width * 0.05, 'y': size.height * 0.6},
      {'x': size.width * 0.5, 'y': size.height * 0.2},
    ];

    final balloonRadius = size.width * 0.04;

    for (int i = 0; i < balloons.length; i++) {
      double bounce = math.sin(animation * 1.2 + i * 0.5) * (size.height * 0.03);
      double sway = math.cos(animation * 0.8 + i * 0.3) * (size.width * 0.015);
      double x = (balloons[i]['x']! as double) + sway;
      double y = (balloons[i]['y']! as double) + bounce;

      // Balloon with gradient
      final balloonPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(0.6),
            balloonColors[i % balloonColors.length],
            balloonColors[i % balloonColors.length].withOpacity(0.8),
          ],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: balloonRadius));

      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, y), width: balloonRadius * 1.5, height: balloonRadius * 1.8),
        balloonPaint,
      );

      // Balloon highlight
      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.4)
        ..style = PaintingStyle.fill;

      canvas.drawOval(
        Rect.fromCenter(center: Offset(x - balloonRadius * 0.25, y - balloonRadius * 0.4),
            width: balloonRadius * 0.5, height: balloonRadius * 0.65),
        highlightPaint,
      );

      // Balloon string with curve
      final stringPaint = Paint()
        ..color = Colors.brown.shade400
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;

      Path stringPath = Path();
      stringPath.moveTo(x, y + balloonRadius * 0.9);
      for (int j = 0; j < 6; j++) {
        double stringY = y + balloonRadius * 0.9 + (j * size.height * 0.03);
        double stringX = x + math.sin(animation * 2.5 + i + j * 0.3) * (size.width * 0.008);
        stringPath.lineTo(stringX, stringY);
      }
      canvas.drawPath(stringPath, stringPaint);
    }
  }

  void _drawBubbles(Canvas canvas, Size size) {
    final bubblePaint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final bubbleStrokePaint = Paint()
      ..color = Colors.blue.shade200.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final bubbleCount = (size.width * size.height / 25000).clamp(15, 25).toInt();
    final bubbles = List.generate(bubbleCount, (i) => {
      'x': (i * 83.0) % size.width,
      'y': (i * 67.0) % size.height,
      'size': (size.width * 0.015) + (i % 5) * (size.width * 0.008),
    });

    for (int i = 0; i < bubbles.length; i++) {
      double float = math.sin(animation * 1.5 + i * 0.7) * (size.height * 0.04);
      double drift = math.cos(animation * 1.2 + i * 0.4) * (size.width * 0.02);
      double x = (bubbles[i]['x']! as double) + drift;
      double y = (bubbles[i]['y']! as double) + float;
      double size_ = bubbles[i]['size']! as double;

      Offset center = Offset(x, y);
      canvas.drawCircle(center, size_, bubblePaint);
      canvas.drawCircle(center, size_, bubbleStrokePaint);

      // Multiple bubble highlights for more realistic effect
      canvas.drawCircle(
        Offset(x - size_ * 0.3, y - size_ * 0.3),
        size_ * 0.25,
        Paint()..color = Colors.white.withOpacity(0.9),
      );
      canvas.drawCircle(
        Offset(x + size_ * 0.2, y - size_ * 0.1),
        size_ * 0.1,
        Paint()..color = Colors.white.withOpacity(0.7),
      );
    }
  }

  void _drawSun(Canvas canvas, Size size) {
    double sunX = size.width * 0.9;
    double sunY = size.height * 0.1;
    double sunRadius = size.width * 0.04;
    double rotation = animation * 0.5;

    // Sun rays with varying lengths
    final rayPaint = Paint()
      ..color = Colors.orange.shade300
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 12; i++) {
      double angle = (i * math.pi / 6) + rotation;
      double startRadius = sunRadius;
      double endRadius = sunRadius * 1.5 + math.sin(animation * 3 + i) * (sunRadius * 0.3);

      Offset start = Offset(
        sunX + startRadius * math.cos(angle),
        sunY + startRadius * math.sin(angle),
      );
      Offset end = Offset(
        sunX + endRadius * math.cos(angle),
        sunY + endRadius * math.sin(angle),
      );

      canvas.drawLine(start, end, rayPaint);
    }

    // Sun face with gradient
    final sunPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.yellow.shade200, Colors.orange.shade400],
      ).createShader(Rect.fromCircle(center: Offset(sunX, sunY), radius: sunRadius));

    canvas.drawCircle(Offset(sunX, sunY), sunRadius, sunPaint);

    // Happy face
    final facePaint = Paint()
      ..color = Colors.orange.shade800
      ..style = PaintingStyle.fill;

    // Eyes with blink animation
    double eyeScale = (math.sin(animation * 0.5) + 1) * 0.4 + 0.6;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(sunX - sunRadius * 0.33, sunY - sunRadius * 0.27),
          width: sunRadius * 0.2, height: sunRadius * 0.2 * eyeScale),
      facePaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(sunX + sunRadius * 0.33, sunY - sunRadius * 0.27),
          width: sunRadius * 0.2, height: sunRadius * 0.2 * eyeScale),
      facePaint,
    );

    // Smile
    final smilePaint = Paint()
      ..color = Colors.orange.shade800
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(sunX, sunY + sunRadius * 0.17),
          width: sunRadius, height: sunRadius * 0.83),
      0,
      math.pi,
      false,
      smilePaint,
    );
  }

  void _drawRainbow(Canvas canvas, Size size) {
    double centerX = size.width * 0.5;
    double centerY = size.height * 0.2;
    double rainbowSize = size.width * 0.25;

    final rainbowColors = [
      Colors.red.withOpacity(0.8),
      Colors.orange.withOpacity(0.8),
      Colors.yellow.withOpacity(0.8),
      Colors.green.withOpacity(0.8),
      Colors.blue.withOpacity(0.8),
      Colors.indigo.withOpacity(0.8),
      Colors.purple.withOpacity(0.8),
    ];

    for (int i = 0; i < rainbowColors.length; i++) {
      final paint = Paint()
        ..color = rainbowColors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.015;

      // Add shimmer effect to rainbow
      double shimmer = math.sin(animation * 3 + i * 0.5) * 0.3 + 0.7;
      paint.color = rainbowColors[i].withOpacity(shimmer * 0.8);

      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(centerX, centerY),
          width: rainbowSize + i * (size.width * 0.025),
          height: rainbowSize + i * (size.width * 0.025),
        ),
        math.pi * 0.1,
        math.pi * 0.8,
        false,
        paint,
      );
    }
  }

  void _drawButterflies(Canvas canvas, Size size) {
    final butterflyColors = [
      Colors.pink.shade300,
      Colors.purple.shade300,
      Colors.blue.shade300,
      Colors.green.shade300,
      Colors.orange.shade300,
    ];

    final butterflies = [
      {'x': size.width * 0.3, 'y': size.height * 0.4},
      {'x': size.width * 0.6, 'y': size.height * 0.6},
      {'x': size.width * 0.8, 'y': size.height * 0.7},
      {'x': size.width * 0.1, 'y': size.height * 0.5},
      {'x': size.width * 0.45, 'y': size.height * 0.35},
    ];

    for (int i = 0; i < butterflies.length; i++) {
      double flutter = math.sin(animation * 3 + i * 2) * (size.width * 0.02);
      double float = math.cos(animation * 2 + i) * (size.height * 0.015);
      double x = (butterflies[i]['x']! as double) + flutter;
      double y = (butterflies[i]['y']! as double) + float;

      _drawButterfly(canvas, Offset(x, y), butterflyColors[i % butterflyColors.length],
          animation + i, size.width * 0.02);
    }
  }

  void _drawFloatingStars(Canvas canvas, Size size) {
    final starColors = [
      Colors.yellow.shade400,
      Colors.amber.shade400,
      Colors.orange.shade300,
      Colors.pink.shade300,
      Colors.cyan.shade300,
    ];

    final starCount = (size.width * size.height / 50000).clamp(8, 15).toInt();
    final stars = List.generate(starCount, (i) => {
      'x': (i * 123.0) % size.width,
      'y': (i * 89.0) % size.height,
    });

    for (int i = 0; i < stars.length; i++) {
      double twinkle = math.sin(animation * 2 + i * 0.8) * 0.4 + 0.6;
      double float = math.cos(animation * 1.5 + i * 0.6) * (size.height * 0.015);
      double x = stars[i]['x']! as double;
      double y = (stars[i]['y']! as double) + float;
      double starSize = size.width * 0.015 + (i % 3) * (size.width * 0.005);

      _drawStar(canvas, Offset(x, y), starSize, starColors[i % starColors.length].withOpacity(twinkle));
    }
  }

  void _drawFlowers(Canvas canvas, Size size) {
    final flowerColors = [
      Colors.pink.shade400,
      Colors.red.shade400,
      Colors.purple.shade400,
      Colors.yellow.shade400,
      Colors.blue.shade400,
      Colors.orange.shade400,
    ];

    final flowers = [
      {'x': size.width * 0.05, 'y': size.height * 0.95},
      {'x': size.width * 0.2, 'y': size.height * 0.92},
      {'x': size.width * 0.35, 'y': size.height * 0.94},
      {'x': size.width * 0.65, 'y': size.height * 0.93},
      {'x': size.width * 0.8, 'y': size.height * 0.95},
      {'x': size.width * 0.95, 'y': size.height * 0.92},
    ];

    for (int i = 0; i < flowers.length; i++) {
      double sway = math.sin(animation * 1.5 + i) * (size.width * 0.008);
      double grow = math.sin(animation * 2.2 + i * 1.3) * 0.2 + 1.0;
      double x = (flowers[i]['x']! as double) + sway;
      double y = flowers[i]['y']! as double;

      canvas.save();
      canvas.translate(x, y);
      canvas.scale(grow);
      _drawFlower(canvas, Offset.zero, flowerColors[i % flowerColors.length], size.width * 0.02);
      canvas.restore();
    }
  }

  void _drawButterfly(Canvas canvas, Offset center, Color color, double wingAnimation, double size) {
    final wingPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final bodyPaint = Paint()
      ..color = Colors.brown.shade600
      ..style = PaintingStyle.fill;

    double wingFlap = math.sin(wingAnimation * 8) * 0.4;

    // Body
    canvas.drawOval(
      Rect.fromCenter(center: center, width: size * 0.2, height: size * 1.0),
      bodyPaint,
    );

    // Wings
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(wingFlap);

    // Left wings
    canvas.drawOval(
      Rect.fromCenter(center: Offset(-size * 0.53, -size * 0.27), width: size * 0.67, height: size * 0.53),
      wingPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(-size * 0.53, size * 0.27), width: size * 0.53, height: size * 0.4),
      wingPaint,
    );

    // Right wings
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size * 0.53, -size * 0.27), width: size * 0.67, height: size * 0.53),
      wingPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size * 0.53, size * 0.27), width: size * 0.53, height: size * 0.4),
      wingPaint,
    );

    canvas.restore();

    // Wing spots
    final spotPaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(center.dx - size * 0.53, center.dy - size * 0.27), size * 0.17, spotPaint);
    canvas.drawCircle(Offset(center.dx + size * 0.53, center.dy - size * 0.27), size * 0.17, spotPaint);
  }

  void _drawStar(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    for (int i = 0; i < 5; i++) {
      final angle = (i * 72 - 90) * math.pi / 180;
      final x = center.dx + size * math.cos(angle);
      final y = center.dy + size * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      final innerAngle = ((i + 0.5) * 72 - 90) * math.pi / 180;
      final innerX = center.dx + size * 0.4 * math.cos(innerAngle);
      final innerY = center.dy + size * 0.4 * math.sin(innerAngle);
      path.lineTo(innerX, innerY);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawFlower(Canvas canvas, Offset center, Color color, double size) {
    final petalPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final centerPaint = Paint()
      ..color = Colors.yellow.shade400
      ..style = PaintingStyle.fill;

    // Draw petals
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * math.pi / 180;
      final petalX = center.dx + size * 0.67 * math.cos(angle);
      final petalY = center.dy + size * 0.67 * math.sin(angle);
      canvas.drawCircle(Offset(petalX, petalY), size * 0.4, petalPaint);
    }

    // Draw center
    canvas.drawCircle(center, size * 0.33, centerPaint);
  }

  void _drawHeart(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final r = radius * 0.8;

    path.moveTo(center.dx, center.dy + r);
    path.cubicTo(center.dx - r * 2, center.dy - r * 0.5, center.dx - r, center.dy - r * 1.5, center.dx, center.dy - r * 0.5);
    path.cubicTo(center.dx + r, center.dy - r * 1.5, center.dx + r * 2, center.dy - r * 0.5, center.dx, center.dy + r);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Shape painter class with enhanced vibrant colors
class ShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;
  final bool isOutline;

  ShapePainter({
    required this.shapeType,
    required this.color,
    this.isOutline = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = isOutline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = isOutline ? math.max(4, size.width * 0.06) : 0;

    // Add shadow for filled shapes
    if (!isOutline) {
      final shadowPaint = Paint()
        ..color = Colors.black26
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(size.width * 0.05, size.width * 0.05);
      _drawShape(canvas, size, shadowPaint);
      canvas.restore();
    }

    _drawShape(canvas, size, paint);

    // Add highlight for filled shapes
    if (!isOutline) {
      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.4)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.scale(0.6);
      canvas.translate(size.width * 0.15, size.height * 0.15);
      _drawShape(canvas, Size(size.width * 0.7, size.height * 0.7), highlightPaint);
      canvas.restore();
    }
  }

  void _drawShape(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - size.width * 0.125;

    switch (shapeType) {
      case ShapeType.circle:
        canvas.drawCircle(center, radius, paint);
        break;
      case ShapeType.square:
        final rect = Rect.fromCenter(center: center, width: radius * 1.6, height: radius * 1.6);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(size.width * 0.05)), paint);
        break;
      case ShapeType.rectangle:
        final rect = Rect.fromCenter(center: center, width: radius * 2.2, height: radius * 1.4);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(size.width * 0.05)), paint);
        break;
      case ShapeType.triangle:
        _drawTriangle(canvas, center, radius, paint);
        break;
      case ShapeType.diamond:
        _drawDiamond(canvas, center, radius, paint);
        break;
      case ShapeType.heart:
        _drawHeart(canvas, center, radius, paint);
        break;
      case ShapeType.star:
        _drawStar(canvas, center, radius, paint);
        break;
      case ShapeType.pentagon:
        _drawPolygon(canvas, center, radius, 5, paint);
        break;
      case ShapeType.hexagon:
        _drawPolygon(canvas, center, radius, 6, paint);
        break;
      case ShapeType.oval:
        final rect = Rect.fromCenter(center: center, width: radius * 2.2, height: radius * 1.6);
        canvas.drawOval(rect, paint);
        break;
      case ShapeType.semicircle:
        _drawSemiCircle(canvas, center, radius, paint);
        break;
      case ShapeType.trapezoid:
        _drawTrapezoid(canvas, center, radius, paint);
        break;
    }
  }

  void _drawTriangle(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    path.moveTo(center.dx, center.dy - radius);
    path.lineTo(center.dx - radius * 0.866, center.dy + radius * 0.5);
    path.lineTo(center.dx + radius * 0.866, center.dy + radius * 0.5);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawDiamond(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    path.moveTo(center.dx, center.dy - radius);
    path.lineTo(center.dx + radius, center.dy);
    path.lineTo(center.dx, center.dy + radius);
    path.lineTo(center.dx - radius, center.dy);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final r = radius * 0.8;

    path.moveTo(center.dx, center.dy + r);
    path.cubicTo(center.dx - r * 2, center.dy - r * 0.5, center.dx - r, center.dy - r * 1.5, center.dx, center.dy - r * 0.5);
    path.cubicTo(center.dx + r, center.dy - r * 1.5, center.dx + r * 2, center.dy - r * 0.5, center.dx, center.dy + r);

    canvas.drawPath(path, paint);
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final outerRadius = radius;
    final innerRadius = radius * 0.4;

    for (int i = 0; i < 5; i++) {
      final outerAngle = (i * 72 - 90) * math.pi / 180;
      final innerAngle = ((i + 0.5) * 72 - 90) * math.pi / 180;

      final outerX = center.dx + outerRadius * math.cos(outerAngle);
      final outerY = center.dy + outerRadius * math.sin(outerAngle);

      final innerX = center.dx + innerRadius * math.cos(innerAngle);
      final innerY = center.dy + innerRadius * math.sin(innerAngle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
      path.lineTo(innerX, innerY);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPolygon(Canvas canvas, Offset center, double radius, int sides, Paint paint) {
    final path = Path();
    for (int i = 0; i < sides; i++) {
      final angle = (i * 360 / sides - 90) * math.pi / 180;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawSemiCircle(Canvas canvas, Offset center, double radius, Paint paint) {
    final rect = Rect.fromCenter(center: center, width: radius * 2, height: radius * 2);
    canvas.drawArc(rect, 0, math.pi, true, paint);
  }

  void _drawTrapezoid(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final topWidth = radius * 0.8;
    final bottomWidth = radius * 1.4;
    final height = radius * 1.2;

    path.moveTo(center.dx - topWidth / 2, center.dy - height / 2);
    path.lineTo(center.dx + topWidth / 2, center.dy - height / 2);
    path.lineTo(center.dx + bottomWidth / 2, center.dy + height / 2);
    path.lineTo(center.dx - bottomWidth / 2, center.dy + height / 2);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Mascot painter class
class MascotPainter extends CustomPainter {
  final MascotType mascotType;
  final MascotState state;
  final double animationValue;

  MascotPainter({
    required this.mascotType,
    required this.state,
    this.animationValue = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Apply animation transform
    canvas.save();

    switch (state) {
      case MascotState.idle:
        final bounce = math.sin(animationValue * math.pi * 2) * (radius * 0.1);
        canvas.translate(0, bounce);
        break;
      case MascotState.correct:
        final scale = 1.0 + math.sin(animationValue * math.pi * 4) * 0.15;
        canvas.scale(scale);
        break;
      case MascotState.wrong:
        final shake = math.sin(animationValue * math.pi * 8) * (radius * 0.1);
        canvas.translate(shake, 0);
        break;
      case MascotState.celebrate:
        final jump = (math.sin(animationValue * math.pi * 2)).abs() * (radius * 0.4);
        canvas.translate(0, -jump);
        break;
    }

    switch (mascotType) {
      case MascotType.lion:
        _drawLion(canvas, center, radius);
        break;
      case MascotType.panda:
        _drawPanda(canvas, center, radius);
        break;
      case MascotType.elephant:
        _drawElephant(canvas, center, radius);
        break;
      case MascotType.monkey:
        _drawMonkey(canvas, center, radius);
        break;
      case MascotType.bunny:
        _drawBunny(canvas, center, radius);
        break;
    }

    canvas.restore();
  }

  void _drawLion(Canvas canvas, Offset center, double radius) {
    final paint = Paint();

    // Mane
    paint.color = Colors.orange.shade600;
    canvas.drawCircle(center, radius * 0.8, paint);

    // Head
    paint.color = Colors.orange.shade400;
    canvas.drawCircle(center, radius * 0.6, paint);

    // Eyes
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - radius * 0.2, center.dy - radius * 0.1), radius * 0.08, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.2, center.dy - radius * 0.1), radius * 0.08, paint);

    // Nose
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx, center.dy + radius * 0.15), radius * 0.03, paint);

    // Mouth
    final mouthPath = Path();
    mouthPath.moveTo(center.dx, center.dy + radius * 0.18);
    mouthPath.quadraticBezierTo(center.dx - radius * 0.15, center.dy + radius * 0.3, center.dx - radius * 0.08, center.dy + radius * 0.35);
    mouthPath.moveTo(center.dx, center.dy + radius * 0.18);
    mouthPath.quadraticBezierTo(center.dx + radius * 0.15, center.dy + radius * 0.3, center.dx + radius * 0.08, center.dy + radius * 0.35);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawPath(mouthPath, paint);

    // Add expression based on state
    if (state == MascotState.correct) {
      // Happy eyes
      paint.color = Colors.green;
      paint.style = PaintingStyle.fill;
      canvas.drawCircle(Offset(center.dx - radius * 0.2, center.dy - radius * 0.1), radius * 0.04, paint);
      canvas.drawCircle(Offset(center.dx + radius * 0.2, center.dy - radius * 0.1), radius * 0.04, paint);
    } else if (state == MascotState.wrong) {
      // Sad eyes
      paint.color = Colors.red;
      paint.style = PaintingStyle.stroke;
      paint.strokeWidth = 4;
      canvas.drawLine(
        Offset(center.dx - radius * 0.25, center.dy - radius * 0.15),
        Offset(center.dx - radius * 0.15, center.dy - radius * 0.05),
        paint,
      );
      canvas.drawLine(
        Offset(center.dx + radius * 0.15, center.dy - radius * 0.05),
        Offset(center.dx + radius * 0.25, center.dy - radius * 0.15),
        paint,
      );
    }
  }

  void _drawPanda(Canvas canvas, Offset center, double radius) {
    final paint = Paint();

    // Ears
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - radius * 0.5, center.dy - radius * 0.5), radius * 0.25, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.5, center.dy - radius * 0.5), radius * 0.25, paint);

    // Head
    paint.color = Colors.white;
    canvas.drawCircle(center, radius * 0.6, paint);

    // Eye patches
    paint.color = Colors.black;
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx - radius * 0.2, center.dy - radius * 0.1), width: radius * 0.3, height: radius * 0.4), paint);
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx + radius * 0.2, center.dy - radius * 0.1), width: radius * 0.3, height: radius * 0.4), paint);

    // Eyes
    paint.color = Colors.white;
    canvas.drawCircle(Offset(center.dx - radius * 0.2, center.dy - radius * 0.1), radius * 0.08, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.2, center.dy - radius * 0.1), radius * 0.08, paint);

    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - radius * 0.2, center.dy - radius * 0.1), radius * 0.04, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.2, center.dy - radius * 0.1), radius * 0.04, paint);

    // Nose
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx, center.dy + radius * 0.1), radius * 0.04, paint);

    // Mouth
    final mouthPath = Path();
    mouthPath.moveTo(center.dx, center.dy + radius * 0.14);
    mouthPath.quadraticBezierTo(center.dx - radius * 0.15, center.dy + radius * 0.25, center.dx - radius * 0.08, center.dy + radius * 0.28);
    mouthPath.moveTo(center.dx, center.dy + radius * 0.14);
    mouthPath.quadraticBezierTo(center.dx + radius * 0.15, center.dy + radius * 0.25, center.dx + radius * 0.08, center.dy + radius * 0.28);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawPath(mouthPath, paint);
  }

  void _drawElephant(Canvas canvas, Offset center, double radius) {
    final paint = Paint();

    // Head
    paint.color = Colors.grey.shade400;
    canvas.drawCircle(center, radius * 0.6, paint);

    // Ears
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx - radius * 0.6, center.dy - radius * 0.2), width: radius * 0.4, height: radius * 0.8), paint);
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx + radius * 0.6, center.dy - radius * 0.2), width: radius * 0.4, height: radius * 0.8), paint);

    // Trunk
    final trunkPath = Path();
    trunkPath.moveTo(center.dx, center.dy + radius * 0.2);
    trunkPath.quadraticBezierTo(center.dx - radius * 0.3, center.dy + radius * 0.8, center.dx - radius * 0.1, center.dy + radius * 1.2);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = radius * 0.18;
    paint.strokeCap = StrokeCap.round;
    canvas.drawPath(trunkPath, paint);

    // Eyes
    paint.style = PaintingStyle.fill;
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - radius * 0.15, center.dy - radius * 0.1), radius * 0.06, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.15, center.dy - radius * 0.1), radius * 0.06, paint);
  }

  void _drawMonkey(Canvas canvas, Offset center, double radius) {
    final paint = Paint();

    // Head
    paint.color = Colors.brown.shade400;
    canvas.drawCircle(center, radius * 0.6, paint);

    // Face
    paint.color = Colors.brown.shade200;
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.1), width: radius * 0.7, height: radius * 0.8), paint);

    // Ears
    paint.color = Colors.brown.shade400;
    canvas.drawCircle(Offset(center.dx - radius * 0.5, center.dy - radius * 0.3), radius * 0.2, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.5, center.dy - radius * 0.3), radius * 0.2, paint);

    // Eyes
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - radius * 0.2, center.dy - radius * 0.05), radius * 0.08, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.2, center.dy - radius * 0.05), radius * 0.08, paint);

    // Nose
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx, center.dy + radius * 0.1), radius * 0.05, paint);

    // Mouth
    final mouthPath = Path();
    mouthPath.moveTo(center.dx, center.dy + radius * 0.15);
    mouthPath.quadraticBezierTo(center.dx - radius * 0.2, center.dy + radius * 0.3, center.dx - radius * 0.1, center.dy + radius * 0.35);
    mouthPath.moveTo(center.dx, center.dy + radius * 0.15);
    mouthPath.quadraticBezierTo(center.dx + radius * 0.2, center.dy + radius * 0.3, center.dx + radius * 0.1, center.dy + radius * 0.35);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawPath(mouthPath, paint);
  }

  void _drawBunny(Canvas canvas, Offset center, double radius) {
    final paint = Paint();

    // Ears
    paint.color = Colors.pink.shade100;
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx - radius * 0.3, center.dy - radius * 0.8), width: radius * 0.25, height: radius * 0.6), paint);
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx + radius * 0.3, center.dy - radius * 0.8), width: radius * 0.25, height: radius * 0.6), paint);

    paint.color = Colors.pink.shade300;
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx - radius * 0.3, center.dy - radius * 0.8), width: radius * 0.1, height: radius * 0.3), paint);
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx + radius * 0.3, center.dy - radius * 0.8), width: radius * 0.1, height: radius * 0.3), paint);

    // Head
    paint.color = Colors.white;
    canvas.drawCircle(center, radius * 0.6, paint);

    // Eyes
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - radius * 0.2, center.dy - radius * 0.1), radius * 0.08, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.2, center.dy - radius * 0.1), radius * 0.08, paint);

    // Nose (triangle)
    paint.color = Colors.pink;
    final nosePath = Path();
    nosePath.moveTo(center.dx, center.dy + radius * 0.05);
    nosePath.lineTo(center.dx - radius * 0.05, center.dy + radius * 0.15);
    nosePath.lineTo(center.dx + radius * 0.05, center.dy + radius * 0.15);
    nosePath.close();
    canvas.drawPath(nosePath, paint);

    // Mouth
    paint.color = Colors.black;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    final mouthPath = Path();
    mouthPath.moveTo(center.dx, center.dy + radius * 0.15);
    mouthPath.quadraticBezierTo(center.dx - radius * 0.1, center.dy + radius * 0.25, center.dx - radius * 0.05, center.dy + radius * 0.28);
    mouthPath.moveTo(center.dx, center.dy + radius * 0.15);
    mouthPath.quadraticBezierTo(center.dx + radius * 0.1, center.dy + radius * 0.25, center.dx + radius * 0.05, center.dy + radius * 0.28);
    canvas.drawPath(mouthPath, paint);

    // Whiskers
    canvas.drawLine(Offset(center.dx - radius * 0.4, center.dy + radius * 0.1), Offset(center.dx - radius * 0.15, center.dy + radius * 0.15), paint);
    canvas.drawLine(Offset(center.dx - radius * 0.4, center.dy + radius * 0.2), Offset(center.dx - radius * 0.15, center.dy + radius * 0.2), paint);
    canvas.drawLine(Offset(center.dx + radius * 0.15, center.dy + radius * 0.15), Offset(center.dx + radius * 0.4, center.dy + radius * 0.1), paint);
    canvas.drawLine(Offset(center.dx + radius * 0.15, center.dy + radius * 0.2), Offset(center.dx + radius * 0.4, center.dy + radius * 0.2), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Shape data class
class ShapeData {
  final ShapeType type;
  final Color color;
  final String name;

  ShapeData({
    required this.type,
    required this.color,
    required this.name,
  });
}

// Game level data
class GameLevel {
  final int level;
  final List<ShapeData> shapes;

  GameLevel({
    required this.level,
    required this.shapes,
  });
}

// Helper class for generating levels with enhanced vibrant colors
class LevelGenerator {
  static final List<ShapeData> allShapes = [
    ShapeData(type: ShapeType.circle, color: Colors.red.shade600, name: 'Circle'),
    ShapeData(type: ShapeType.square, color: Colors.blue.shade600, name: 'Square'),
    ShapeData(type: ShapeType.triangle, color: Colors.green.shade600, name: 'Triangle'),
    ShapeData(type: ShapeType.rectangle, color: Colors.orange.shade600, name: 'Rectangle'),
    ShapeData(type: ShapeType.diamond, color: Colors.purple.shade600, name: 'Diamond'),
    ShapeData(type: ShapeType.heart, color: Colors.pink.shade600, name: 'Heart'),
    ShapeData(type: ShapeType.star, color: Colors.yellow.shade600, name: 'Star'),
    ShapeData(type: ShapeType.pentagon, color: Colors.teal.shade600, name: 'Pentagon'),
    ShapeData(type: ShapeType.hexagon, color: Colors.indigo.shade600, name: 'Hexagon'),
    ShapeData(type: ShapeType.oval, color: Colors.cyan.shade600, name: 'Oval'),
    ShapeData(type: ShapeType.semicircle, color: Colors.lime.shade600, name: 'Semi-Circle'),
    ShapeData(type: ShapeType.trapezoid, color: Colors.amber.shade600, name: 'Trapezoid'),
  ];

  static GameLevel generateLevel(int levelNumber) {
    int shapeCount;
    switch (levelNumber) {
      case 1: shapeCount = 2; break;
      case 2: shapeCount = 4; break;
      case 3: shapeCount = 6; break;
      case 4: shapeCount = 8; break;
      case 5: shapeCount = 10; break;
      case 6: shapeCount = 12; break;
      default: shapeCount = 2; break;
    }

    List<ShapeData> levelShapes = allShapes.take(shapeCount).toList();
    return GameLevel(level: levelNumber, shapes: levelShapes);
  }
}

// Enhanced draggable shape widget with bounce animation - RESPONSIVE SIZE
class DraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final double size;
  final VoidCallback? onDragStarted;
  final VoidCallback? onDragEnd;

  const DraggableShape({
    Key? key,
    required this.shapeData,
    required this.size,
    this.onDragStarted,
    this.onDragEnd,
  }) : super(key: key);

  @override
  _DraggableShapeState createState() => _DraggableShapeState();
}

class _DraggableShapeState extends State<DraggableShape>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        double bounce = math.sin(_animation.value * math.pi * 2) * (widget.size * 0.04);
        return Transform.translate(
          offset: Offset(0, bounce),
          child: Draggable<ShapeData>(
            data: widget.shapeData,
            onDragStarted: () {
              LevelManager.onCorrectAction(); // Add sound feedback
              widget.onDragStarted?.call();
            },
            onDragEnd: (_) => widget.onDragEnd?.call(),
            feedback: Container(
              width: widget.size * 1.3,
              height: widget.size * 1.3,
              child: CustomPaint(
                painter: ShapePainter(
                  shapeType: widget.shapeData.type,
                  color: widget.shapeData.color.withOpacity(0.8),
                ),
              ),
            ),
            childWhenDragging: Container(
              width: widget.size,
              height: widget.size,
              child: CustomPaint(
                painter: ShapePainter(
                  shapeType: widget.shapeData.type,
                  color: widget.shapeData.color.withOpacity(0.3),
                ),
              ),
            ),
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.size * 0.1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, widget.size * 0.04),
                    blurRadius: widget.size * 0.08,
                  ),
                ],
              ),
              child: CustomPaint(
                painter: ShapePainter(
                  shapeType: widget.shapeData.type,
                  color: widget.shapeData.color,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Enhanced shape target widget with glow effect - RESPONSIVE SIZE
class ShapeTarget extends StatefulWidget {
  final ShapeData targetShape;
  final double size;
  final Function(ShapeData) onAccept;
  final Function(ShapeData) onWillAccept;
  final Function() onLeave;
  final bool isMatched;

  const ShapeTarget({
    Key? key,
    required this.targetShape,
    required this.size,
    required this.onAccept,
    required this.onWillAccept,
    required this.onLeave,
    this.isMatched = false,
  }) : super(key: key);

  @override
  _ShapeTargetState createState() => _ShapeTargetState();
}

class _ShapeTargetState extends State<ShapeTarget>
    with TickerProviderStateMixin {
  bool _isHovering = false;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return DragTarget<ShapeData>(
          onAccept: (data) {
            if (data.type == widget.targetShape.type) {
              LevelManager.onCorrectAction(); // Correct match sound
            } else {
              LevelManager.onWrongAction(); // Wrong match sound
            }
            widget.onAccept(data);
          },
          onWillAccept: (data) {
            widget.onWillAccept(data!);
            return data.type == widget.targetShape.type;
          },
          onMove: (details) {
            if (!_isHovering) {
              setState(() => _isHovering = true);
            }
          },
          onLeave: (data) {
            setState(() => _isHovering = false);
            widget.onLeave();
          },
          builder: (context, candidateData, rejectedData) {
            return Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                border: Border.all(
                  color: _isHovering
                      ? Colors.green.shade400
                      : widget.isMatched
                      ? Colors.green.shade300
                      : Colors.grey.withOpacity(0.6),
                  width: _isHovering ? widget.size * 0.05 : widget.size * 0.033,
                ),
                borderRadius: BorderRadius.circular(widget.size * 0.133),
                color: _isHovering
                    ? Colors.green.withOpacity(0.3)
                    : widget.isMatched
                    ? Colors.green.withOpacity(0.15)
                    : Colors.white.withOpacity(0.15),
                boxShadow: _isHovering || widget.isMatched
                    ? [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.4),
                    offset: Offset(0, widget.size * 0.033),
                    blurRadius: widget.size * 0.1,
                  ),
                ]
                    : null,
              ),
              child: Transform.scale(
                scale: widget.isMatched ? 1.0 : _pulseAnimation.value,
                child: widget.isMatched
                    ? CustomPaint(
                  painter: ShapePainter(
                    shapeType: widget.targetShape.type,
                    color: widget.targetShape.color,
                  ),
                )
                    : CustomPaint(
                  painter: ShapePainter(
                    shapeType: widget.targetShape.type,
                    color: Colors.grey.withOpacity(0.5),
                    isOutline: true,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// Enhanced animated mascot widget - RESPONSIVE SIZE
class AnimatedMascot extends StatefulWidget {
  final MascotType mascotType;
  final MascotState state;
  final double size;

  const AnimatedMascot({
    Key? key,
    required this.mascotType,
    required this.state,
    required this.size,
  }) : super(key: key);

  @override
  _AnimatedMascotState createState() => _AnimatedMascotState();
}

class _AnimatedMascotState extends State<AnimatedMascot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.repeat();
  }

  @override
  void didUpdateWidget(AnimatedMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state != oldWidget.state) {
      switch (widget.state) {
        case MascotState.correct:
        case MascotState.wrong:
          _controller.reset();
          _controller.forward().then((_) {
            if (mounted) _controller.repeat();
          });
          break;
        case MascotState.celebrate:
          _controller.reset();
          _controller.repeat();
          break;
        default:
          break;
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          size: Size(widget.size, widget.size),
          painter: MascotPainter(
            mascotType: widget.mascotType,
            state: widget.state,
            animationValue: _animation.value,
          ),
        );
      },
    );
  }
}

// Main game widget
class ToddlerShapeGameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toddler Shape Learning Game',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Comic Sans MS',
      ),
      home: ShapeGameScreen(),
    );
  }
}

// Game screen widget with responsive design and Level Manager integration
class ShapeGameScreen extends StatefulWidget {
  @override
  _ShapeGameScreenState createState() => _ShapeGameScreenState();
}

class _ShapeGameScreenState extends State<ShapeGameScreen>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;

  GameLevel? currentLevel;
  int currentLevelNumber = 1;
  List<ShapeData> matchedShapes = [];
  MascotState mascotState = MascotState.idle;
  bool isGameComplete = false;

  // Level Manager tracking variables
  late DateTime _levelStartTime;
  int _attempts = 0;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      duration: Duration(seconds: 10),
      vsync: this,
    );
    _backgroundAnimation = Tween<double>(begin: 0, end: 1).animate(_backgroundController);
    _backgroundController.repeat();

    // Initialize Level Manager
    LevelManager.initialize().then((_) {
      _loadLevel();
    });
  }

  void _loadLevel() {
    setState(() {
      currentLevel = LevelGenerator.generateLevel(currentLevelNumber);
      matchedShapes.clear();
      isGameComplete = false;
      mascotState = MascotState.idle;
      _attempts = 0;
    });

    // Start level tracking
    _levelStartTime = LevelManager.startLevel();
  }

  void _onShapeMatched(ShapeData shape) {
    setState(() {
      if (!matchedShapes.contains(shape)) {
        matchedShapes.add(shape);
        mascotState = MascotState.correct;

        // Check if level is complete
        if (matchedShapes.length == currentLevel!.shapes.length) {
          isGameComplete = true;
          mascotState = MascotState.celebrate;
          LevelManager.onLevelSuccess();
          _finishLevel();
        }
      }
    });

    // Reset mascot state after animation
    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          mascotState = isGameComplete ? MascotState.celebrate : MascotState.idle;
        });
      }
    });
  }

  void _onWrongMatch() {
    setState(() {
      mascotState = MascotState.wrong;
      _attempts++;
    });

    // Reset mascot state after animation
    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
        });
      }
    });
  }

  // Complete level with Level Manager integration
  void _finishLevel() async {
    if (currentLevel == null) return;

    final isPerfect = _attempts == 0;

    final levelResult = LevelManager.buildBasicLevelResult(
      levelNumber: currentLevelNumber,
      startTime: _levelStartTime,
      attempts: _attempts,
      matchedCount: matchedShapes.length,
      targetCount: currentLevel!.shapes.length,
      isPerfect: isPerfect,
    );

    await LevelManager.finishLevel(context, levelResult);
  }

  void _nextLevel() {
    setState(() {
      currentLevelNumber++;
      if (currentLevelNumber > 6) {
        currentLevelNumber = 1; // Loop back to level 1
      }
      _loadLevel();
    });
  }

  void _handleDragAccept(ShapeData droppedShape, ShapeData targetShape) {
    if (droppedShape.type == targetShape.type) {
      _onShapeMatched(targetShape);
    } else {
      _onWrongMatch();
    }
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentLevel == null) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final screenSize = MediaQuery.of(context).size;
    final isLandscape = screenSize.width > screenSize.height;
    final padding = ResponsiveHelper.getScreenPadding(context);
    final shapeSize = ResponsiveHelper.getShapeSize(context);
    final targetSize = ResponsiveHelper.getTargetSize(context);
    final mascotSize = ResponsiveHelper.getMascotSize(context);

    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.lightBlue.shade100,
                  Colors.lightGreen.shade100,
                  Colors.yellow.shade100,
                ],
              ),
            ),
            child: CustomPaint(
              painter: ToddlerBackgroundPainter(animation: _backgroundAnimation.value),
              child: SafeArea(
                child: isLandscape ? _buildLandscapeLayout(padding, shapeSize, targetSize, mascotSize)
                    : _buildPortraitLayout(padding, shapeSize, targetSize, mascotSize),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPortraitLayout(EdgeInsets padding, double shapeSize, double targetSize, double mascotSize) {
    return Column(
      children: [
        // Header with star display
        _buildHeader(padding, mascotSize),

        // Game completion message
        if (isGameComplete) _buildCompletionMessage(padding),

        // Game area
        Expanded(
          child: Padding(
            padding: padding,
            child: Column(
              children: [
                // Instructions
                _buildInstructions(padding),
                SizedBox(height: ResponsiveHelper.getFontSize(context, 16)),

                // Target shapes area
                Expanded(
                  flex: 3,
                  child: _buildTargetGrid(targetSize),
                ),

                SizedBox(height: ResponsiveHelper.getFontSize(context, 20)),

                // Draggable shapes label
                _buildDraggableLabel(padding),
                SizedBox(height: ResponsiveHelper.getFontSize(context, 12)),

                // Draggable shapes
                Expanded(
                  flex: 2,
                  child: _buildDraggableShapes(shapeSize, false),
                ),
              ],
            ),
          ),
        ),

        // Bottom controls
        _buildBottomControls(padding),
      ],
    );
  }

  Widget _buildLandscapeLayout(EdgeInsets padding, double shapeSize, double targetSize, double mascotSize) {
    return Column(
      children: [
        // Header with star display
        _buildHeader(padding, mascotSize),

        // Game completion message
        if (isGameComplete) _buildCompletionMessage(padding),

        // Game area
        Expanded(
          child: Padding(
            padding: padding,
            child: Row(
              children: [
                // Left side - Target shapes
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      _buildInstructions(padding),
                      SizedBox(height: ResponsiveHelper.getFontSize(context, 12)),
                      Expanded(child: _buildTargetGrid(targetSize)),
                    ],
                  ),
                ),

                SizedBox(width: ResponsiveHelper.getFontSize(context, 16)),

                // Right side - Draggable shapes
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      _buildDraggableLabel(padding),
                      SizedBox(height: ResponsiveHelper.getFontSize(context, 12)),
                      Expanded(child: _buildDraggableShapes(shapeSize, true)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Bottom controls
        _buildBottomControls(padding),
      ],
    );
  }

  Widget _buildHeader(EdgeInsets padding, double mascotSize) {
    return Container(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.getFontSize(context, 12),
              vertical: ResponsiveHelper.getFontSize(context, 6),
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(ResponsiveHelper.getFontSize(context, 15)),
              border: Border.all(color: Colors.purple.shade300, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Level ${currentLevel!.level}',
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getFontSize(context, 20),
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade700,
                  ),
                ),
                SizedBox(width: 8),
                // Add star display for current level
                LevelManager.buildLevelStarDisplay(
                  currentLevelNumber,
                  size: ResponsiveHelper.getFontSize(context, 16),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              shape: BoxShape.circle,
            ),
            padding: EdgeInsets.all(ResponsiveHelper.getFontSize(context, 6)),
            child: AnimatedMascot(
              mascotType: MascotType.bunny,
              state: mascotState,
              size: mascotSize,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.getFontSize(context, 12),
              vertical: ResponsiveHelper.getFontSize(context, 6),
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(ResponsiveHelper.getFontSize(context, 15)),
              border: Border.all(color: Colors.green.shade300, width: 2),
            ),
            child: Text(
              '${matchedShapes.length}/${currentLevel!.shapes.length}',
              style: TextStyle(
                fontSize: ResponsiveHelper.getFontSize(context, 16),
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionMessage(EdgeInsets padding) {
    return Container(
      margin: padding,
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.yellow.shade200, Colors.orange.shade200],
        ),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getFontSize(context, 20)),
        border: Border.all(color: Colors.orange.shade400, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.3),
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            '🎉 Amazing Work! 🎉',
            style: TextStyle(
              fontSize: ResponsiveHelper.getFontSize(context, 22),
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade700,
            ),
          ),
          SizedBox(height: ResponsiveHelper.getFontSize(context, 8)),
          ElevatedButton(
            onPressed: _nextLevel,
            child: Text(
              'Next Level',
              style: TextStyle(
                fontSize: ResponsiveHelper.getFontSize(context, 14),
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.getFontSize(context, 20),
                vertical: ResponsiveHelper.getFontSize(context, 12),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(ResponsiveHelper.getFontSize(context, 20)),
              ),
              elevation: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructions(EdgeInsets padding) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.getFontSize(context, 12),
        vertical: ResponsiveHelper.getFontSize(context, 6),
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getFontSize(context, 15)),
        border: Border.all(color: Colors.purple.shade200, width: 2),
      ),
      child: Text(
        'Match the shapes!',
        style: TextStyle(
          fontSize: ResponsiveHelper.getFontSize(context, 18),
          fontWeight: FontWeight.bold,
          color: Colors.purple.shade700,
        ),
      ),
    );
  }

  Widget _buildTargetGrid(double targetSize) {
    final crossAxisCount = ResponsiveHelper.getCrossAxisCount(context, currentLevel!.shapes.length);

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1,
        crossAxisSpacing: ResponsiveHelper.getFontSize(context, 12),
        mainAxisSpacing: ResponsiveHelper.getFontSize(context, 12),
      ),
      itemCount: currentLevel!.shapes.length,
      itemBuilder: (context, index) {
        final shape = currentLevel!.shapes[index];
        final isMatched = matchedShapes.any((s) => s.type == shape.type);

        return ShapeTarget(
          targetShape: shape,
          size: targetSize,
          isMatched: isMatched,
          onAccept: (droppedShape) => _handleDragAccept(droppedShape, shape),
          onWillAccept: (data) {
            // Visual feedback when hovering
          },
          onLeave: () {
            // Reset hover state
          },
        );
      },
    );
  }

  Widget _buildDraggableLabel(EdgeInsets padding) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.getFontSize(context, 12),
        vertical: ResponsiveHelper.getFontSize(context, 6),
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getFontSize(context, 15)),
        border: Border.all(color: Colors.blue.shade200, width: 2),
      ),
      child: Text(
        'Drag shapes here:',
        style: TextStyle(
          fontSize: ResponsiveHelper.getFontSize(context, 15),
          fontWeight: FontWeight.bold,
          color: Colors.blue.shade700,
        ),
      ),
    );
  }

  Widget _buildDraggableShapes(double shapeSize, bool isLandscape) {
    final shapes = currentLevel!.shapes.map((shape) {
      final isMatched = matchedShapes.any((s) => s.type == shape.type);

      if (isMatched) {
        // Show placeholder for matched shapes
        return Container(
          margin: EdgeInsets.symmetric(horizontal: ResponsiveHelper.getFontSize(context, 8)),
          width: shapeSize,
          height: shapeSize,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.green.shade400,
              width: 3,
              style: BorderStyle.solid,
            ),
            borderRadius: BorderRadius.circular(shapeSize * 0.1),
            color: Colors.green.withOpacity(0.15),
          ),
          child: Icon(
            Icons.check_circle,
            color: Colors.green,
            size: shapeSize * 0.4,
          ),
        );
      }

      return Container(
        margin: EdgeInsets.symmetric(horizontal: ResponsiveHelper.getFontSize(context, 8)),
        child: DraggableShape(
          shapeData: shape,
          size: shapeSize,
          onDragStarted: () {
            // Optional: Add drag start feedback
          },
          onDragEnd: () {
            // Check if dropped in wrong area
            Future.delayed(Duration(milliseconds: 100), () {
              if (mounted && !matchedShapes.any((s) => s.type == shape.type)) {
                // Only show wrong animation if not matched
                // This prevents false negatives
              }
            });
          },
        ),
      );
    }).toList();

    if (isLandscape) {
      // In landscape, stack shapes vertically
      return SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: shapes.map((shape) =>
              Padding(
                padding: EdgeInsets.symmetric(vertical: ResponsiveHelper.getFontSize(context, 8)),
                child: shape,
              )
          ).toList(),
        ),
      );
    } else {
      // In portrait, scroll horizontally
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: shapes,
        ),
      );
    }
  }

  Widget _buildBottomControls(EdgeInsets padding) {
    return Container(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                currentLevelNumber = math.max(1, currentLevelNumber - 1);
                _loadLevel();
              });
            },
            child: Icon(Icons.arrow_back, size: ResponsiveHelper.getFontSize(context, 24)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: CircleBorder(),
              padding: EdgeInsets.all(ResponsiveHelper.getFontSize(context, 15)),
              elevation: 6,
            ),
          ),

          ElevatedButton(
            onPressed: _loadLevel,
            child: Icon(Icons.refresh, size: ResponsiveHelper.getFontSize(context, 24)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: CircleBorder(),
              padding: EdgeInsets.all(ResponsiveHelper.getFontSize(context, 15)),
              elevation: 6,
            ),
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                currentLevelNumber = math.min(6, currentLevelNumber + 1);
                _loadLevel();
              });
            },
            child: Icon(Icons.arrow_forward, size: ResponsiveHelper.getFontSize(context, 24)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: CircleBorder(),
              padding: EdgeInsets.all(ResponsiveHelper.getFontSize(context, 15)),
              elevation: 6,
            ),
          ),
        ],
      ),
    );
  }
}

// Main function to run the app
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Level Manager
  await LevelManager.initialize();

  runApp(ToddlerShapeGameApp());
}