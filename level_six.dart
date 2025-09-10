import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import 'core/level_manager.dart'; // Import the Level Manager

// Epic background painter for Level 6
class EpicBackgroundPainter extends CustomPainter {
  final double animation;

  EpicBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawFloatingBubbles(canvas, size);
    _drawMagicalSparkles(canvas, size);
    _drawAnimatedSwirls(canvas, size);
    _drawGlowingParticles(canvas, size);
    _drawRainbowRings(canvas, size);
  }

  void _drawFloatingBubbles(Canvas canvas, Size size) {
    final bubbles = [
      {'x': size.width * 0.1, 'y': size.height * 0.15, 'size': 70.0, 'color': Colors.pink.shade200.withOpacity(0.6)},
      {'x': size.width * 0.85, 'y': size.height * 0.1, 'size': 80.0, 'color': Colors.blue.shade200.withOpacity(0.5)},
      {'x': size.width * 0.9, 'y': size.height * 0.65, 'size': 55.0, 'color': Colors.purple.shade200.withOpacity(0.7)},
      {'x': size.width * 0.15, 'y': size.height * 0.75, 'size': 65.0, 'color': Colors.cyan.shade200.withOpacity(0.6)},
      {'x': size.width * 0.75, 'y': size.height * 0.35, 'size': 45.0, 'color': Colors.orange.shade200.withOpacity(0.5)},
      {'x': size.width * 0.35, 'y': size.height * 0.05, 'size': 85.0, 'color': Colors.green.shade200.withOpacity(0.4)},
      {'x': size.width * 0.05, 'y': size.height * 0.45, 'size': 50.0, 'color': Colors.yellow.shade200.withOpacity(0.6)},
      {'x': size.width * 0.65, 'y': size.height * 0.85, 'size': 60.0, 'color': Colors.indigo.shade200.withOpacity(0.5)},
      {'x': size.width * 0.25, 'y': size.height * 0.25, 'size': 48.0, 'color': Colors.red.shade200.withOpacity(0.6)},
      {'x': size.width * 0.95, 'y': size.height * 0.45, 'size': 52.0, 'color': Colors.lime.shade200.withOpacity(0.5)},
      {'x': size.width * 0.45, 'y': size.height * 0.95, 'size': 58.0, 'color': Colors.teal.shade200.withOpacity(0.6)},
      {'x': size.width * 0.55, 'y': size.height * 0.15, 'size': 42.0, 'color': Colors.amber.shade200.withOpacity(0.5)},
    ];

    for (int i = 0; i < bubbles.length; i++) {
      final bubble = bubbles[i];
      double animOffset = math.sin(animation * 0.7 + i * 1.1) * 30;
      double pulse = math.sin(animation * 2.5 + i * 1.5) * 0.2 + 0.9;

      double x = bubble['x']! as double;
      double y = (bubble['y']! as double) + animOffset;
      double size = (bubble['size']! as double) * pulse;
      Color color = bubble['color']! as Color;

      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(0.9),
            color,
            color.withOpacity(0.2),
          ],
          stops: [0.0, 0.6, 1.0],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: size));

      canvas.drawCircle(Offset(x, y), size, paint);

      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.8);
      canvas.drawCircle(Offset(x - size * 0.3, y - size * 0.3), size * 0.3, highlightPaint);
    }
  }

  void _drawMagicalSparkles(Canvas canvas, Size size) {
    final sparkles = [
      {'x': size.width * 0.2, 'y': size.height * 0.2, 'phase': 0.0},
      {'x': size.width * 0.8, 'y': size.height * 0.3, 'phase': 1.0},
      {'x': size.width * 0.3, 'y': size.height * 0.8, 'phase': 2.0},
      {'x': size.width * 0.7, 'y': size.height * 0.7, 'phase': 3.0},
      {'x': size.width * 0.5, 'y': size.height * 0.15, 'phase': 1.5},
      {'x': size.width * 0.15, 'y': size.height * 0.55, 'phase': 2.5},
      {'x': size.width * 0.85, 'y': size.height * 0.8, 'phase': 0.5},
      {'x': size.width * 0.4, 'y': size.height * 0.4, 'phase': 3.5},
      {'x': size.width * 0.6, 'y': size.height * 0.6, 'phase': 4.0},
      {'x': size.width * 0.1, 'y': size.height * 0.9, 'phase': 2.8},
    ];

    for (int i = 0; i < sparkles.length; i++) {
      final sparkle = sparkles[i];
      double phase = sparkle['phase']! as double;
      double intensity = (math.sin(animation * 4.0 + phase) + 1) / 2;
      double x = sparkle['x']! as double;
      double y = sparkle['y']! as double;

      _drawSparkle(canvas, Offset(x, y), 18 * (0.5 + intensity * 0.9),
          Colors.white.withOpacity(intensity * 0.95));
    }
  }

  void _drawAnimatedSwirls(Canvas canvas, Size size) {
    final swirlPaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 6; i++) {
      final center = Offset(
        size.width * (0.1 + i * 0.16),
        size.height * (0.4 + math.sin(animation * 1.5 + i) * 0.2),
      );

      final path = Path();
      double radius = 35;

      for (double angle = 0; angle < 4 * math.pi; angle += 0.12) {
        double currentRadius = radius * (1 - angle / (4 * math.pi)) * 0.9;
        double x = center.dx + currentRadius * math.cos(angle + animation * 1.3 + i);
        double y = center.dy + currentRadius * math.sin(angle + animation * 1.3 + i);

        if (angle == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, swirlPaint);
    }
  }

  void _drawGlowingParticles(Canvas canvas, Size size) {
    final particles = [
      {'x': size.width * 0.25, 'y': size.height * 0.35, 'size': 4.0, 'speed': 1.0},
      {'x': size.width * 0.75, 'y': size.height * 0.25, 'size': 5.0, 'speed': 1.8},
      {'x': size.width * 0.35, 'y': size.height * 0.85, 'size': 3.5, 'speed': 0.9},
      {'x': size.width * 0.85, 'y': size.height * 0.65, 'size': 4.5, 'speed': 1.4},
      {'x': size.width * 0.15, 'y': size.height * 0.75, 'size': 3.8, 'speed': 1.1},
      {'x': size.width * 0.95, 'y': size.height * 0.4, 'size': 4.2, 'speed': 1.6},
      {'x': size.width * 0.45, 'y': size.height * 0.15, 'size': 3.2, 'speed': 0.8},
      {'x': size.width * 0.55, 'y': size.height * 0.95, 'size': 4.8, 'speed': 1.2},
    ];

    for (int i = 0; i < particles.length; i++) {
      final particle = particles[i];
      double speed = particle['speed']! as double;
      double glow = (math.sin(animation * 2.5 * speed + i) + 1) / 2;

      double x = particle['x']! as double;
      double y = particle['y']! as double;
      double size = particle['size']! as double;

      final glowPaint = Paint()
        ..color = Colors.white.withOpacity(glow * 0.9)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 5);

      canvas.drawCircle(Offset(x, y), size * (0.8 + glow * 0.6), glowPaint);
    }
  }

  void _drawRainbowRings(Canvas canvas, Size size) {
    final ringColors = [
      Colors.red.withOpacity(0.3),
      Colors.orange.withOpacity(0.3),
      Colors.yellow.withOpacity(0.3),
      Colors.green.withOpacity(0.3),
      Colors.blue.withOpacity(0.3),
      Colors.purple.withOpacity(0.3),
    ];

    for (int i = 0; i < 3; i++) {
      double centerX = size.width * (0.2 + i * 0.3);
      double centerY = size.height * (0.3 + i * 0.2);
      double baseRadius = 40 + i * 15;

      for (int j = 0; j < ringColors.length; j++) {
        final paint = Paint()
          ..color = ringColors[j]
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3;

        double animatedRadius = baseRadius + j * 8 + math.sin(animation * 2 + i + j) * 5;
        canvas.drawCircle(Offset(centerX, centerY), animatedRadius, paint);
      }
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 8; i++) {
      double angle = i * math.pi / 4;
      double length = (i % 2 == 0) ? size : size * 0.7;

      Offset end = Offset(
        center.dx + length * math.cos(angle),
        center.dy + length * math.sin(angle),
      );

      canvas.drawLine(center, end, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LevelSixPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelSixPage({
    Key? key,
    required this.musicMuted,
    required this.sfxMuted,
  }) : super(key: key);

  @override
  _LevelSixPageState createState() => _LevelSixPageState();
}

class _LevelSixPageState extends State<LevelSixPage>
    with TickerProviderStateMixin {
  List<ShapeData> targetShapes = [];
  List<ShapeData> matchedShapes = [];
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.monkey;

  // Level Manager integration variables
  late DateTime _startTime;
  int _attempts = 0;
  bool _levelCompleted = false;

  late AnimationController _buttonAnimController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _headerController;
  late Animation<double> _headerAnimation;

  @override
  void initState() {
    super.initState();
    _initializeLevel();
    _confettiController = ConfettiController(duration: Duration(seconds: 5));

    // Initialize Level Manager and start tracking
    LevelManager.initialize();
    _startTime = LevelManager.startLevel();

    _buttonAnimController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonAnimController, curve: Curves.easeInOut),
    );

    _backgroundController = AnimationController(
      duration: Duration(seconds: 12),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.linear),
    );

    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _headerController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _headerAnimation = Tween<double>(begin: 0.95, end: 1.02).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeInOut),
    );

    if (!widget.sfxMuted) {
      _playSound('level_start.wav');
    }
  }

  void _initializeLevel() {
    // Level 6: All 12 shapes - the ultimate challenge
    targetShapes = [
      ShapeData(type: ShapeType.circle, color: Colors.pink.shade300, name: "Circle"),
      ShapeData(type: ShapeType.square, color: Colors.blue.shade300, name: "Square"),
      ShapeData(type: ShapeType.triangle, color: Colors.green.shade300, name: "Triangle"),
      ShapeData(type: ShapeType.star, color: Colors.yellow.shade300, name: "Star"),
      ShapeData(type: ShapeType.heart, color: Colors.red.shade300, name: "Heart"),
      ShapeData(type: ShapeType.diamond, color: Colors.purple.shade300, name: "Diamond"),
      ShapeData(type: ShapeType.rectangle, color: Colors.orange.shade300, name: "Rectangle"),
      ShapeData(type: ShapeType.pentagon, color: Colors.teal.shade300, name: "Pentagon"),
      ShapeData(type: ShapeType.hexagon, color: Colors.indigo.shade300, name: "Hexagon"),
      ShapeData(type: ShapeType.oval, color: Colors.cyan.shade300, name: "Oval"),
      ShapeData(type: ShapeType.trapezoid, color: Colors.brown.shade300, name: "Trapezoid"),
      ShapeData(type: ShapeType.semicircle, color: Colors.lime.shade300, name: "Semi-Circle"),
    ];
  }

  @override
  void dispose() {
    sfxPlayer.dispose();
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundController.dispose();
    _pulseController.dispose();
    _headerController.dispose();
    super.dispose();
  }

  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sounds/$soundFile'));
    }
  }

  void _onShapeDragStarted() {
    LevelManager.onCorrectAction(); // Level Manager tracks action
    if (!widget.sfxMuted) {
      _playSound('click.wav');
    }
  }

  void _onShapeMatched(ShapeData shape) {
    setState(() {
      matchedShapes.add(shape);
      mascotState = MascotState.correct;
    });

    LevelManager.onCorrectAction(); // Track successful match
    if (!widget.sfxMuted) {
      _playSound('success.wav');
    }

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });

    if (matchedShapes.length == targetShapes.length) {
      _onLevelComplete();
    }
  }

  void _onWrongMatch(ShapeData shape) {
    setState(() {
      mascotState = MascotState.wrong;
      _attempts++; // Track failed attempts
    });

    LevelManager.onWrongAction(); // Level Manager tracks wrong action
    if (!widget.sfxMuted) {
      _playSound('error.wav');
    }

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onLevelComplete() async {
    if (_levelCompleted) return; // Prevent multiple completions
    _levelCompleted = true;

    setState(() => mascotState = MascotState.celebrate);

    LevelManager.onLevelSuccess(); // Play success sounds
    _confettiController.play();

    // Create level result for Level Manager
    final levelResult = LevelManager.buildBasicLevelResult(
      levelNumber: 6,
      startTime: _startTime,
      attempts: _attempts,
      matchedCount: matchedShapes.length,
      targetCount: targetShapes.length,
      isPerfect: _attempts == 0, // Perfect if no wrong attempts
    );

    // Let Level Manager handle completion, rewards, and dialog
    await LevelManager.finishLevel(context, levelResult);
  }

  void _restartLevel() {
    setState(() {
      matchedShapes.clear();
      mascotState = MascotState.idle;
      _attempts = 0;
      _levelCompleted = false;
    });

    // Reset Level Manager tracking
    _startTime = LevelManager.startLevel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Epic animated background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFB6E1), // Pink
                      Color(0xFFB6E5FF), // Light Blue
                      Color(0xFFC6B6FF), // Purple
                      Color(0xFFB6FFD9), // Mint Green
                      Color(0xFFFFE0B6), // Peach
                      Color(0xFFE1B6FF), // Lavender
                    ],
                    stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
                  ),
                ),
                child: CustomPaint(
                  painter: EpicBackgroundPainter(animation: _backgroundAnimation.value),
                  size: Size.infinite,
                ),
              );
            },
          ),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate responsive dimensions for Level 6
                double screenHeight = constraints.maxHeight;
                double availableHeight = screenHeight - 16; // Total padding

                // Allocate space proportionally - slightly more for game area due to 12 shapes
                double headerHeight = math.min(120, availableHeight * 0.15);
                double gameAreaHeight = availableHeight * 0.60; // Increased for 12 shapes
                double shapeTrayHeight = availableHeight * 0.25; // Decreased accordingly

                return Column(
                  children: [
                    SizedBox(
                      height: headerHeight,
                      child: Column(
                        children: [
                          _buildTopControls(),
                          Expanded(child: _buildLevelHeader()),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: gameAreaHeight,
                      child: _buildGameArea(),
                    ),
                    SizedBox(
                      height: shapeTrayHeight,
                      child: _buildShapeTray(),
                    ),
                    SizedBox(height: 8),
                  ],
                );
              },
            ),
          ),
          _buildMascot(),
          _buildConfetti(),
        ],
      ),
    );
  }

  Widget _buildTopControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange.shade400, Colors.pink.shade400, Colors.purple.shade400, Colors.blue.shade400],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 4), blurRadius: 8),
                      ],
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Show current level stars
                          FutureBuilder<StarRating>(
                            future: LevelManager.getStarRating(6),
                            builder: (context, snapshot) {
                              final currentStars = snapshot.data ?? StarRating.zero;
                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(3, (index) {
                                  return Icon(
                                    index < currentStars.index ? Icons.star : Icons.star_border,
                                    color: index < currentStars.index ? Colors.yellow : Colors.white,
                                    size: 16,
                                  );
                                }),
                              );
                            },
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Progress: ${matchedShapes.length}/${targetShapes.length}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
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
          SizedBox(width: 8),
          _buildControlButton(icon: Icons.refresh, onPressed: _restartLevel, color: Colors.orange),
          SizedBox(width: 8),
          _buildControlButton(icon: Icons.home, onPressed: () => Navigator.pop(context), color: Colors.red),
        ],
      ),
    );
  }

  Widget _buildLevelHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      child: AnimatedBuilder(
        animation: _headerAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _headerAnimation.value,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade400, Colors.teal.shade400, Colors.blue.shade400, Colors.purple.shade400],
                ),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 6), blurRadius: 12),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🏆', style: TextStyle(fontSize: 28)),
                  SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Level 6 - Epic Challenge!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text('🏆', style: TextStyle(fontSize: 28)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildControlButton({required IconData icon, required VoidCallback onPressed, required Color color}) {
    return AnimatedBuilder(
      animation: _buttonScaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonScaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.8)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.4), offset: Offset(0, 4), blurRadius: 8),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  _buttonAnimController.forward().then((_) => _buttonAnimController.reverse());
                  onPressed();
                },
                borderRadius: BorderRadius.circular(18),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameArea() {
    return Container(
      margin: EdgeInsets.all(12),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), offset: Offset(0, 8), blurRadius: 16),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          double availableWidth = constraints.maxWidth - 20;
          double availableHeight = constraints.maxHeight - 20;

          // For 12 shapes, arrange in optimal grid
          int columns = 4; // 4 columns for 12 shapes
          int rows = 3; // 3 rows

          // Set target size to 100x100 as requested for toddlers
          double targetShapeSize = 100.0;
          double horizontalSpacing = 12.0;
          double verticalSpacing = 12.0;

          // Calculate if target size fits, otherwise scale down
          double maxShapeWidth = (availableWidth - (columns - 1) * horizontalSpacing) / columns;
          double maxShapeHeight = (availableHeight - (rows - 1) * verticalSpacing) / rows;

          double shapeSize = math.min(
              math.min(maxShapeWidth, maxShapeHeight),
              targetShapeSize
          );

          // Ensure minimum touch-friendly size for toddlers, but smaller for 12 shapes
          shapeSize = math.max(shapeSize, 70.0);

          return Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: availableWidth,
                  minHeight: availableHeight,
                ),
                child: Wrap(
                  spacing: horizontalSpacing,
                  runSpacing: verticalSpacing,
                  alignment: WrapAlignment.center,
                  children: targetShapes.map((shape) {
                    bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);
                    return SizedBox(
                      width: shapeSize,
                      height: shapeSize,
                      child: EpicShapeTarget(
                        targetShape: shape,
                        size: shapeSize,
                        isMatched: isMatched,
                        onAccept: (droppedShape) {
                          if (droppedShape.type == shape.type) _onShapeMatched(shape);
                        },
                        onWillAccept: (droppedShape) {
                          if (droppedShape.type != shape.type) _onWrongMatch(droppedShape);
                          return true;
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildShapeTray() {
    return Container(
      margin: EdgeInsets.fromLTRB(12, 4, 12, 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.teal.shade300.withOpacity(0.8),
            Colors.green.shade300.withOpacity(0.6),
            Colors.cyan.shade300.withOpacity(0.7),
            Colors.blue.shade300.withOpacity(0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.8), width: 4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.15), offset: Offset(0, 6), blurRadius: 12),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          List<ShapeData> remainingShapes = targetShapes.where((shape) {
            return !matchedShapes.any((matched) => matched.type == shape.type);
          }).toList();

          double availableWidth = constraints.maxWidth - 24;
          double availableHeight = constraints.maxHeight - 50; // Reserve space for title

          // Target size for toddler-friendly shapes in tray
          double targetSize = 65.0; // Smaller for tray with more shapes
          double maxShapeSize = remainingShapes.isEmpty
              ? targetSize
              : math.min((availableWidth / math.min(remainingShapes.length, 6)) - 8, targetSize);
          double shapeSize = math.max(maxShapeSize, 50.0); // Minimum touch-friendly size

          return Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '🏆 Epic Shape Collection! 🏆',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal.shade700,
                        ),
                      ),
                      SizedBox(width: 8),
                      // Show total stars earned so far
                      FutureBuilder<int>(
                        future: LevelManager.getTotalStars(),
                        builder: (context, snapshot) {
                          final totalStars = snapshot.data ?? 0;
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text(
                                '$totalStars',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber.shade700,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8),
              Expanded(
                child: remainingShapes.isEmpty
                    ? Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'LEGEND Achievement Unlocked! 🏆',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
                    : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                    child: Center(
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: remainingShapes.map((shape) {
                          return EpicDraggableShape(
                            shapeData: shape,
                            size: shapeSize,
                            onDragStarted: _onShapeDragStarted,
                            onDragEnd: () {},
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMascot() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Colors.white,
              Colors.cyan.shade50,
            ],
          ),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: Colors.cyan.shade300, width: 4),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 6), blurRadius: 12),
          ],
        ),
        child: AnimatedMascot(
          mascotType: currentMascot,
          state: mascotState,
          size: 80,
        ),
      ),
    );
  }

  Widget _buildConfetti() {
    return Align(
      alignment: Alignment.center,
      child: ConfettiWidget(
        confettiController: _confettiController,
        blastDirectionality: BlastDirectionality.explosive,
        maxBlastForce: 20,
        minBlastForce: 10,
        emissionFrequency: 0.05,
        numberOfParticles: 50,
        gravity: 0.3,
        shouldLoop: false,
        colors: [
          Colors.pink,
          Colors.blue,
          Colors.green,
          Colors.orange,
          Colors.purple,
          Colors.yellow,
          Colors.red,
          Colors.cyan,
          Colors.teal,
          Colors.lime,
          Colors.indigo,
          Colors.amber,
        ],
      ),
    );
  }
}

