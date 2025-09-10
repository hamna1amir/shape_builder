import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import '../core/level_manager.dart'; // ADD THIS IMPORT

// Object data structure for real-world objects
class ObjectData {
  final ShapeType shapeType;
  final String objectName;
  final String imagePath;
  final String displayName;

  ObjectData({
    required this.shapeType,
    required this.objectName,
    required this.imagePath,
    required this.displayName,
  });
}

// Enhanced Bubble Background Painter (same as Level Four)
class BubbleBackgroundPainter extends CustomPainter {
  final double animation;

  BubbleBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawFloatingBubbles(canvas, size);
    _drawMagicalSparkles(canvas, size);
    _drawAnimatedSwirls(canvas, size);
  }

  void _drawFloatingBubbles(Canvas canvas, Size size) {
    final bubbles = [
      {'x': size.width * 0.1, 'y': size.height * 0.2, 'size': 60.0, 'color': Colors.pink.shade200.withOpacity(0.6)},
      {'x': size.width * 0.8, 'y': size.height * 0.15, 'size': 80.0, 'color': Colors.blue.shade200.withOpacity(0.5)},
      {'x': size.width * 0.9, 'y': size.height * 0.7, 'size': 45.0, 'color': Colors.purple.shade200.withOpacity(0.7)},
      {'x': size.width * 0.2, 'y': size.height * 0.8, 'size': 55.0, 'color': Colors.cyan.shade200.withOpacity(0.6)},
      {'x': size.width * 0.7, 'y': size.height * 0.4, 'size': 35.0, 'color': Colors.orange.shade200.withOpacity(0.5)},
      {'x': size.width * 0.4, 'y': size.height * 0.1, 'size': 70.0, 'color': Colors.green.shade200.withOpacity(0.4)},
      {'x': size.width * 0.05, 'y': size.height * 0.5, 'size': 40.0, 'color': Colors.yellow.shade200.withOpacity(0.6)},
      {'x': size.width * 0.6, 'y': size.height * 0.9, 'size': 50.0, 'color': Colors.indigo.shade200.withOpacity(0.5)},
    ];

    for (int i = 0; i < bubbles.length; i++) {
      final bubble = bubbles[i];
      double animOffset = math.sin(animation * 0.5 + i * 0.8) * 20;
      double pulse = math.sin(animation * 2 + i) * 0.1 + 0.9;

      double x = bubble['x']! as double;
      double y = (bubble['y']! as double) + animOffset;
      double size = (bubble['size']! as double) * pulse;
      Color color = bubble['color']! as Color;

      // Draw bubble with gradient effect
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(0.8),
            color,
            color.withOpacity(0.3),
          ],
          stops: [0.0, 0.7, 1.0],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: size));

      canvas.drawCircle(Offset(x, y), size, paint);

      // Add white highlight
      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.6);
      canvas.drawCircle(Offset(x - size * 0.3, y - size * 0.3), size * 0.2, highlightPaint);
    }
  }

  void _drawMagicalSparkles(Canvas canvas, Size size) {
    final sparkles = [
      {'x': size.width * 0.15, 'y': size.height * 0.25, 'phase': 0.0},
      {'x': size.width * 0.85, 'y': size.height * 0.35, 'phase': 1.0},
      {'x': size.width * 0.25, 'y': size.height * 0.75, 'phase': 2.0},
      {'x': size.width * 0.75, 'y': size.height * 0.65, 'phase': 3.0},
      {'x': size.width * 0.5, 'y': size.height * 0.2, 'phase': 1.5},
    ];

    for (int i = 0; i < sparkles.length; i++) {
      final sparkle = sparkles[i];
      double phase = sparkle['phase']! as double;
      double intensity = (math.sin(animation * 3 + phase) + 1) / 2;
      double x = sparkle['x']! as double;
      double y = sparkle['y']! as double;

      _drawSparkle(canvas, Offset(x, y), 12 * (0.5 + intensity * 0.8),
          Colors.white.withOpacity(intensity * 0.9));
    }
  }

  void _drawAnimatedSwirls(Canvas canvas, Size size) {
    final swirlPaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Draw animated swirl patterns
    for (int i = 0; i < 3; i++) {
      final center = Offset(
        size.width * (0.2 + i * 0.3),
        size.height * (0.4 + math.sin(animation + i) * 0.1),
      );

      final path = Path();
      double radius = 25;

      for (double angle = 0; angle < 3 * math.pi; angle += 0.2) {
        double currentRadius = radius * (1 - angle / (3 * math.pi)) * 0.8;
        double x = center.dx + currentRadius * math.cos(angle + animation + i);
        double y = center.dy + currentRadius * math.sin(angle + animation + i);

        if (angle == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, swirlPaint);
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Draw 8-pointed sparkle
    for (int i = 0; i < 8; i++) {
      double angle = i * math.pi / 4;
      double length = (i % 2 == 0) ? size : size * 0.6;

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

class LevelSevenPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelSevenPage({
    Key? key,
    this.musicMuted = false,
    this.sfxMuted = false,
  }) : super(key: key);

  @override
  _LevelSevenPageState createState() => _LevelSevenPageState();
}

class _LevelSevenPageState extends State<LevelSevenPage>
    with TickerProviderStateMixin {

  // Game state
  List<ObjectData> gameObjects = [];
  ObjectData? currentObject;
  List<ShapeType> shapeOptions = [];
  int currentObjectIndex = 0;
  int score = 0;
  int attempts = 0; // ADD THIS
  bool hasAnswered = false;
  DateTime? levelStartTime; // ADD THIS

  // Audio and animations
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.monkey;

  // Animation controllers
  late AnimationController _buttonAnimController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _objectController;
  late Animation<double> _objectAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations(); // Initialize animations first
    _initializeGame(); // Then initialize game
    _playSound('level_start.wav');

    // ADD: Initialize LevelManager and start tracking
    LevelManager.initialize();
    levelStartTime = LevelManager.startLevel();
  }

  void _initializeGame() {
    // Initialize game objects with real-world objects
    gameObjects = [
      ObjectData(shapeType: ShapeType.circle,
          objectName: 'clock',
          imagePath: 'assets/images/circle_clock.png',
          displayName: 'Clock'),
      ObjectData(shapeType: ShapeType.square,
          objectName: 'giftbox',
          imagePath: 'assets/images/square_giftbox.png',
          displayName: 'Gift Box'),
      ObjectData(shapeType: ShapeType.triangle,
          objectName: 'tree',
          imagePath: 'assets/images/triangle_tree.png',
          displayName: 'Tree'),
      ObjectData(shapeType: ShapeType.star,
          objectName: 'badge',
          imagePath: 'assets/images/star_sheriffbadge.png',
          displayName: 'Sheriff Badge'),
      ObjectData(shapeType: ShapeType.rectangle,
          objectName: 'door',
          imagePath: 'assets/images/rectangle_door.png',
          displayName: 'Door'),
      ObjectData(shapeType: ShapeType.heart,
          objectName: 'card',
          imagePath: 'assets/images/heart_valentinecard.png',
          displayName: 'Valentine Card'),
    ];

    // Shuffle the objects for variety
    gameObjects.shuffle();
    _setupCurrentObject();
  }

  void _setupAnimations() {
    _confettiController = ConfettiController(duration: Duration(seconds: 3));

    _buttonAnimController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonAnimController, curve: Curves.easeInOut),
    );

    _backgroundController = AnimationController(
      duration: Duration(seconds: 8),
      vsync: this,
    )..repeat();
    _backgroundAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.linear),
    );

    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _objectController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _objectAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _objectController, curve: Curves.elasticOut),
    );
  }

  void _setupCurrentObject() {
    if (currentObjectIndex < gameObjects.length) {
      currentObject = gameObjects[currentObjectIndex];
      hasAnswered = false;

      // Generate 3 shape options: correct one + 2 random ones
      shapeOptions = [currentObject!.shapeType];

      List<ShapeType> allShapes = ShapeType.values.toList();
      allShapes.remove(currentObject!.shapeType);
      allShapes.shuffle();

      shapeOptions.addAll(allShapes.take(2));
      shapeOptions.shuffle(); // Randomize the order

      _objectController.reset();
      _objectController.forward();
    }
  }

  @override
  void dispose() {
    sfxPlayer.dispose();
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundController.dispose();
    _pulseController.dispose();
    _objectController.dispose();
    super.dispose();
  }

  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sounds/$soundFile'));
    }
  }

  void _onShapeSelected(ShapeType selectedShape) {
    if (hasAnswered) return;

    setState(() {
      hasAnswered = true;
      attempts++; // INCREMENT ATTEMPTS
    });

    if (selectedShape == currentObject!.shapeType) {
      _onCorrectAnswer();
    } else {
      _onWrongAnswer();
    }
  }

  void _onCorrectAnswer() {
    setState(() {
      score++;
      mascotState = MascotState.correct;
    });

    // REPLACE _playSound with LevelManager method
    LevelManager.onCorrectAction();

    // Show success message
    _showObjectIdentificationDialog(
      isCorrect: true,
      message: "Yahoo! It's a ${currentObject!.displayName}!\nIt has a ${currentObject!.shapeType.name} shape! 🎉",
    );

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onWrongAnswer() {
    setState(() {
      mascotState = MascotState.wrong;
    });

    // REPLACE _playSound with LevelManager method
    LevelManager.onWrongAction();

    // Show try again message
    _showObjectIdentificationDialog(
      isCorrect: false,
      message: "Try again! 🤔\nLook closely at the shape of the ${currentObject!.displayName}!",
    );

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
          hasAnswered = false; // Allow another attempt
        });
      }
    });
  }

  void _showObjectIdentificationDialog({required bool isCorrect, required String message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          backgroundColor: isCorrect ? Colors.green.shade50 : Colors.orange.shade50,
          title: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isCorrect
                    ? [Colors.green.shade400, Colors.teal.shade400]
                    : [Colors.orange.shade400, Colors.red.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 8),
              ],
            ),
            child: Text(
              isCorrect ? '🎉 Correct! 🎉' : '🤔 Try Again! 🤔',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
              ),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: isCorrect ? Colors.green.shade700 : Colors.orange.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: isCorrect ? [
                  Text('🎪', style: TextStyle(fontSize: 35)),
                  Text('🌟', style: TextStyle(fontSize: 35)),
                  Text('🎊', style: TextStyle(fontSize: 35)),
                  Text('🎯', style: TextStyle(fontSize: 35)),
                ] : [
                  Text('🤗', style: TextStyle(fontSize: 35)),
                  Text('💪', style: TextStyle(fontSize: 35)),
                  Text('🎯', style: TextStyle(fontSize: 35)),
                  Text('✨', style: TextStyle(fontSize: 35)),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  if (isCorrect) {
                    _nextObject();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCorrect ? Colors.green.shade400 : Colors.orange.shade400,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: Text(
                  isCorrect ? 'Next Object! 🚀' : 'Got it! 💪',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _nextObject() {
    currentObjectIndex++;

    if (currentObjectIndex >= gameObjects.length) {
      _onLevelComplete();
    } else {
      setState(() {
        _setupCurrentObject();
      });
    }
  }

  void _onLevelComplete() {
    setState(() => mascotState = MascotState.celebrate);

    // REPLACE _playSound with LevelManager method
    LevelManager.onLevelSuccess();
    _confettiController.play();

    // ADD: Process level completion with LevelManager
    _processLevelCompletion();
  }

  // ADD: New method to handle level completion with LevelManager
  void _processLevelCompletion() async {
    if (levelStartTime == null) return;

    // Calculate performance metrics
    bool isPerfect = score == gameObjects.length && attempts == gameObjects.length;

    // Create level result using LevelManager's recognition level builder
    final result = LevelManager.buildRecognitionLevelResult(
      levelNumber: 7,
      startTime: levelStartTime!,
      attempts: attempts,
      score: score,
      maxScore: gameObjects.length,
      targetCount: gameObjects.length,
      matchedCount: score,
      isPerfect: isPerfect,
    );

    // Process the result with LevelManager - this handles stars, rewards, etc.
    await LevelManager.finishLevel(context, result, showDialog: false);

    // Show our custom completion dialog
    Future.delayed(Duration(seconds: 2), () => _showCompletionDialog());
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          backgroundColor: Colors.yellow.shade50,
          title: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.purple.shade400,
                  Colors.pink.shade400,
                  Colors.orange.shade400
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 8),
              ],
            ),
            child: Text(
              '🎉 Level 7 Complete! 🎉',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
              ),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  'Amazing! You identified all objects and their shapes!\nScore: $score/${gameObjects.length} 🌟',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.indigo.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // ADD: Display current star rating from LevelManager
              SizedBox(height: 16),
              FutureBuilder<StarRating>(
                future: LevelManager.getStarRating(7),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.amber.shade200, Colors.orange.shade200],
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Text('Your Rating:', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          LevelManager.buildLevelStarDisplay(7, size: 35),
                        ],
                      ),
                    );
                  }
                  return Container();
                },
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('🏆', style: TextStyle(fontSize: 35)),
                  Text('🎯', style: TextStyle(fontSize: 35)),
                  Text('🌟', style: TextStyle(fontSize: 35)),
                  Text('🎊', style: TextStyle(fontSize: 35)),
                ],
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildDialogButton('Play Again', Colors.blue, Icons.refresh, () {
                    Navigator.pop(context);
                    _restartLevel();
                  }),
                  _buildDialogButton('Continue', Colors.green, Icons.arrow_forward, () {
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
        );
      },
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
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.4), offset: Offset(0, 4), blurRadius: 8),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 24),
                SizedBox(height: 4),
                Text(text, style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _restartLevel() {
    setState(() {
      currentObjectIndex = 0;
      score = 0;
      attempts = 0; // RESET ATTEMPTS
      hasAnswered = false;
      mascotState = MascotState.idle;
      gameObjects.shuffle();
      _setupCurrentObject();
      levelStartTime = LevelManager.startLevel(); // RESTART TIMER
    });
    _playSound('level_start.wav');
  }

  Color _getShapeColor(ShapeType shapeType) {
    switch (shapeType) {
      case ShapeType.circle:
        return Colors.red.shade300;
      case ShapeType.square:
        return Colors.blue.shade300;
      case ShapeType.triangle:
        return Colors.green.shade300;
      case ShapeType.star:
        return Colors.yellow.shade400;
      case ShapeType.rectangle:
        return Colors.purple.shade300;
      case ShapeType.heart:
        return Colors.pink.shade300;
      case ShapeType.diamond:
        return Colors.cyan.shade300;
      case ShapeType.pentagon:
        return Colors.orange.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Enhanced animated background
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
                    ],
                    stops: [0.0, 0.3, 0.7, 1.0],
                  ),
                ),
                child: CustomPaint(
                  painter: BubbleBackgroundPainter(animation: _backgroundAnimation.value),
                  size: Size.infinite,
                ),
              );
            },
          ),

          SafeArea(
            child: Column(
              children: [
                _buildTopControls(),
                _buildLevelHeader(),
                Expanded(flex: 3, child: _buildObjectDisplay()),
                Expanded(flex: 2, child: _buildShapeOptions()),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            flex: 2,
            child: AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange.shade400, Colors.pink.shade400],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 4), blurRadius: 8),
                      ],
                    ),
                    child: Text(
                      '⭐ Score: $score/${gameObjects.length} | Object: ${currentObjectIndex + 1}/${gameObjects.length}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(width: 8),
          Row(
            children: [
              _buildControlButton(icon: Icons.refresh, onPressed: _restartLevel, color: Colors.orange),
              SizedBox(width: 8),
              _buildControlButton(icon: Icons.home, onPressed: () => Navigator.pop(context), color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade400, Colors.teal.shade400],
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
            Text('🔍', style: TextStyle(fontSize: 28)),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'Level 7 - Object Shape Detective!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
                ),
              ),
            ),
            SizedBox(width: 8),
            Text('🔍', style: TextStyle(fontSize: 28)),
          ],
        ),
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

  Widget _buildObjectDisplay() {
    if (currentObject == null) return Container();

    return Container(
      margin: EdgeInsets.all(12),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), offset: Offset(0, 8), blurRadius: 16),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'What shape is this object?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade700,
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: AnimatedBuilder(
              animation: _objectAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _objectAnimation.value,
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.white, Colors.blue.shade50],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          offset: Offset(0, 8),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Image.asset(
                            currentObject!.imagePath,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 80,
                                  color: Colors.grey.shade500,
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 12),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.purple.shade300, Colors.pink.shade300],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            currentObject!.displayName,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShapeOptions() {
    return Container(
      margin: EdgeInsets.fromLTRB(12, 4, 12, 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.teal.shade300.withOpacity(0.8),
            Colors.green.shade300.withOpacity(0.6),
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
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '🎯 Choose the correct shape! 🎯',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.teal.shade700,
              ),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: shapeOptions.map((shapeType) {
                return _buildShapeOptionButton(shapeType);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShapeOptionButton(ShapeType shapeType) {
    Color shapeColor = _getShapeColor(shapeType);
    bool isDisabled = hasAnswered;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: GestureDetector(
          onTap: isDisabled ? null : () => _onShapeSelected(shapeType),
          child: AnimatedContainer(
            duration: Duration(milliseconds: 300),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDisabled
                    ? [Colors.grey.shade300, Colors.grey.shade400]
                    : [shapeColor, shapeColor.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
                if (!isDisabled)
                  BoxShadow(
                    color: shapeColor.withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: Image.asset(
                    _getShapeImagePath(shapeType),
                    fit: BoxFit.contain,
                    color: isDisabled ? Colors.grey.shade600 : Colors.white,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.help_outline,
                        color: isDisabled ? Colors.grey.shade600 : Colors.white,
                        size: 40,
                      );
                    },
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      shapeType.name.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDisabled ? Colors.grey.shade600 : Colors.indigo.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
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

  String _getShapeImagePath(ShapeType shapeType) {
    switch (shapeType) {
      case ShapeType.circle:
        return 'assets/images/circle.png';
      case ShapeType.square:
        return 'assets/images/square.png';
      case ShapeType.triangle:
        return 'assets/images/triangle.png';
      case ShapeType.star:
        return 'assets/images/star.png';
      case ShapeType.rectangle:
        return 'assets/images/rectangle.png';
      case ShapeType.heart:
        return 'assets/images/heart.png';
      case ShapeType.diamond:
        return 'assets/images/diamond.png';
      case ShapeType.pentagon:
        return 'assets/images/pentagon.png';
      default:
        return 'assets/images/circle.png';
    }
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
            colors: [Colors.white, Colors.cyan.shade50],
          ),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: Colors.cyan.shade300, width: 4),
          boxShadow: [
            BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 12),
            BoxShadow(color: Colors.cyan.withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
          ],
        ),
        child: AnimatedMascot(mascotType: currentMascot, state: mascotState, size: 80),
      ),
    );
  }

  Widget _buildConfetti() {
    return Align(
      alignment: Alignment.topCenter,
      child: ConfettiWidget(
        confettiController: _confettiController,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: false,
        colors: [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.purple, Colors.orange],
      ),
    );
  }
}