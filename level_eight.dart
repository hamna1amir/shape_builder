import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import 'core/level_manager.dart'; // Import the universal level manager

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

// Galaxy Background Painter
class GalaxyBackgroundPainter extends CustomPainter {
  final double animation;

  GalaxyBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawStarField(canvas, size);
    _drawFloatingPlanets(canvas, size);
    _drawSpaceNebula(canvas, size);
    _drawShootingStars(canvas, size);
  }

  void _drawStarField(Canvas canvas, Size size) {
    final starPaint = Paint()..color = Colors.white;
    final random = math.Random(42);

    for (int i = 0; i < 200; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final twinkle = (math.sin(animation * 3 + i * 0.5) + 1) / 2;
      final opacity = 0.3 + twinkle * 0.7;
      final starSize = random.nextDouble() * 2 + 0.5;

      starPaint.color = Colors.white.withOpacity(opacity);
      canvas.drawCircle(Offset(x, y), starSize, starPaint);

      if (i % 20 == 0) {
        _drawSparkle(
          canvas,
          Offset(x, y),
          starSize * 2,
          Colors.white.withOpacity(opacity * 0.8),
        );
      }
    }
  }

  void _drawFloatingPlanets(Canvas canvas, Size size) {
    final planets = [
      {'x': size.width * 0.1, 'y': size.height * 0.15, 'size': 40.0, 'colors': [Color(0xFF4A90E2), Color(0xFF357ABD)]},
      {'x': size.width * 0.85, 'y': size.height * 0.25, 'size': 60.0, 'colors': [Color(0xFFE74C3C), Color(0xFFD62C1A)]},
      {'x': size.width * 0.15, 'y': size.height * 0.75, 'size': 35.0, 'colors': [Color(0xFF9B59B6), Color(0xFF8E44AD)]},
      {'x': size.width * 0.75, 'y': size.height * 0.8, 'size': 45.0, 'colors': [Color(0xFF27AE60), Color(0xFF229954)]},
      {'x': size.width * 0.9, 'y': size.height * 0.6, 'size': 25.0, 'colors': [Color(0xFFF39C12), Color(0xFFE67E22)]},
    ];

    for (int i = 0; i < planets.length; i++) {
      final planet = planets[i];
      double animOffset = math.sin(animation * 0.3 + i * 0.8) * 15;
      double rotation = animation * 0.2 + i;

      double x = planet['x']! as double;
      double y = (planet['y']! as double) + animOffset;
      double planetSize = planet['size']! as double;
      List<Color> colors = planet['colors']! as List<Color>;

      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            colors[0],
            colors[1],
            colors[1].withOpacity(0.3),
          ],
          stops: [0.0, 0.7, 1.0],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: planetSize));

      canvas.drawCircle(Offset(x, y), planetSize, paint);

      if (i % 2 == 0) {
        final ringPaint = Paint()
          ..color = Colors.white.withOpacity(0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;

        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(rotation);
        canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: planetSize * 2.5, height: planetSize * 0.3),
          ringPaint,
        );
        canvas.restore();
      }

      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.4);
      canvas.drawCircle(
          Offset(x - planetSize * 0.3, y - planetSize * 0.3),
          planetSize * 0.2,
          highlightPaint
      );
    }
  }

  void _drawSpaceNebula(Canvas canvas, Size size) {
    final nebulaPaint = Paint()
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 20);

    for (int i = 0; i < 3; i++) {
      final center = Offset(
        size.width * (0.3 + i * 0.2),
        size.height * (0.4 + math.sin(animation * 0.5 + i) * 0.2),
      );

      final colors = [
        [Color(0xFF8E44AD).withOpacity(0.2), Color(0xFF9B59B6).withOpacity(0.1)],
        [Color(0xFF3498DB).withOpacity(0.2), Color(0xFF2980B9).withOpacity(0.1)],
        [Color(0xFFE74C3C).withOpacity(0.2), Color(0xFFD62C1A).withOpacity(0.1)],
      ];

      nebulaPaint.shader = RadialGradient(
        colors: colors[i],
        stops: [0.0, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: 100));

      canvas.drawCircle(center, 100, nebulaPaint);
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    final shootingStarPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 3; i++) {
      double progress = (animation * 0.5 + i * 0.3) % 1.0;
      if (progress > 0.8) continue;

      double startX = size.width * (0.8 + i * 0.1);
      double startY = size.height * (0.1 + i * 0.2);
      double endX = startX - 60 * progress;
      double endY = startY + 40 * progress;

      final gradient = LinearGradient(
        colors: [Colors.white, Colors.white.withOpacity(0.0)],
        stops: [0.0, 1.0],
      );

      shootingStarPaint.shader = gradient.createShader(
        Rect.fromPoints(Offset(startX, startY), Offset(endX, endY)),
      );

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), shootingStarPaint);

      canvas.drawCircle(
          Offset(startX, startY),
          3,
          Paint()..color = Colors.white.withOpacity(0.9)
      );
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 6; i++) {
      double angle = i * math.pi / 3;
      double length = size;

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

class LevelEightPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelEightPage({
    Key? key,
    this.musicMuted = false,
    this.sfxMuted = false,
  }) : super(key: key);

  @override
  _LevelEightPageState createState() => _LevelEightPageState();
}