// Epic Shape Target with enhanced celebration animations
class EpicShapeTarget extends StatefulWidget {
  final ShapeData targetShape;
  final double size;
  final bool isMatched;
  final Function(ShapeData) onAccept;
  final Function(ShapeData) onWillAccept;

  const EpicShapeTarget({
    Key? key,
    required this.targetShape,
    required this.size,
    required this.isMatched,
    required this.onAccept,
    required this.onWillAccept,
  }) : super(key: key);

  @override
  _EpicShapeTargetState createState() => _EpicShapeTargetState();
}

class _EpicShapeTargetState extends State<EpicShapeTarget>
    with TickerProviderStateMixin {
  late AnimationController _celebrationController;
  late Animation<double> _celebrationAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _showCelebration = false;

  @override
  void initState() {
    super.initState();

    _celebrationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _celebrationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _celebrationController, curve: Curves.elasticOut),
    );

    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(EpicShapeTarget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isMatched && widget.isMatched) {
      setState(() => _showCelebration = true);
      _celebrationController.forward();
      Future.delayed(Duration(milliseconds: 2000), () {
        if (mounted) setState(() => _showCelebration = false);
      });
    }
  }

  @override
  void dispose() {
    _celebrationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isMatched ? 1.0 : _pulseAnimation.value,
          child: DragTarget<ShapeData>(
            onAcceptWithDetails: (details) => widget.onAccept(details.data),
            onWillAccept: (data) {
              widget.onWillAccept(data!);
              return data.type == widget.targetShape.type;
            },
            builder: (context, candidateData, rejectedData) {
              bool isHighlighted = candidateData.isNotEmpty;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      gradient: widget.isMatched
                          ? LinearGradient(
                        colors: [
                          Colors.green.shade300,
                          Colors.teal.shade300,
                          Colors.cyan.shade300,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                          : isHighlighted
                          ? LinearGradient(
                        colors: [
                          Colors.yellow.shade200,
                          Colors.orange.shade200,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      )
                          : LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.8),
                          Colors.grey.shade100.withOpacity(0.6),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(widget.size * 0.2),
                      border: Border.all(
                        color: widget.isMatched
                            ? Colors.green.shade400
                            : isHighlighted
                            ? Colors.orange.shade400
                            : Colors.grey.shade400,
                        width: widget.isMatched ? 6 : isHighlighted ? 5 : 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.isMatched
                              ? Colors.green.withOpacity(0.4)
                              : isHighlighted
                              ? Colors.orange.withOpacity(0.4)
                              : Colors.black.withOpacity(0.2),
                          offset: Offset(0, widget.isMatched ? 8 : 4),
                          blurRadius: widget.isMatched ? 16 : 8,
                        ),
                      ],
                    ),
                    child: widget.isMatched
                        ? Center(
                      child: Container(
                        width: widget.size * 0.7,
                        height: widget.size * 0.7,
                        child: CustomPaint(
                          painter: ShapePainter(
                            shapeType: widget.targetShape.type,
                            color: widget.targetShape.color,
                          ),
                        ),
                      ),
                    )
                        : Center(
                      child: Container(
                        width: widget.size * 0.6,
                        height: widget.size * 0.6,
                        child: CustomPaint(
                          painter: ShapePainter(
                            shapeType: widget.targetShape.type,
                            color: Colors.grey.shade600,
                            isOutline: true,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Celebration animation
                  if (_showCelebration)
                    AnimatedBuilder(
                      animation: _celebrationAnimation,
                      builder: (context, child) {
                        return Positioned(
                          top: -widget.size * 0.3,
                          left: -widget.size * 0.1,
                          right: -widget.size * 0.1,
                          child: Transform.scale(
                            scale: _celebrationAnimation.value,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.yellow.shade300,
                                    Colors.orange.shade300,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.white, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    offset: Offset(0, 4),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'WOW! IT\'S A ${widget.targetShape.name.toUpperCase()}!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        offset: Offset(1, 1),
                                        blurRadius: 2,
                                        color: Colors.black.withOpacity(0.5),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

// Epic Draggable Shape with enhanced visual effects
class EpicDraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final double size;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnd;

  const EpicDraggableShape({
    Key? key,
    required this.shapeData,
    required this.size,
    required this.onDragStarted,
    required this.onDragEnd,
  }) : super(key: key);

  @override
  _EpicDraggableShapeState createState() => _EpicDraggableShapeState();
}

class _EpicDraggableShapeState extends State<EpicDraggableShape>
    with TickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _hoverAnimation;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _hoverController = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _hoverAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );

    _glowController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )
      ..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.8).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_hoverAnimation, _glowAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _hoverAnimation.value,
          child: Draggable<ShapeData>(
            data: widget.shapeData,
            onDragStarted: () {
              _hoverController.forward();
              widget.onDragStarted();
            },
            onDragEnd: (_) {
              _hoverController.reverse();
              widget.onDragEnd();
            },
            feedback: Transform.scale(
              scale: 1.2,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  child: CustomPaint(
                    painter: ShapePainter(
                      shapeType: widget.shapeData.type,
                      color: widget.shapeData.color,
                    ),
                  ),
                ),
              ),
            ),
            childWhenDragging: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: Colors.grey.shade300.withOpacity(0.5),
                borderRadius: BorderRadius.circular(widget.size * 0.2),
                border: Border.all(
                  color: Colors.grey.shade400,
                  width: 2,
                  style: BorderStyle.solid,
                ),
              ),
            ),
            child: Container(
              width: widget.size,
              height: widget.size,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white,
                    widget.shapeData.color.withOpacity(0.1),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(widget.size * 0.2),
                border: Border.all(
                  color: widget.shapeData.color.withOpacity(0.6),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.shapeData.color.withOpacity(
                        _glowAnimation.value * 0.6),
                    offset: Offset(0, 4),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    offset: Offset(0, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: widget.size * 0.7,
                  height: widget.size * 0.7,
                  child: CustomPaint(
                    painter: ShapePainter(
                      shapeType: widget.shapeData.type,
                      color: widget.shapeData.color,
                    ),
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