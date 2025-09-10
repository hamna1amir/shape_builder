import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import '../core/level_manager.dart'; // Import the Level Manager

// Epic background painter for Level 5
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

class LevelFivePage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelFivePage({
    Key? key,
    required this.musicMuted,
    required this.sfxMuted,
  }) : super(key: key);

  @override
  _LevelFivePageState createState() => _LevelFivePageState();
}

class _LevelFivePageState extends State<LevelFivePage>
    with TickerProviderStateMixin {
  List<ShapeData> targetShapes = [];
  List<ShapeData> matchedShapes = [];
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;

  // Level Manager Integration
  late DateTime levelStartTime;
  int attempts = 0;
  bool levelCompleted = false;
  bool _levelManagerInitialized = false;

  // Animation controllers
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

    // Initialize animation controllers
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

    // Initialize Level Manager and start level
    _initializeLevelManager();
  }

  Future<void> _initializeLevelManager() async {
    try {
      await LevelManager.initialize();
      _levelManagerInitialized = true;
      // Start the level with Level Manager
      levelStartTime = LevelManager.startLevel();
    } catch (e) {
      print('Error initializing Level Manager: $e');
      // Fallback to basic timer if Level Manager fails
      levelStartTime = DateTime.now();
    }
  }

  void _initializeLevel() {
    // Level 5: 10 shapes - comprehensive collection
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
    ];
  }

  String _getShapeImagePath(ShapeType shapeType) {
    switch (shapeType) {
      case ShapeType.circle: return 'assets/images/circle.png';
      case ShapeType.square: return 'assets/images/square.png';
      case ShapeType.triangle: return 'assets/images/triangle.png';
      case ShapeType.star: return 'assets/images/star.png';
      case ShapeType.rectangle: return 'assets/images/rectangle.png';
      case ShapeType.heart: return 'assets/images/heart.png';
      case ShapeType.diamond: return 'assets/images/diamond.png';
      case ShapeType.pentagon: return 'assets/images/pentagon.png';
      case ShapeType.hexagon: return 'assets/images/hexagon.png';
      case ShapeType.oval: return 'assets/images/oval.png';
      case ShapeType.semicircle: return 'assets/images/semi_circle.png';
      default: return 'assets/images/circle.png';
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundController.dispose();
    _pulseController.dispose();
    _headerController.dispose();
    super.dispose();
  }

  void _onShapeDragStarted() {
    if (_levelManagerInitialized) {
      LevelManager.onCorrectAction(); // Level Manager handles sound
    }
    // Don't increment attempts here - wait for actual drop result
  }

  void _onShapeMatched(ShapeData shape) {
    if (levelCompleted) return; // Prevent duplicate matches

    setState(() {
      matchedShapes.add(shape);
      mascotState = MascotState.correct;
      attempts++; // Count successful attempts
    });

    if (_levelManagerInitialized) {
      LevelManager.onCorrectAction(); // Play success sound
    }

    // Reset mascot state
    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });

    // Check for level completion
    if (matchedShapes.length == targetShapes.length) {
      _onLevelComplete();
    }
  }

  void _onWrongMatch(ShapeData shape) {
    if (levelCompleted) return;

    setState(() {
      mascotState = MascotState.wrong;
      attempts++; // Count wrong attempts too
    });

    if (_levelManagerInitialized) {
      LevelManager.onWrongAction(); // Play error sound
    }

    // Reset mascot state
    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onLevelComplete() async {
    if (levelCompleted) return; // Prevent multiple calls
    levelCompleted = true;

    setState(() => mascotState = MascotState.celebrate);

    if (_levelManagerInitialized) {
      LevelManager.onLevelSuccess(); // Play celebration sounds
    }

    _confettiController.play();

    // Calculate performance metrics
    bool isPerfect = attempts == targetShapes.length; // Perfect if exactly one attempt per shape
    Duration timeSpent = DateTime.now().difference(levelStartTime);

    if (_levelManagerInitialized) {
      // Build level result using Level Manager
      final levelResult = LevelManager.buildBasicLevelResult(
        levelNumber: 5,
        startTime: levelStartTime,
        attempts: attempts,
        matchedCount: matchedShapes.length,
        targetCount: targetShapes.length,
        isPerfect: isPerfect,
      );

      // Let Level Manager handle all completion logic (stars, unlocks, save progress)
      await LevelManager.finishLevel(context, levelResult, showDialog: false);
    }

    // Show our custom completion dialog
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) _showCompletionDialog();
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          backgroundColor: Colors.yellow.shade50,
          title: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.purple.shade400,
                  Colors.pink.shade400,
                  Colors.orange.shade400,
                  Colors.blue.shade400,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: Colors.black26, offset: Offset(0, 6), blurRadius: 12),
              ],
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '🎉 Level 5 Champion! 🎉',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
                ),
              ),
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.blue.shade200, width: 2),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Fantastic! You matched all 10 shapes perfectly! You\'re getting really good at this! 🌟',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.indigo.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Performance stats
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.green.shade200, width: 2),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Your Performance:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade800,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatColumn('⏱️', '${DateTime.now().difference(levelStartTime).inSeconds}s', 'Time'),
                          _buildStatColumn('🎯', '$attempts', 'Attempts'),
                          _buildStatColumn('⭐', attempts == targetShapes.length ? 'Perfect!' : 'Great!', 'Score'),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Star display using Level Manager
                if (_levelManagerInitialized)
                  FutureBuilder<StarRating>(
                    future: LevelManager.getStarRating(5),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.yellow.shade100, Colors.orange.shade100],
                            ),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.orange.shade300, width: 2),
                          ),
                          child: Column(
                            children: [
                              LevelManager.buildLevelStarDisplay(5, size: 40),
                              SizedBox(height: 8),
                              FutureBuilder<Map<String, dynamic>>(
                                future: LevelManager.getPerformanceStats(),
                                builder: (context, statsSnapshot) {
                                  if (statsSnapshot.hasData) {
                                    final stats = statsSnapshot.data!;
                                    return Text(
                                      'Total Stars: ${stats['totalStars']} ⭐',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.purple.shade700,
                                      ),
                                    );
                                  }
                                  return SizedBox.shrink();
                                },
                              ),
                            ],
                          ),
                        );
                      }
                      return SizedBox.shrink();
                    },
                  ),

                SizedBox(height: 25),
                // Celebration emojis
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('🎪', style: TextStyle(fontSize: 40)),
                    Text('🌟', style: TextStyle(fontSize: 40)),
                    Text('🎊', style: TextStyle(fontSize: 40)),
                    Text('🚀', style: TextStyle(fontSize: 40)),
                    Text('👑', style: TextStyle(fontSize: 40)),
                  ],
                ),
                SizedBox(height: 30),

                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildDialogButton('Play Again', Colors.blue, Icons.refresh, () {
                      Navigator.pop(context);
                      _restartLevel();
                    }),
                    _buildDialogButton('Next Level', Colors.green, Icons.arrow_forward, () {
                      Navigator.pop(context);
                      Navigator.pop(context, true);
                    }),
                    _buildDialogButton('Menu', Colors.purple, Icons.home, () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    }),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatColumn(String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: TextStyle(fontSize: 24)),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade700,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildDialogButton(String text, Color color, IconData icon, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.8)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.4), offset: Offset(0, 4), blurRadius: 8),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 26),
                SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    text,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _restartLevel() {
    setState(() {
      matchedShapes.clear();
      mascotState = MascotState.idle;
      levelCompleted = false;
      attempts = 0;
    });

    // Restart with Level Manager
    if (_levelManagerInitialized) {
      levelStartTime = LevelManager.startLevel();
    } else {
      levelStartTime = DateTime.now();
    }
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
            child: Column(
              children: [
                // Top controls - fixed size
                _buildTopControls(),

                // Level header - fixed size
                _buildLevelHeader(),

                // Flexible game area
                Expanded(
                  flex: 3,
                  child: _buildGameArea(),
                ),

                // Flexible shape tray
                Expanded(
                  flex: 2,
                  child: _buildShapeTray(),
                ),
              ],
            ),
          ),
          _buildMascot(),
          _buildConfetti(),
        ],
      ),
    );
  }

  Widget _buildTopControls() {
    return Container(
      padding: const EdgeInsets.all(8.0),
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
                      child: Text(
                        '⭐ Progress: ${matchedShapes.length}/${targetShapes.length}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
                        ),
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
    return Container(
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
                  Text('🎯', style: TextStyle(fontSize: 28)),
                  SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Level 5 - Super Challenge!',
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
                  Text('🎯', style: TextStyle(fontSize: 28)),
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
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
          double availableWidth = constraints.maxWidth - 16;
          double availableHeight = constraints.maxHeight - 16;

          // For 10 shapes, use responsive grid layout
          int columns = availableWidth > 600 ? 5 : (availableWidth > 400 ? 4 : 3);
          int rows = (targetShapes.length / columns).ceil();

          // Calculate shape size based on available space
          double maxShapeWidth = (availableWidth - (columns - 1) * 8) / columns;
          double maxShapeHeight = (availableHeight - (rows - 1) * 8) / rows;
          double shapeSize = math.min(maxShapeWidth, maxShapeHeight);

          // Ensure minimum and maximum sizes for usability
          shapeSize = math.max(shapeSize, 50.0); // Minimum size
          shapeSize = math.min(shapeSize, 80.0);  // Maximum size for Level 5

          return SingleChildScrollView(
            child: Center(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: targetShapes.map((shape) {
                  bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);
                  return SizedBox(
                    width: shapeSize,
                    height: shapeSize,
                    child: EpicImageShapeTarget(
                      targetShape: shape,
                      size: shapeSize,
                      isMatched: isMatched,
                      imagePath: _getShapeImagePath(shape.type),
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
          );
        },
      ),
    );
  }

  Widget _buildShapeTray() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      padding: EdgeInsets.all(8),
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

          double availableWidth = constraints.maxWidth - 16;
          double availableHeight = constraints.maxHeight - 40; // Reserve space for title

          return Column(
            children: [
              // Title
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '🎯 Shape Collection! 🎯',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade700,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 4),

              // Shapes area
              Expanded(
                child: remainingShapes.isEmpty
                    ? Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Champion Achievement Unlocked! 🎉',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
                    : LayoutBuilder(
                  builder: (context, constraints) {
                    // Calculate optimal shape size for tray
                    int shapesPerRow = math.max(1, (availableWidth / 70).floor());
                    double shapeSize = math.min(
                      (availableWidth - (shapesPerRow - 1) * 8) / shapesPerRow,
                      60.0, // Maximum size for tray
                    );
                    shapeSize = math.max(shapeSize, 40.0); // Minimum size

                    return SingleChildScrollView(
                      child: Center(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: remainingShapes.map((shape) {
                            return EpicImageDraggableShape(
                              shapeData: shape,
                              size: shapeSize,
                              imagePath: _getShapeImagePath(shape.type),
                              onDragStarted: _onShapeDragStarted,
                              onDragEnd: () {},
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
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
      bottom: 16,
      right: 16,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Colors.white,
              Colors.cyan.shade50,
            ],
          ),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Colors.cyan.shade300, width: 3),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 4), blurRadius: 8),
          ],
        ),
        child: AnimatedMascot(
          mascotType: _levelManagerInitialized ? _getMascotType() : MascotType.monkey,
          state: mascotState,
          size: 60,
        ),
      ),
    );
  }

  // Get current mascot from Level Manager
  MascotType _getMascotType() {
    try {
      final currentMascot = LevelManager.currentMascot;
      switch (currentMascot.id) {
        case 'buddy':
          return MascotType.monkey;
        case 'leo':
          return MascotType.monkey; // You can extend MascotType enum for more variety
        case 'bella':
          return MascotType.monkey;
        case 'stella':
          return MascotType.monkey;
        case 'cosmic':
          return MascotType.monkey;
        default:
          return MascotType.monkey;
      }
    } catch (e) {
      return MascotType.monkey;
    }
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
        ],
      ),
    );
  }
}

