import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:math' as math;
import 'dart:async';
import 'game_components.dart'; // Assuming you have this file for ShapeData etc.
import 'core/level_manager.dart'; // Assuming you have this file for LevelManager

// Define custom gold color
const Color goldColor = Color(0xFFFFD700);

// Animal Safari Background Painter
class AnimalSafariBackgroundPainter extends CustomPainter {
  final double animation;

  AnimalSafariBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw safari landscape
    _drawSafariBackground(canvas, size);
    // Draw animated trees
    _drawAnimatedTrees(canvas, size);
    // Draw moving clouds
    _drawMovingClouds(canvas, size);
    // Draw flying birds
    _drawFlyingBirds(canvas, size);
    // Draw grass animation
    _drawAnimatedGrass(canvas, size);
    // Draw safari sun
    _drawSafariSun(canvas, size);
  }

  void _drawSafariBackground(Canvas canvas, Size size) {
    // Sky gradient
    final skyGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.center,
      colors: [
        Color(0xFF87CEEB), // Sky blue
        Color(0xFFFFE4B5), // Light orange
      ],
    );

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * 0.6),
      Paint()..shader = skyGradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height * 0.6)),
    );

    // Ground gradient
    final groundGradient = LinearGradient(
      begin: Alignment.center,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFDEB887), // Burlywood
        Color(0xFF8FBC8F), // Dark sea green
        Color(0xFF228B22), // Forest green
      ],
    );

    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.6, size.width, size.height * 0.4),
      Paint()..shader = groundGradient.createShader(Rect.fromLTWH(0, size.height * 0.6, size.width, size.height * 0.4)),
    );
  }

  void _drawAnimatedTrees(Canvas canvas, Size size) {
    final treePaint = Paint()..style = PaintingStyle.fill;

    // Tree positions
    final trees = [
      {'x': size.width * 0.1, 'y': size.height * 0.7, 'height': 80.0},
      {'x': size.width * 0.85, 'y': size.height * 0.75, 'height': 60.0},
      {'x': size.width * 0.05, 'y': size.height * 0.8, 'height': 45.0},
      {'x': size.width * 0.9, 'y': size.height * 0.85, 'height': 35.0},
    ];

    for (int i = 0; i < trees.length; i++) {
      double sway = math.sin(animation * 1.5 + i * 0.5) * 3;
      double x = (trees[i]['x']! as double) + sway;
      double y = trees[i]['y']! as double;
      double height = trees[i]['height']! as double;

      // Tree trunk
      treePaint.color = Color(0xFF8B4513); // Saddle brown
      canvas.drawRect(
        Rect.fromLTWH(x - 8, y, 16, height * 0.4),
        treePaint,
      );

      // Tree leaves (green circle)
      treePaint.color = Color(0xFF228B22); // Forest green
      canvas.drawCircle(
        Offset(x, y - height * 0.3),
        height * 0.4,
        treePaint,
      );

      // Add some fruits (red circles)
      for (int j = 0; j < 3; j++) {
        double angle = j * 2 * math.pi / 3 + animation * 0.2;
        double fruitX = x + (height * 0.25) * math.cos(angle);
        double fruitY = y - height * 0.3 + (height * 0.15) * math.sin(angle);

        treePaint.color = Colors.red.shade600;
        canvas.drawCircle(Offset(fruitX, fruitY), 4, treePaint);
      }
    }
  }

  void _drawMovingClouds(Canvas canvas, Size size) {
    final cloudPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    final clouds = [
      {'x': size.width * 0.2, 'y': size.height * 0.15, 'size': 30.0},
      {'x': size.width * 0.7, 'y': size.height * 0.25, 'size': 25.0},
      {'x': size.width * 0.5, 'y': size.height * 0.1, 'size': 20.0},
    ];

    for (int i = 0; i < clouds.length; i++) {
      double drift = (animation * 15 + i * 30) % size.width;
      double x = drift;
      double y = clouds[i]['y']! as double;
      double size_cloud = clouds[i]['size']! as double;

      // Draw cloud as overlapping circles
      for (int j = 0; j < 4; j++) {
        canvas.drawCircle(
          Offset(x + j * size_cloud * 0.4, y + (j % 2 == 0 ? 0 : -size_cloud * 0.2)),
          size_cloud * (0.8 + (j == 1 ? 0.3 : 0.0)),
          cloudPaint,
        );
      }
    }
  }

  void _drawFlyingBirds(Canvas canvas, Size size) {
    final birdPaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Flying birds in formation
    for (int i = 0; i < 5; i++) {
      double progress = (animation * 0.3 + i * 0.1) % 1.0;
      double x = size.width * progress;
      double y = size.height * 0.2 + math.sin(progress * math.pi * 4) * 20 + i * 10;

      // Simple bird shape (V)
      Path birdPath = Path();
      birdPath.moveTo(x - 8, y);
      birdPath.lineTo(x, y - 5);
      birdPath.lineTo(x + 8, y);

      canvas.drawPath(birdPath, birdPaint);
    }
  }

  void _drawAnimatedGrass(Canvas canvas, Size size) {
    final grassPaint = Paint()
      ..color = Color(0xFF32CD32) // Lime green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Animated grass blades
    for (int i = 0; i < 50; i++) {
      double x = (i * size.width / 50) + (i * 17) % size.width;
      double baseY = size.height * 0.9;
      double grassHeight = 15 + (i % 3) * 5;
      double sway = math.sin(animation * 2 + i * 0.1) * 3;

      canvas.drawLine(
        Offset(x, baseY),
        Offset(x + sway, baseY - grassHeight),
        grassPaint,
      );
    }
  }

  void _drawSafariSun(Canvas canvas, Size size) {
    double sunX = size.width * 0.85;
    double sunY = size.height * 0.15;

    // Sun rays with rotation
    final rayPaint = Paint()
      ..color = Colors.orange.shade400
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 12; i++) {
      double angle = (i * math.pi / 6) + animation * 0.5;
      double startRadius = 25;
      double endRadius = 40;

      canvas.drawLine(
        Offset(sunX + startRadius * math.cos(angle), sunY + startRadius * math.sin(angle)),
        Offset(sunX + endRadius * math.cos(angle), sunY + endRadius * math.sin(angle)),
        rayPaint,
      );
    }

    // Sun body
    final sunPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.yellow.shade200, Colors.orange.shade400],
      ).createShader(Rect.fromCircle(center: Offset(sunX, sunY), radius: 25));

    canvas.drawCircle(Offset(sunX, sunY), 25, sunPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Animal Shape Painter - MISSING CLASS ADDED
class AnimalShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;
  final double animation;

  AnimalShapePainter({
    required this.shapeType,
    required this.color,
    required this.animation,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..shader = RadialGradient(
        center: Alignment(-0.3, -0.3),
        colors: [
          Colors.white.withOpacity(0.8),
          color,
          color.withOpacity(0.7),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: size.width * 0.4));

    // Add pulsing animation
    double pulse = 1.0 + math.sin(animation * math.pi * 4) * 0.1;
    canvas.scale(pulse);

    // Draw the shape based on type
    switch (shapeType) {
      case ShapeType.circle:
        _drawCircle(canvas, center, size, paint);
        break;
      case ShapeType.square:
        _drawSquare(canvas, center, size, paint);
        break;
      case ShapeType.triangle:
        _drawTriangle(canvas, center, size, paint);
        break;
      case ShapeType.rectangle:
        _drawRectangle(canvas, center, size, paint);
        break;
      case ShapeType.diamond:
        _drawDiamond(canvas, center, size, paint);
        break;
      case ShapeType.heart:
        _drawHeart(canvas, center, size, paint);
        break;
      case ShapeType.star:
        _drawStar(canvas, center, size, paint);
        break;
      case ShapeType.pentagon:
        _drawPentagon(canvas, center, size, paint);
        break;
      case ShapeType.hexagon:
        _drawHexagon(canvas, center, size, paint);
        break;
      case ShapeType.oval:
        _drawOval(canvas, center, size, paint);
        break;
      case ShapeType.semicircle:
        _drawSemicircle(canvas, center, size, paint);
        break;
      case ShapeType.trapezoid:
        _drawTrapezoid(canvas, center, size, paint);
        break;
    }

    // Add animal-themed border
    _drawAnimalBorder(canvas, center, size);
  }

  void _drawCircle(Canvas canvas, Offset center, Size size, Paint paint) {
    canvas.drawCircle(center, size.width * 0.25, paint);
  }

  void _drawSquare(Canvas canvas, Offset center, Size size, Paint paint) {
    final rect = Rect.fromCenter(
      center: center,
      width: size.width * 0.45,
      height: size.width * 0.45,
    );
    canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(8)), paint);
  }

  void _drawTriangle(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final radius = size.width * 0.25;
    path.moveTo(center.dx, center.dy - radius);
    path.lineTo(center.dx - radius * 0.866, center.dy + radius * 0.5);
    path.lineTo(center.dx + radius * 0.866, center.dy + radius * 0.5);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawRectangle(Canvas canvas, Offset center, Size size, Paint paint) {
    final rect = Rect.fromCenter(
      center: center,
      width: size.width * 0.5,
      height: size.width * 0.3,
    );
    canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(6)), paint);
  }

  void _drawDiamond(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final radius = size.width * 0.25;
    path.moveTo(center.dx, center.dy - radius);
    path.lineTo(center.dx + radius, center.dy);
    path.lineTo(center.dx, center.dy + radius);
    path.lineTo(center.dx - radius, center.dy);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final radius = size.width * 0.15;

    // Left heart bump
    path.addArc(
      Rect.fromCircle(center: Offset(center.dx - radius * 0.5, center.dy - radius * 0.5), radius: radius),
      0, math.pi,
    );

    // Right heart bump
    path.addArc(
      Rect.fromCircle(center: Offset(center.dx + radius * 0.5, center.dy - radius * 0.5), radius: radius),
      0, math.pi,
    );

    // Bottom point
    path.lineTo(center.dx, center.dy + radius * 1.2);
    path.close();

    canvas.drawPath(path, paint);
  }

  void _drawStar(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final outerRadius = size.width * 0.25;
    final innerRadius = outerRadius * 0.4;

    for (int i = 0; i < 10; i++) {
      double angle = (i * math.pi / 5) - math.pi / 2;
      double radius = i.isEven ? outerRadius : innerRadius;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPentagon(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final radius = size.width * 0.25;

    for (int i = 0; i < 5; i++) {
      double angle = (i * 2 * math.pi / 5) - math.pi / 2;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHexagon(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final radius = size.width * 0.25;

    for (int i = 0; i < 6; i++) {
      double angle = i * math.pi / 3;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawOval(Canvas canvas, Offset center, Size size, Paint paint) {
    final rect = Rect.fromCenter(
      center: center,
      width: size.width * 0.5,
      height: size.width * 0.35,
    );
    canvas.drawOval(rect, paint);
  }

  void _drawSemicircle(Canvas canvas, Offset center, Size size, Paint paint) {
    final rect = Rect.fromCenter(
      center: center,
      width: size.width * 0.5,
      height: size.width * 0.5,
    );
    canvas.drawArc(rect, 0, math.pi, true, paint);
  }

  void _drawTrapezoid(Canvas canvas, Offset center, Size size, Paint paint) {
    final path = Path();
    final width = size.width * 0.45;
    final height = size.width * 0.35;

    path.moveTo(center.dx - width * 0.3, center.dy - height * 0.5);
    path.lineTo(center.dx + width * 0.3, center.dy - height * 0.5);
    path.lineTo(center.dx + width * 0.5, center.dy + height * 0.5);
    path.lineTo(center.dx - width * 0.5, center.dy + height * 0.5);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawAnimalBorder(Canvas canvas, Offset center, Size size) {
    final borderPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    // Draw decorative border dots
    final dotRadius = 2.0;
    final borderRadius = size.width * 0.32;

    for (int i = 0; i < 8; i++) {
      double angle = i * math.pi / 4 + animation * 0.5;
      double x = center.dx + borderRadius * math.cos(angle);
      double y = center.dy + borderRadius * math.sin(angle);

      canvas.drawCircle(Offset(x, y), dotRadius, borderPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Animal Mascot Widget
class AnimalMascot extends StatefulWidget {
  final double animation;
  final int score;
  final int timeRemaining;

  const AnimalMascot({
    Key? key,
    required this.animation,
    required this.score,
    required this.timeRemaining,
  }) : super(key: key);

  @override
  _AnimalMascotState createState() => _AnimalMascotState();
}

class _AnimalMascotState extends State<AnimalMascot> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      child: CustomPaint(
        painter: AnimalMascotPainter(
          animation: widget.animation,
          score: widget.score,
          timeRemaining: widget.timeRemaining,
        ),
      ),
    );
  }
}

// Animal Mascot Painter (Safari Guide Lion)
class AnimalMascotPainter extends CustomPainter {
  final double animation;
  final int score;
  final int timeRemaining;

  AnimalMascotPainter({
    required this.animation,
    required this.score,
    required this.timeRemaining,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Lion expressions based on game state
    bool isExcited = score > 100;
    bool isWorried = timeRemaining < 10;

    // Lion body (orange circle)
    final bodyPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.orange.shade300,
          Colors.orange.shade600,
          Colors.orange.shade800,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: size.width * 0.3));

    // Floating animation
    double float = math.sin(animation * 3) * 2;
    Offset lionCenter = Offset(center.dx, center.dy + float);

    canvas.drawCircle(lionCenter, size.width * 0.3, bodyPaint);

    // Lion mane
    final manePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.brown.shade400,
          Colors.brown.shade700,
        ],
      ).createShader(Rect.fromCircle(center: lionCenter, radius: size.width * 0.4));

    // Draw mane spikes
    for (int i = 0; i < 12; i++) {
      double angle = (i * math.pi / 6) + animation * 0.2;
      double maneRadius = size.width * 0.35 + math.sin(animation * 4 + i) * 3;

      Offset manePoint = Offset(
        lionCenter.dx + maneRadius * math.cos(angle),
        lionCenter.dy + maneRadius * math.sin(angle),
      );

      canvas.drawCircle(manePoint, 8, manePaint);
    }

    // Lion face features
    final facePaint = Paint()..style = PaintingStyle.fill;

    // Eyes
    facePaint.color = Colors.black;
    double eyeOffset = size.width * 0.08;
    canvas.drawCircle(
      Offset(lionCenter.dx - eyeOffset, lionCenter.dy - eyeOffset * 0.5),
      4,
      facePaint,
    );
    canvas.drawCircle(
      Offset(lionCenter.dx + eyeOffset, lionCenter.dy - eyeOffset * 0.5),
      4,
      facePaint,
    );

    // Nose (pink triangle)
    facePaint.color = Colors.pink.shade300;
    Path nosePath = Path();
    nosePath.moveTo(lionCenter.dx, lionCenter.dy);
    nosePath.lineTo(lionCenter.dx - 4, lionCenter.dy + 6);
    nosePath.lineTo(lionCenter.dx + 4, lionCenter.dy + 6);
    nosePath.close();
    canvas.drawPath(nosePath, facePaint);

    // Mouth
    final mouthPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    if (isExcited) {
      // Happy roar
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(lionCenter.dx, lionCenter.dy + size.width * 0.12),
          width: size.width * 0.15,
          height: size.width * 0.1,
        ),
        0,
        math.pi,
        false,
        mouthPaint,
      );
    } else if (isWorried) {
      // Worried expression
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(lionCenter.dx, lionCenter.dy + size.width * 0.18),
          width: size.width * 0.12,
          height: size.width * 0.08,
        ),
        math.pi,
        math.pi,
        false,
        mouthPaint,
      );
    } else {
      // Confident smile
      canvas.drawLine(
        Offset(lionCenter.dx - size.width * 0.06, lionCenter.dy + size.width * 0.15),
        Offset(lionCenter.dx + size.width * 0.06, lionCenter.dy + size.width * 0.15),
        mouthPaint,
      );
    }

    // Safari hat
    final hatPaint = Paint()..color = Colors.brown.shade600;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(lionCenter.dx, lionCenter.dy - size.width * 0.35),
        width: size.width * 0.6,
        height: size.width * 0.2,
      ),
      math.pi,
      math.pi,
      true,
      hatPaint,
    );

    // Hat brim
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(lionCenter.dx, lionCenter.dy - size.width * 0.25),
        width: size.width * 0.8,
        height: size.width * 0.15,
      ),
      hatPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Animal Timer Widget