class _LevelEightPageState extends State<LevelEightPage>
    with TickerProviderStateMixin {

  // Game state
  List<ObjectData> gameObjects = [];
  ObjectData? currentObject;
  List<ShapeType> shapeOptions = [];
  int currentObjectIndex = 0;
  int score = 0;
  int attempts = 0;
  bool hasAnswered = false;
  late DateTime levelStartTime;

  // Audio and animations
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.lion;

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
    _setupAnimations();
    _initializeGame();
    _initializeLevelManager();
  }

  // INTEGRATED: Initialize LevelManager properly
  void _initializeLevelManager() async {
    await LevelManager.initialize();
    levelStartTime = LevelManager.startLevel();
  }

  void _initializeGame() {
    gameObjects = [
      ObjectData(
          shapeType: ShapeType.circle,
          objectName: 'clock',
          imagePath: 'assets/images/circle_clock.png',
          displayName: 'Clock'
      ),
      ObjectData(
          shapeType: ShapeType.square,
          objectName: 'giftbox',
          imagePath: 'assets/images/square_giftbox.png',
          displayName: 'Gift Box'
      ),
      ObjectData(
          shapeType: ShapeType.triangle,
          objectName: 'tree',
          imagePath: 'assets/images/triangle_tree.png',
          displayName: 'Tree'
      ),
      ObjectData(
          shapeType: ShapeType.star,
          objectName: 'badge',
          imagePath: 'assets/images/star_sheriffbadge.png',
          displayName: 'Sheriff Badge'
      ),
      ObjectData(
          shapeType: ShapeType.rectangle,
          objectName: 'door',
          imagePath: 'assets/images/rectangle_door.png',
          displayName: 'Door'
      ),
      ObjectData(
          shapeType: ShapeType.heart,
          objectName: 'card',
          imagePath: 'assets/images/heart_valentinecard.png',
          displayName: 'Valentine Card'
      ),
      ObjectData(
          shapeType: ShapeType.diamond,
          objectName: 'gem',
          imagePath: 'assets/images/diamond.png',
          displayName: 'Gem'
      ),
      ObjectData(
          shapeType: ShapeType.pentagon,
          objectName: 'house',
          imagePath: 'assets/images/pentagon_scene.png',
          displayName: 'House'
      ),
    ];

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

      shapeOptions = [currentObject!.shapeType];

      List<ShapeType> allShapes = ShapeType.values.toList();
      allShapes.remove(currentObject!.shapeType);
      allShapes.shuffle();

      shapeOptions.addAll(allShapes.take(2));
      shapeOptions.shuffle();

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

  // INTEGRATED: Use LevelManager for sound effects
  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sounds/$soundFile'));
    }
  }

  void _onShapeSelected(ShapeType selectedShape) {
    if (hasAnswered) return;

    setState(() {
      hasAnswered = true;
      attempts++;
    });

    if (selectedShape == currentObject!.shapeType) {
      _onCorrectAnswer();
    } else {
      _onWrongAnswer();
    }
  }

  // INTEGRATED: Use LevelManager sound methods
  void _onCorrectAnswer() {
    setState(() {
      score++;
      mascotState = MascotState.correct;
    });

    // Use LevelManager sound methods
    LevelManager.onCorrectAction();

    _showObjectIdentificationDialog(
      isCorrect: true,
      message: "Stellar! It's a ${currentObject!.displayName}!\nIt has a ${currentObject!.shapeType.name} shape in this galaxy! 🌟",
    );

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  // INTEGRATED: Use LevelManager sound methods
  void _onWrongAnswer() {
    setState(() {
      mascotState = MascotState.wrong;
    });

    // Use LevelManager sound methods
    LevelManager.onWrongAction();

    _showObjectIdentificationDialog(
      isCorrect: false,
      message: "Not quite, space explorer! 🚀\nLook closely at the cosmic shape of the ${currentObject!.displayName}!",
    );

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
          hasAnswered = false;
        });
      }
    });
  }

  void _showObjectIdentificationDialog({required bool isCorrect, required String message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;
            final isTablet = screenWidth > 600;
            final dialogWidth = isTablet ? screenWidth * 0.6 : screenWidth * 0.9;

            return Center(
              child: Container(
                width: dialogWidth,
                constraints: BoxConstraints(
                  maxHeight: screenHeight * 0.7,
                  maxWidth: isTablet ? 500 : double.infinity,
                ),
                child: AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  backgroundColor: isCorrect ? Color(0xFF0F1419) : Color(0xFF1A0F19),
                  titlePadding: EdgeInsets.zero,
                  contentPadding: EdgeInsets.all(20),
                  title: Container(
                    padding: EdgeInsets.all(isTablet ? 25 : 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isCorrect
                            ? [Color(0xFF4A90E2), Color(0xFF357ABD), Color(0xFF8E44AD)]
                            : [Color(0xFFE74C3C), Color(0xFFD62C1A), Color(0xFF9B59B6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                      boxShadow: [
                        BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 8),
                      ],
                    ),
                    child: Text(
                      isCorrect ? '🌟 Stellar! 🌟' : '🚀 Try Again! 🚀',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isTablet ? 28 : 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)
                        ],
                      ),
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.all(isTablet ? 20 : 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                          ),
                          child: Text(
                            message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isTablet ? 18 : 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 15,
                          children: isCorrect ? [
                            Text('🌟', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                            Text('🚀', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                            Text('🪐', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                            Text('✨', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                          ] : [
                            Text('👽', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                            Text('🛸', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                            Text('🌌', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                            Text('⭐', style: TextStyle(fontSize: isTablet ? 40 : 35)),
                          ],
                        ),
                        SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              if (isCorrect) {
                                _nextObject();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isCorrect ? Color(0xFF4A90E2) : Color(0xFFE74C3C),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              padding: EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: isTablet ? 20 : 15,
                              ),
                            ),
                            child: Text(
                              isCorrect ? 'Next Cosmic Object! 🚀' : 'Roger that! 👽',
                              style: TextStyle(
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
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
          },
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

  // INTEGRATED: Use LevelManager for level completion
  void _onLevelComplete() {
    setState(() => mascotState = MascotState.celebrate);

    // Use LevelManager for success sound
    LevelManager.onLevelSuccess();
    _confettiController.play();

    // Use LevelManager to handle completion
    _finishLevelWithManager();
  }

  // INTEGRATED: Complete LevelManager integration for level completion
  Future<void> _finishLevelWithManager() async {
    // Calculate if this is a perfect score
    bool isPerfectScore = score == gameObjects.length && attempts == gameObjects.length;

    // Build the level result using LevelManager's recognition level result builder
    final levelResult = LevelManager.buildRecognitionLevelResult(
      levelNumber: 8,
      startTime: levelStartTime,
      attempts: attempts,
      score: score,
      maxScore: gameObjects.length,
      targetCount: gameObjects.length,
      matchedCount: score,
      isPerfect: isPerfectScore,
    );

    // Let LevelManager handle everything (stars, rewards, dialog, etc.)
    await LevelManager.finishLevel(context, levelResult);
  }

  // INTEGRATED: Restart with LevelManager tracking
  void _restartLevel() {
    setState(() {
      currentObjectIndex = 0;
      score = 0;
      attempts = 0;
      hasAnswered = false;
      mascotState = MascotState.idle;
      gameObjects.shuffle();
      _setupCurrentObject();
    });

    // Restart level tracking with LevelManager
    levelStartTime = LevelManager.startLevel();
  }

  Color _getShapeColor(ShapeType shapeType) {
    switch (shapeType) {
      case ShapeType.circle:
        return Colors.red.shade400;
      case ShapeType.square:
        return Colors.blue.shade400;
      case ShapeType.triangle:
        return Colors.green.shade400;
      case ShapeType.star:
        return Colors.yellow.shade600;
      case ShapeType.rectangle:
        return Colors.purple.shade400;
      case ShapeType.heart:
        return Colors.pink.shade400;
      case ShapeType.diamond:
        return Colors.cyan.shade400;
      case ShapeType.pentagon:
        return Colors.orange.shade400;
      case ShapeType.hexagon:
        return Colors.indigo.shade400;
      case ShapeType.oval:
        return Colors.teal.shade400;
      case ShapeType.trapezoid:
        return Colors.brown.shade400;
      case ShapeType.semicircle:
        return Colors.lime.shade400;
      default:
        return Colors.grey.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final screenHeight = constraints.maxHeight;
          final isTablet = screenWidth > 600;
          final isLandscape = screenWidth > screenHeight;
          final isDesktop = screenWidth > 1200; // Add desktop detection

          return Stack(
            children: [
              // Galaxy animated background
              AnimatedBuilder(
                animation: _backgroundAnimation,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF0F1419), // Deep space black
                          Color(0xFF1A1A2E), // Dark blue
                          Color(0xFF16213E), // Navy
                          Color(0xFF0F1419), // Back to deep space
                        ],
                        stops: [0.0, 0.3, 0.7, 1.0],
                      ),
                    ),
                    child: CustomPaint(
                      painter: GalaxyBackgroundPainter(animation: _backgroundAnimation.value),
                      size: Size.infinite,
                    ),
                  );
                },
              ),

              SafeArea(
                child: isLandscape && !isTablet
                    ? _buildLandscapeLayout(screenWidth, screenHeight, isTablet, isDesktop)
                    : _buildPortraitLayout(screenWidth, screenHeight, isTablet, isDesktop),
              ),

              // INTEGRATED: Replace mascot with LevelManager's enhanced mascot display
              Positioned(
                bottom: isTablet ? 30 : 20,
                right: isTablet ? 30 : 20,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(isTablet ? 60 : 50),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        offset: Offset(0, 4),
                        blurRadius: 12,
                      ),
                      BoxShadow(
                        color: Color(0xFF4A90E2).withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: LevelManager.buildEnhancedMascotDisplay(
                    size: isTablet ? 120 : 100,
                    showAccessories: true,
                    showBackground: true,
                    isInteractive: true,
                  ),
                ),
              ),

              _buildConfetti(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPortraitLayout(double screenWidth, double screenHeight, bool isTablet, bool isDesktop) {
    return SingleChildScrollView( // Wrap in ScrollView to prevent overflow
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: screenHeight, // Ensure minimum height
        ),
        child: Column(
          children: [
            _buildTopControls(isTablet),
            _buildLevelHeader(isTablet),
            // Use Container with fixed height instead of Expanded in scrollable view
            Container(
              height: math.max(screenHeight * 0.45, 300), // Responsive height with minimum
              child: _buildObjectDisplay(isTablet, isDesktop),
            ),
            Container(
              height: math.max(screenHeight * 0.25, 200), // Responsive height with minimum
              child: _buildShapeOptions(isTablet, isDesktop),
            ),
            SizedBox(height: 100), // Extra space for mascot
          ],
        ),
      ),
    );
  }

  Widget _buildLandscapeLayout(double screenWidth, double screenHeight, bool isTablet, bool isDesktop) {
    return Column(
      children: [
        _buildTopControls(isTablet),
        _buildLevelHeader(isTablet),
        Expanded(
          child: Row(
            children: [
              Expanded(
                flex: isDesktop ? 4 : 3, // Adjust flex for desktop
                child: _buildObjectDisplay(isTablet, isDesktop),
              ),
              Expanded(
                flex: isDesktop ? 3 : 2, // Adjust flex for desktop
                child: _buildShapeOptions(isTablet, isDesktop),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopControls(bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 16.0 : 12.0,
        vertical: isTablet ? 12.0 : 8.0,
      ),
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
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 20 : 16,
                      vertical: isTablet ? 12 : 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF4A90E2), Color(0xFF8E44AD)],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.3), offset: Offset(0, 4), blurRadius: 8),
                        BoxShadow(color: Color(0xFF4A90E2).withOpacity(0.3), blurRadius: 12, spreadRadius: 1),
                      ],
                    ),
                    child: Text(
                      '⭐ Score: $score/${gameObjects.length} | Object: ${currentObjectIndex + 1}/${gameObjects.length}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isTablet ? 16 : 14,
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
          SizedBox(width: isTablet ? 12 : 8),
          Row(
            children: [
              _buildControlButton(
                icon: Icons.refresh,
                onPressed: _restartLevel,
                color: Color(0xFFE74C3C),
                isTablet: isTablet,
              ),
              SizedBox(width: isTablet ? 12 : 8),
              _buildControlButton(
                icon: Icons.home,
                onPressed: () => Navigator.pop(context),
                color: Color(0xFF8E44AD),
                isTablet: isTablet,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelHeader(bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 16.0 : 12.0,
        vertical: isTablet ? 8.0 : 4.0,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 24 : 20,
          vertical: isTablet ? 16 : 12,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF27AE60), Color(0xFF4A90E2)],
          ),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(0.4), width: 3),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), offset: Offset(0, 6), blurRadius: 12),
            BoxShadow(color: Color(0xFF27AE60).withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🌌', style: TextStyle(fontSize: isTablet ? 32 : 28)),
            SizedBox(width: isTablet ? 12 : 8),
            Flexible(
              child: Text(
                'Level 8 - Galaxy Shape Explorer!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isTablet ? 22 : 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
                ),
              ),
            ),
            SizedBox(width: isTablet ? 12 : 8),
            Text('🚀', style: TextStyle(fontSize: isTablet ? 32 : 28)),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
    required bool isTablet,
  }) {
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
              border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.4), offset: Offset(0, 4), blurRadius: 8),
                BoxShadow(color: color.withOpacity(0.2), blurRadius: 12, spreadRadius: 1),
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
                  padding: EdgeInsets.all(isTablet ? 16.0 : 12.0),
                  child: Icon(icon, color: Colors.white, size: isTablet ? 32 : 28),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildObjectDisplay(bool isTablet, bool isDesktop) {
    if (currentObject == null) return Container();

    return Container(
      margin: EdgeInsets.all(isTablet ? 16 : 12),
      constraints: BoxConstraints(
        maxHeight: isDesktop ? 600 : (isTablet ? 500 : 400), // Max height constraints
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            padding: EdgeInsets.all(isTablet ? 24 : 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1A1A2E).withOpacity(0.8),
                  Color(0xFF16213E).withOpacity(0.6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 3),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.3), offset: Offset(0, 8), blurRadius: 16),
                BoxShadow(color: Color(0xFF4A90E2).withOpacity(0.2), blurRadius: 20, spreadRadius: 2),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Use min instead of max
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 20 : 16,
                    vertical: isTablet ? 12 : 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF8E44AD), Color(0xFF4A90E2)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                  ),
                  child: Text(
                    'What cosmic shape is this object?',
                    style: TextStyle(
                      fontSize: isTablet ? 20 : 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: isTablet ? 24 : 20),
                Flexible( // Use Flexible instead of Expanded
                  child: AnimatedBuilder(
                    animation: _objectAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _objectAnimation.value,
                        child: Container(
                          padding: EdgeInsets.all(isTablet ? 20 : 16),
                          constraints: BoxConstraints(
                            maxHeight: constraints.maxHeight * 0.7, // Constrain object container height
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF0F1419), Color(0xFF1A1A2E)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.4), offset: Offset(0, 8), blurRadius: 20),
                              BoxShadow(color: Color(0xFF4A90E2).withOpacity(0.3), blurRadius: 15, spreadRadius: 1),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                flex: 4,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight: isDesktop ? 200 : (isTablet ? 150 : 120), // Constrain image height
                                  ),
                                  child: Image.asset(
                                    currentObject!.imagePath,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xFF1A1A2E),
                                          borderRadius: BorderRadius.circular(15),
                                          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                                        ),
                                        child: Icon(
                                          Icons.image_not_supported,
                                          size: isTablet ? 100 : 80,
                                          color: Colors.white.withOpacity(0.6),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: isTablet ? 16 : 12),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isTablet ? 20 : 16,
                                  vertical: isTablet ? 12 : 8,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF27AE60), Color(0xFF4A90E2)],
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                                ),
                                child: Text(
                                  currentObject!.displayName,
                                  style: TextStyle(
                                    fontSize: isTablet ? 24 : 20,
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
        },
      ),
    );
  }

  Widget _buildShapeOptions(bool isTablet, bool isDesktop) {
    return Container(
      margin: EdgeInsets.fromLTRB(
        isTablet ? 16 : 12,
        isTablet ? 8 : 4,
        isTablet ? 16 : 12,
        isTablet ? 16 : 12,
      ),
      constraints: BoxConstraints(
        maxHeight: isDesktop ? 400 : (isTablet ? 300 : 250), // Max height constraints
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            padding: EdgeInsets.all(isTablet ? 20 : 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF8E44AD).withOpacity(0.6),
                  Color(0xFF4A90E2).withOpacity(0.4),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.4), width: 3),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.3), offset: Offset(0, 6), blurRadius: 12),
                BoxShadow(color: Color(0xFF8E44AD).withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 16 : 12,
                    vertical: isTablet ? 10 : 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0F1419), Color(0xFF1A1A2E)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                  ),
                  child: Text(
                    '🎯 Choose the cosmic shape! 🌟',
                    style: TextStyle(
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: isTablet ? 20 : 16),
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: constraints.maxHeight * 0.7, // Constrain options height
                    ),
                    child: _buildShapeOptionsGrid(isTablet, isDesktop, constraints),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildShapeOptionsGrid(bool isTablet, bool isDesktop, BoxConstraints constraints) {
    // Determine the best layout based on screen size and available space
    if (isDesktop || (isTablet && constraints.maxWidth > 600)) {
      // Desktop/Large tablet: horizontal row
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: shapeOptions.map((shapeType) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SizedBox(
                width: isTablet ? 120 : 100,
                height: isTablet ? 120 : 100,
                child: _buildShapeOptionButton(shapeType, isTablet),
              ),
            );
          }).toList(),
        ),
      );
    } else if (shapeOptions.length <= 3) {
      // Small screens with 3 or fewer options: horizontal row
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: shapeOptions.map((shapeType) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: AspectRatio(
                aspectRatio: 1.0,
                child: _buildShapeOptionButton(shapeType, isTablet),
              ),
            ),
          );
        }).toList(),
      );
    } else {
      // Small screens with more options: scrollable grid
      return GridView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: math.min(shapeOptions.length, 3),
          childAspectRatio: 1.0,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: shapeOptions.length,
        itemBuilder: (context, index) {
          return _buildShapeOptionButton(shapeOptions[index], isTablet);
        },
      );
    }
  }

  Widget _buildShapeOptionButton(ShapeType shapeType, bool isTablet) {
    Color shapeColor = _getShapeColor(shapeType);
    bool isDisabled = hasAnswered;

    return GestureDetector(
      onTap: isDisabled ? null : () => _onShapeSelected(shapeType),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(isTablet ? 12 : 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDisabled
                ? [Color(0xFF1A1A2E), Color(0xFF16213E)]
                : [shapeColor, shapeColor.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDisabled ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.6),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), offset: Offset(0, 4), blurRadius: 8),
            if (!isDisabled)
              BoxShadow(color: shapeColor.withOpacity(0.4), blurRadius: 12, spreadRadius: 1),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              flex: 3,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: isTablet ? 60 : 50, // Constrain shape icon height
                ),
                child: Image.asset(
                  _getShapeImagePath(shapeType),
                  fit: BoxFit.contain,
                  color: isDisabled ? Colors.white.withOpacity(0.4) : Colors.white,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.help_outline,
                      color: isDisabled ? Colors.white.withOpacity(0.4) : Colors.white,
                      size: isTablet ? 40 : 32,
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: isTablet ? 8 : 6),
            Flexible(
              flex: 1,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 8 : 6,
                  vertical: isTablet ? 4 : 3,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0F1419), Color(0xFF1A1A2E)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    shapeType.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDisabled ? Colors.white.withOpacity(0.4) : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: isTablet ? 12 : 10,
                    ),
                  ),
                ),
              ),
            ),
          ],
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

  Widget _buildConfetti() {
    return Align(
      alignment: Alignment.topCenter,
      child: ConfettiWidget(
        confettiController: _confettiController,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: false,
        colors: [
          Color(0xFFE74C3C),
          Color(0xFF4A90E2),
          Color(0xFF27AE60),
          Color(0xFFF39C12),
          Color(0xFF8E44AD),
          Color(0xFF1ABC9C)
        ],
      ),
    );
  }
}