// Epic Image Shape Target with enhanced celebration animations
class EpicImageShapeTarget extends StatefulWidget {
  final ShapeData targetShape;
  final double size;
  final bool isMatched;
  final String imagePath;
  final Function(ShapeData) onAccept;
  final Function(ShapeData) onWillAccept;

  const EpicImageShapeTarget({
    Key? key,
    required this.targetShape,
    required this.size,
    required this.isMatched,
    required this.imagePath,
    required this.onAccept,
    required this.onWillAccept,
  }) : super(key: key);

  @override
  _EpicImageShapeTargetState createState() => _EpicImageShapeTargetState();
}

class _EpicImageShapeTargetState extends State<EpicImageShapeTarget>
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
  void didUpdateWidget(EpicImageShapeTarget oldWidget) {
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
                        width: widget.isMatched ? 4 : isHighlighted ? 3 : 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.isMatched
                              ? Colors.green.withOpacity(0.4)
                              : isHighlighted
                              ? Colors.orange.withOpacity(0.4)
                              : Colors.black.withOpacity(0.2),
                          offset: Offset(0, widget.isMatched ? 6 : 3),
                          blurRadius: widget.isMatched ? 12 : 6,
                        ),
                      ],
                    ),
                    child: widget.isMatched
                        ? Center(
                      child: Container(
                        width: widget.size * 0.7,
                        height: widget.size * 0.7,
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            widget.targetShape.color,
                            BlendMode.modulate,
                          ),
                          child: Image.asset(
                            widget.imagePath,
                            width: widget.size * 0.7,
                            height: widget.size * 0.7,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: widget.size * 0.7,
                                height: widget.size * 0.7,
                                child: CustomPaint(
                                  painter: ShapePainter(
                                    shapeType: widget.targetShape.type,
                                    color: widget.targetShape.color,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    )
                        : Center(
                      child: Container(
                        width: widget.size * 0.6,
                        height: widget.size * 0.6,
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            Colors.grey.shade600,
                            BlendMode.modulate,
                          ),
                          child: Image.asset(
                            widget.imagePath,
                            width: widget.size * 0.6,
                            height: widget.size * 0.6,
                            fit: BoxFit.contain,
                            color: Colors.grey.shade600.withOpacity(0.5),
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: widget.size * 0.6,
                                height: widget.size * 0.6,
                                child: CustomPaint(
                                  painter: ShapePainter(
                                    shapeType: widget.targetShape.type,
                                    color: Colors.grey.shade600,
                                    isOutline: true,
                                  ),
                                ),
                              );
                            },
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
                          top: -widget.size * 0.2,
                          left: -widget.size * 0.05,
                          right: -widget.size * 0.05,
                          child: Transform.scale(
                            scale: _celebrationAnimation.value,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.yellow.shade300,
                                    Colors.orange.shade300,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.white, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    offset: Offset(0, 3),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'AWESOME! ${widget.targetShape.name.toUpperCase()}!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 10,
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

// Epic Image Draggable Shape with enhanced visual effects
class EpicImageDraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final double size;
  final String imagePath;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnd;

  const EpicImageDraggableShape({
    Key? key,
    required this.shapeData,
    required this.size,
    required this.imagePath,
    required this.onDragStarted,
    required this.onDragEnd,
  }) : super(key: key);

  @override
  _EpicImageDraggableShapeState createState() => _EpicImageDraggableShapeState();
}

class _EpicImageDraggableShapeState extends State<EpicImageDraggableShape>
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
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      widget.shapeData.color,
                      BlendMode.modulate,
                    ),
                    child: Image.asset(
                      widget.imagePath,
                      width: widget.size,
                      height: widget.size,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: widget.size,
                          height: widget.size,
                          child: CustomPaint(
                            painter: ShapePainter(
                              shapeType: widget.shapeData.type,
                              color: widget.shapeData.color,
                            ),
                          ),
                        );
                      },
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
              padding: EdgeInsets.all(3),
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
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.shapeData.color.withOpacity(
                        _glowAnimation.value * 0.5),
                    offset: Offset(0, 3),
                    blurRadius: 8,
                    spreadRadius: 1,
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
                  width: widget.size * 0.75,
                  height: widget.size * 0.75,
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      widget.shapeData.color,
                      BlendMode.modulate,
                    ),
                    child: Image.asset(
                      widget.imagePath,
                      width: widget.size * 0.75,
                      height: widget.size * 0.75,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: widget.size * 0.75,
                          height: widget.size * 0.75,
                          child: CustomPaint(
                            painter: ShapePainter(
                              shapeType: widget.shapeData.type,
                              color: widget.shapeData.color,
                            ),
                          ),
                        );
                      },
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