class AnimalSafariTimer extends StatelessWidget {
  final int remainingSeconds;
  final double progress;

  const AnimalSafariTimer({
    Key? key,
    required this.remainingSeconds,
    required this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color timerColor = remainingSeconds > 20 ? Colors.green :
    remainingSeconds > 10 ? Colors.orange :
    Colors.red;

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [
            timerColor.withOpacity(0.3),
            Colors.brown.withOpacity(0.2),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: timerColor.withOpacity(0.8), width: 3),
        boxShadow: [
          BoxShadow(
            color: timerColor.withOpacity(0.5),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'SAFARI',
            style: TextStyle(
              color: timerColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 4),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(timerColor),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$remainingSeconds',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: timerColor,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'SEC',
                    style: TextStyle(
                      color: timerColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Animal Particle Effect
class AnimalParticle extends StatefulWidget {
  final Offset position;
  final String animalEmoji;
  final Color color;

  const AnimalParticle({
    Key? key,
    required this.position,
    required this.animalEmoji,
    required this.color,
  }) : super(key: key);

  @override
  _AnimalParticleState createState() => _AnimalParticleState();
}

class _AnimalParticleState extends State<AnimalParticle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          left: widget.position.dx - 20,
          top: widget.position.dy - 20,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _fadeAnimation.value,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.3),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(0.6),
                      blurRadius: 15,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    widget.animalEmoji,
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Main Level Sixteen Page
class LevelSixteenPage extends StatefulWidget {
  const LevelSixteenPage({Key? key}) : super(key: key);

  @override
  State<LevelSixteenPage> createState() => _LevelSixteenPageState();
}

class _LevelSixteenPageState extends State<LevelSixteenPage>
    with TickerProviderStateMixin {

  // Audio players
  final AudioPlayer _bgAudioPlayer = AudioPlayer();
  final AudioPlayer _sfxAudioPlayer = AudioPlayer();

  // Animation controllers
  late AnimationController _backgroundController;
  late AnimationController _gameController;
  late AnimationController _mascotController;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _gameAnimation;
  late Animation<double> _mascotAnimation;

  // Timer
  Timer? _gameTimer;
  int _remainingSeconds = 30; // 30 seconds for final challenge
  double _timerProgress = 1.0;

  // Game state
  late DateTime _startTime;
  List<ShapeData> _allShapes = [];
  List<ShapeData> _currentShapes = [];
  List<ShapeData> _matchedShapes = [];
  int _score = 0;
  int _targetScore = 120; // High target for final level
  bool _isGameActive = true;
  bool _gameCompleted = false;
  List<AnimalParticle> _particles = [];

  // Animal associations for each shape
  Map<ShapeType, List<String>> _animalAssociations = {
    ShapeType.circle: ['🦁', '🐵', '🐼'], // Round faces
    ShapeType.square: ['🐸', '🐷', '🐨'], // Square-ish faces
    ShapeType.triangle: ['🦊', '🐺', '🐱'], // Pointy ears
    ShapeType.rectangle: ['🐴', '🦒', '🐮'], // Long faces
    ShapeType.diamond: ['🐰', '🦘', '🐍'], // Diamond ears
    ShapeType.heart: ['🐻', '🐯', '🦆'], // Heart-shaped
    ShapeType.star: ['🦔', '🦎', '🐙'], // Spiky/star-like
    ShapeType.pentagon: ['🐢', '🦕', '🐘'], // Pentagon shell/shape
    ShapeType.hexagon: ['🐝', '🐜', '🦗'], // Hexagon honeycomb insects
    ShapeType.oval: ['🐧', '🐣', '🥚'], // Egg-shaped
    ShapeType.semicircle: ['🌙', '🦀', '🐚'], // Shell shapes
    ShapeType.trapezoid: ['🦆', '🦅', '🦋'], // Wing shapes
  };

  // Shape positions
  List<Offset> _shapePositions = [];

  @override
  void initState() {
    super.initState();
    _startTime = LevelManager.startLevel();
    _initializeAnimations();
    _initializeGameData();
    _startBackgroundMusic();
    _startGameTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        // CORRECTED ORDER:
        // 1. Generate the list of shapes to be displayed.
        _generateCurrentShapes();
        // 2. Now that the shapes list is populated, generate a position for each one.
        _generateShapePositions();
      }
    });
  }

  void _initializeAnimations() {
    _backgroundController = AnimationController(
      duration: Duration(seconds: 20),
      vsync: this,
    );

    _gameController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _mascotController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_backgroundController);
    _gameAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gameController, curve: Curves.elasticOut),
    );
    _mascotAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_mascotController);

    _backgroundController.repeat();
    _gameController.forward();
    _mascotController.repeat();
  }

  void _initializeGameData() {
    // All 12 shapes for the final challenge
    _allShapes = [
      ShapeData(type: ShapeType.circle, color: Colors.orange.shade400, name: 'Circle'),
      ShapeData(type: ShapeType.square, color: Colors.green.shade400, name: 'Square'),
      ShapeData(type: ShapeType.triangle, color: Colors.red.shade400, name: 'Triangle'),
      ShapeData(type: ShapeType.rectangle, color: Colors.blue.shade400, name: 'Rectangle'),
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

  void _generateCurrentShapes() {
    // Use all shapes for the final challenge
    _currentShapes = List.from(_allShapes)..shuffle();
    _matchedShapes.clear();
    setState(() {});
  }

  void _generateShapePositions() {
    if (!mounted) return;

    _shapePositions.clear();
    final random = math.Random();
    final screenSize = MediaQuery.of(context).size;

    // FIXED: Calculate actual available area more accurately
    // Account for SafeArea, header UI elements, and proper margins
    final safeAreaTop = MediaQuery.of(context).padding.top;
    final headerHeight = 140.0; // Estimated height of header + score panel + instructions
    final marginHorizontal = 20.0; // Reduced for more space
    final marginBottom = 60.0; // Reduced bottom margin

    // Calculate the actual available game area
    final gameAreaTop = safeAreaTop + headerHeight;
    final availableWidth = screenSize.width - (marginHorizontal * 2);
    final availableHeight = screenSize.height - gameAreaTop - marginBottom;

    // Use a more flexible grid approach for mobile
    final isSmallScreen = screenSize.width < 400;
    final shapesPerRow = isSmallScreen ? 3 : 4; // 3 columns on small screens
    final shapesPerCol = (_currentShapes.length / shapesPerRow).ceil();

    final cellWidth = availableWidth / shapesPerRow;
    final cellHeight = availableHeight / shapesPerCol;

    // Minimum cell size check
    final minCellSize = math.max(cellWidth, cellHeight);
    if (minCellSize < 90) {
      // If cells are too small, increase margins and reduce spacing
      print('Warning: Small cell size detected: $minCellSize');
    }

    for (int i = 0; i < _currentShapes.length; i++) {
      final row = i ~/ shapesPerRow;
      final col = i % shapesPerRow;

      // Calculate base position in grid
      final baseX = marginHorizontal + (col * cellWidth) + (cellWidth / 2);
      final baseY = gameAreaTop + (row * cellHeight) + (cellHeight / 2);

      // Add smaller random variation to keep shapes from overlapping
      final maxVariation = math.min(cellWidth * 0.15, cellHeight * 0.15);
      final randomOffsetX = (random.nextDouble() - 0.5) * maxVariation;
      final randomOffsetY = (random.nextDouble() - 0.5) * maxVariation;

      final position = Offset(
        (baseX + randomOffsetX).clamp(marginHorizontal + 35, screenSize.width - marginHorizontal - 35),
        (baseY + randomOffsetY).clamp(gameAreaTop + 35, screenSize.height - marginBottom - 35),
      );

      _shapePositions.add(position);
    }

    // Debug: Print positioning info
    print('Screen size: ${screenSize.width} x ${screenSize.height}');
    print('Game area top: $gameAreaTop, Available height: $availableHeight');
    print('Cell size: ${cellWidth.toStringAsFixed(1)} x ${cellHeight.toStringAsFixed(1)}');
    print('Shapes per row: $shapesPerRow, Total shapes: ${_currentShapes.length}');

    // Call setState to ensure the UI updates with the new positions
    setState((){});
  }

  void _startBackgroundMusic() async {
    try {
      await _bgAudioPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgAudioPlayer.play(AssetSource('sounds/bg_music.wav'));
    } catch (e) {
      // Background music is non-critical
    }
  }

  void _startGameTimer() {
    _gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0 && _isGameActive && !_gameCompleted) {
        setState(() {
          _remainingSeconds--;
          _timerProgress = _remainingSeconds / 30.0;
        });

        // Warning sounds
        if (_remainingSeconds == 15 || _remainingSeconds == 10 || _remainingSeconds == 5) {
          _playSound('error');
        }
      } else {
        timer.cancel();
        _endGame(false);
      }
    });
  }

  void _playSound(String soundName) async {
    try {
      await _sfxAudioPlayer.play(AssetSource('sounds/$soundName.wav'));
    } catch (e) {
      // SFX are non-critical
    }
  }

  void _onShapeMatched(ShapeData shape, Offset position) {
    if (!_isGameActive || _gameCompleted) return;

    setState(() {
      if (!_matchedShapes.any((s) => s.type == shape.type)) {
        _matchedShapes.add(shape);

        // Score based on remaining time (bonus for speed)
        int baseScore = 10;
        int timeBonus = _remainingSeconds; // Bonus points for time remaining
        _score += baseScore + timeBonus;

        // Add animal particle effect
        List<String> animals = _animalAssociations[shape.type] ?? ['🐾'];
        String selectedAnimal = animals[math.Random().nextInt(animals.length)];

        _particles.add(AnimalParticle(
          position: position,
          animalEmoji: selectedAnimal,
          color: shape.color,
        ));

        LevelManager.onCorrectAction();

        // Check win condition
        if (_matchedShapes.length == _currentShapes.length) {
          if (_score >= _targetScore) {
            _endGame(true);
          } else {
            // Not enough points, but completed all shapes
            _endGame(_score >= _targetScore * 0.8); // 80% threshold
          }
        }
      }
    });
  }

  void _endGame(bool won) async {
    if (_gameCompleted) return; // Prevent multiple calls

    setState(() {
      _isGameActive = false;
      _gameCompleted = true;
    });

    _gameTimer?.cancel();

    if (won) {
      LevelManager.onLevelSuccess();
    } else {
      LevelManager.onWrongAction();
    }

    final result = LevelManager.buildTimedLevelResult(
      levelNumber: 16,
      startTime: _startTime,
      attempts: 1,
      score: _score,
      maxScore: _targetScore,
      targetCount: _allShapes.length,
      matchedCount: _matchedShapes.length,
      isPerfect: won && _matchedShapes.length == _allShapes.length,
      timeLimit: 30,
    );

    // The LevelManager will now handle saving progress, calculating stars,
    // unlocking rewards, and showing the completion dialog.
    await LevelManager.finishLevel(context, result, showDialog: true);
  }

  void _restartGame() {
    setState(() {
      _startTime = LevelManager.startLevel();
      _remainingSeconds = 30;
      _timerProgress = 1.0;
      _score = 0;
      _isGameActive = true;
      _gameCompleted = false;
      _matchedShapes.clear();
      _particles.clear();
    });

    _generateShapePositions();
    _generateCurrentShapes();
    _startGameTimer();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _bgAudioPlayer.dispose();
    _sfxAudioPlayer.dispose();
    _backgroundController.dispose();
    _gameController.dispose();
    _mascotController.dispose();
    super.dispose();
  }

  List<Widget> _buildAnimalShapes() {
    if (_currentShapes.isEmpty || _shapePositions.length != _currentShapes.length) {
      return [];
    }

    return List.generate(_currentShapes.length, (index) {
      final shape = _currentShapes[index];
      final position = _shapePositions[index];
      final isMatched = _matchedShapes.any((s) => s.type == shape.type);

      if (isMatched) {
        return Container(); // Don't show matched shapes
      }

      return Positioned(
        left: position.dx - 35,
        top: position.dy - 35,
        child: GestureDetector(
          onTap: () => _onShapeMatched(shape, position),
          child: AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              // Animal movement animation
              double bounce = math.sin(_backgroundAnimation.value * math.pi * 4 + index * 0.6) * 5;
              double scale = 1.0 + math.sin(_backgroundAnimation.value * math.pi * 3 + index) * 0.1;

              return Transform.translate(
                offset: Offset(0, bounce),
                child: Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: shape.color.withOpacity(0.6),
                          blurRadius: 20,
                          spreadRadius: 4,
                        ),
                        // Animal glow effect
                        BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        // Shape background
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: RadialGradient(
                              center: Alignment(-0.3, -0.3),
                              colors: [
                                Colors.white.withOpacity(0.3),
                                shape.color,
                                shape.color.withOpacity(0.8),
                              ],
                            ),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.8),
                              width: 3,
                            ),
                          ),
                        ),

                        // Shape painter
                        AnimatedScale(
                          scale: _isGameActive ? 1.0 : 0.8,
                          duration: Duration(milliseconds: 300),
                          child: CustomPaint(
                            size: Size(70, 70),
                            painter: AnimalShapePainter(
                              shapeType: shape.type,
                              color: shape.color,
                              animation: _backgroundAnimation.value,
                            ),
                          ),
                        ),

                        // Animal emoji overlay
                        Positioned(
                          top: -5,
                          right: -5,
                          child: Container(
                            width: 25,
                            height: 25,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                              border: Border.all(color: shape.color, width: 2),
                            ),
                            child: Center(
                              child: Text(
                                _animalAssociations[shape.type]?[0] ?? '🐾',
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                        ),
                      ],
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
          // Safari Background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                height: double.infinity,
                child: CustomPaint(
                  painter: AnimalSafariBackgroundPainter(
                    animation: _backgroundAnimation.value,
                  ),
                ),
              );
            },
          ),

          // Game UI
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.all(12), // Reduced padding
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back button
                      Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [
                              Colors.brown.withOpacity(0.4),
                              Colors.orange.withOpacity(0.3),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.orange.withOpacity(0.6), width: 2),
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 24, // Reduced size
                          ),
                        ),
                      ),

                      // Title and Mascot
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Animal Mascot
                            AnimatedBuilder(
                              animation: _mascotAnimation,
                              builder: (context, child) {
                                return Container(
                                  width: 60, // Reduced size
                                  height: 60,
                                  child: CustomPaint(
                                    painter: AnimalMascotPainter(
                                      animation: _mascotAnimation.value,
                                      score: _score,
                                      timeRemaining: _remainingSeconds,
                                    ),
                                  ),
                                );
                              },
                            ),
                            SizedBox(width: 8), // Reduced spacing

                            // Title
                            Flexible(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Reduced padding
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.brown.shade700.withOpacity(0.9),
                                      Colors.orange.shade600.withOpacity(0.9),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20), // Reduced radius
                                  border: Border.all(color: goldColor.withOpacity(0.8), width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.4),
                                      blurRadius: 8, // Reduced blur
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '🦁 ANIMAL SAFARI 🦁',
                                    style: TextStyle(
                                      fontSize: 16, // Reduced size
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 1,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black.withOpacity(0.5),
                                          blurRadius: 3,
                                          offset: Offset(1, 1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Timer
                      Container(
                        padding: EdgeInsets.all(8), // Reduced padding
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [
                              (_remainingSeconds > 20 ? Colors.green :
                              _remainingSeconds > 10 ? Colors.orange : Colors.red).withOpacity(0.3),
                              Colors.brown.withOpacity(0.2),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(15), // Reduced radius
                          border: Border.all(
                              color: (_remainingSeconds > 20 ? Colors.green :
                              _remainingSeconds > 10 ? Colors.orange : Colors.red).withOpacity(0.8),
                              width: 2
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (_remainingSeconds > 20 ? Colors.green :
                              _remainingSeconds > 10 ? Colors.orange : Colors.red).withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'SAFARI',
                              style: TextStyle(
                                color: _remainingSeconds > 20 ? Colors.green :
                                _remainingSeconds > 10 ? Colors.orange : Colors.red,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(height: 2),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: 50, // Reduced size
                                  height: 50,
                                  child: CircularProgressIndicator(
                                    value: _timerProgress,
                                    strokeWidth: 6, // Reduced width
                                    backgroundColor: Colors.white.withOpacity(0.2),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        _remainingSeconds > 20 ? Colors.green :
                                        _remainingSeconds > 10 ? Colors.orange : Colors.red
                                    ),
                                  ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '$_remainingSeconds',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16, // Reduced size
                                        fontWeight: FontWeight.bold,
                                        shadows: [
                                          Shadow(
                                            color: _remainingSeconds > 20 ? Colors.green :
                                            _remainingSeconds > 10 ? Colors.orange : Colors.red,
                                            blurRadius: 8,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      'SEC',
                                      style: TextStyle(
                                        color: _remainingSeconds > 20 ? Colors.green :
                                        _remainingSeconds > 10 ? Colors.orange : Colors.red,
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Score Panel
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4), // Reduced margins
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Reduced padding
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.green.withOpacity(0.4),
                        Colors.brown.withOpacity(0.3),
                        Colors.orange.withOpacity(0.2),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18), // Reduced radius
                    border: Border.all(color: goldColor.withOpacity(0.4), width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.3),
                        blurRadius: 6, // Reduced blur
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildScoreItem('SCORE', '$_score', goldColor),
                      _buildVerticalDivider(),
                      _buildScoreItem('TARGET', '$_targetScore', Colors.orange),
                      _buildVerticalDivider(),
                      _buildScoreItem('FOUND', '${_matchedShapes.length}/${_currentShapes.length}', Colors.green.shade300),
                    ],
                  ),
                ),

                // Instructions
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4), // Reduced margins
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6), // Reduced padding
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.orange.withOpacity(0.3),
                        Colors.brown.withOpacity(0.3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15), // Reduced radius
                    border: Border.all(color: goldColor.withOpacity(0.4), width: 1.5),
                  ),
                  child: Text(
                    '🎯 Match all animal shapes in the safari! Speed bonus applies! 🦁',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13, // Reduced size
                      fontWeight: FontWeight.w600,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Game Area
                Expanded(
                  child: AnimatedBuilder(
                    animation: _gameAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _gameAnimation.value,
                        child: Stack(
                          children: [
                            // Animal Shapes
                            ..._buildAnimalShapes(),

                            // Particles
                            ..._particles,
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Game Over Overlay
          if (!_isGameActive && _gameCompleted)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.6),
            ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, String value, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10, // Reduced size
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16, // Reduced size
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: color.withOpacity(0.5),
                blurRadius: 4, // Reduced blur
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 2,
      height: 28, // Reduced height
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [goldColor, Colors.orange, Colors.brown],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }
}