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

// Responsive helper class
class ResponsiveHelper {
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide >= 600;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  static double getScaleFactor(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final shortestSide = size.shortestSide;

    if (shortestSide < 360) return 0.8;
    if (shortestSide > 800) return 1.3;
    if (shortestSide > 600) return 1.1;
    return 1.0;
  }

  static EdgeInsets getResponsivePadding(BuildContext context, {
    double mobile = 12.0,
    double tablet = 24.0,
  }) {
    final padding = isTablet(context) ? tablet : mobile;
    return EdgeInsets.all(padding);
  }

  static double getResponsiveFontSize(BuildContext context, double baseFontSize) {
    return baseFontSize * getScaleFactor(context);
  }

  static double getResponsiveWidth(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * percentage;
  }

  static double getResponsiveHeight(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * percentage;
  }
}

// Galaxy Background Painter with stars, planets, and cosmic elements
class GalaxyBackgroundPainter extends CustomPainter {
  final double animation;
  final Size screenSize;

  GalaxyBackgroundPainter({required this.animation, required this.screenSize});

  @override
  void paint(Canvas canvas, Size size) {
    _drawGalaxyBackground(canvas, size);
    _drawTwinklingStars(canvas, size);
    _drawFloatingPlanets(canvas, size);
    _drawCosmicDust(canvas, size);
    _drawShootingStars(canvas, size);
  }

  void _drawGalaxyBackground(Canvas canvas, Size size) {
    // Create galaxy spiral gradient
    final galaxyPaint = Paint()
      ..shader = RadialGradient(
        center: Alignment.center,
        radius: 1.5,
        colors: [
          Color(0xFF1A0033), // Deep purple center
          Color(0xFF2D1B69), // Purple
          Color(0xFF4A00E0), // Electric blue
          Color(0xFF8E2DE2), // Pink purple
          Color(0xFF0F0C29), // Dark edges
        ],
        stops: [0.0, 0.3, 0.6, 0.8, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), galaxyPaint);

    // Draw galaxy arms/spirals
    _drawGalaxySpirals(canvas, size);
  }

  void _drawGalaxySpirals(Canvas canvas, Size size) {
    final spiralPaint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(2.0, size.width * 0.003)
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.min(size.width, size.height) * 0.4;

    for (int arm = 0; arm < 3; arm++) {
      final path = Path();
      double armOffset = (arm * 2 * math.pi / 3) + animation * 0.1;

      for (double t = 0; t < 4 * math.pi; t += 0.1) {
        double radius = (t * maxRadius * 0.03) + (maxRadius * 0.2);
        if (radius > maxRadius) break;

        double angle = t * 0.5 + armOffset;

        double x = center.dx + radius * math.cos(angle);
        double y = center.dy + radius * math.sin(angle);

        if (t == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, spiralPaint);
    }
  }

  void _drawTwinklingStars(Canvas canvas, Size size) {
    final starCount = (size.width * size.height / 10000).round().clamp(5, 15);

    for (int i = 0; i < starCount; i++) {
      double x = size.width * (0.1 + 0.8 * (i * 0.127) % 1);
      double y = size.height * (0.1 + 0.8 * (i * 0.231) % 1);
      double baseSize = size.shortestSide * 0.005;
      double phase = i * 0.5;

      double twinkle = (math.sin(animation * 4 + phase) + 1) / 2;
      double starSize = baseSize * (0.3 + twinkle * 0.7);

      _drawStar(canvas, Offset(x, y), starSize, Colors.white.withOpacity(0.7 + twinkle * 0.3));
    }
  }

  void _drawFloatingPlanets(Canvas canvas, Size size) {
    final planetCount = (size.shortestSide / 200).round().clamp(3, 6);
    final baseSize = size.shortestSide * 0.03;

    final planetColors = [
      Colors.orange.shade300,
      Colors.blue.shade300,
      Colors.purple.shade300,
      Colors.green.shade300,
      Colors.red.shade300,
      Colors.yellow.shade300,
    ];

    for (int i = 0; i < planetCount; i++) {
      double x = size.width * (0.15 + 0.7 * (i * 0.342) % 1);
      double baseY = size.height * (0.2 + 0.6 * (i * 0.157) % 1);
      double animOffset = math.sin(animation * 0.3 + i * 1.5) * (size.height * 0.03);
      double y = baseY + animOffset;

      double pulse = math.sin(animation * 1.5 + i) * 0.1 + 0.9;
      double planetSize = baseSize * (0.7 + (i % 3) * 0.3) * pulse;

      Color color = planetColors[i % planetColors.length];

      // Draw planet with gradient
      final planetPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(0.3),
            color.withOpacity(0.8),
            color.withOpacity(0.4),
          ],
          stops: [0.0, 0.7, 1.0],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: planetSize));

      canvas.drawCircle(Offset(x, y), planetSize, planetPaint);

      // Add planet rings for some planets
      if (i % 2 == 0) {
        final ringPaint = Paint()
          ..color = Colors.white.withOpacity(0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(1.0, planetSize * 0.1);

        canvas.drawOval(
          Rect.fromCenter(
              center: Offset(x, y),
              width: planetSize * 2.5,
              height: planetSize * 0.5
          ),
          ringPaint,
        );
      }

      // Add planet highlight
      final highlightSize = planetSize * 0.15;
      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.4);
      canvas.drawCircle(
          Offset(x - planetSize * 0.3, y - planetSize * 0.3),
          highlightSize,
          highlightPaint
      );
    }
  }

  void _drawCosmicDust(Canvas canvas, Size size) {
    final dustCount = (size.width * size.height / 5000).round().clamp(15, 50);
    final dustPaint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < dustCount; i++) {
      double baseX = size.width * (i * 0.03 + 0.1);
      double baseY = size.height * (i * 0.025 + 0.15);

      double x = baseX + math.sin(animation + i * 0.5) * (size.width * 0.05);
      double y = baseY + math.cos(animation + i * 0.3) * (size.height * 0.04);

      // Keep particles within bounds
      x = x.clamp(0, size.width);
      y = y.clamp(0, size.height);

      double particleSize = (size.shortestSide * 0.001) * (1 + math.sin(animation * 2 + i) * 0.5);

      canvas.drawCircle(Offset(x, y), particleSize, dustPaint);
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    final shootingPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.0, size.shortestSide * 0.003)
      ..strokeCap = StrokeCap.round;

    double shootingProgress = (animation * 0.5) % 2.0;
    if (shootingProgress < 1.0) {
      double startX = size.width * 0.1;
      double startY = size.height * 0.2;
      double trailLength = size.width * 0.25;
      double endX = startX + trailLength * shootingProgress;
      double endY = startY + (trailLength * 0.5) * shootingProgress;

      // Draw trail
      final trailPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white.withOpacity(0.3),
            Colors.white.withOpacity(0.8),
          ],
        ).createShader(Rect.fromPoints(Offset(startX, startY), Offset(endX, endY)));

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), trailPaint);

      // Draw shooting star head
      canvas.drawCircle(
          Offset(endX, endY),
          size.shortestSide * 0.004,
          Paint()..color = Colors.white
      );
    }
  }

  void _drawStar(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    for (int i = 0; i < 5; i++) {
      double angle = i * 2 * math.pi / 5 - math.pi / 2;
      double outerX = center.dx + size * math.cos(angle);
      double outerY = center.dy + size * math.sin(angle);

      double innerAngle = angle + math.pi / 5;
      double innerX = center.dx + (size * 0.4) * math.cos(innerAngle);
      double innerY = center.dy + (size * 0.4) * math.sin(innerAngle);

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

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LevelNinePage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelNinePage({
    Key? key,
    this.musicMuted = false,
    this.sfxMuted = false,
  }) : super(key: key);

  @override
  _LevelNinePageState createState() => _LevelNinePageState();
}

class _LevelNinePageState extends State<LevelNinePage>
    with TickerProviderStateMixin {

  // Game state
  List<ObjectData> gameObjects = [];
  ObjectData? currentObject;
  List<ShapeType> shapeOptions = [];
  int currentObjectIndex = 0;
  int score = 0;
  int attempts = 0;
  bool hasAnswered = false;
  DateTime? startTime;

  // Audio and animations
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.panda; // Space theme mascot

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
    startTime = LevelManager.startLevel(); // Initialize level manager
  }

  void _initializeGame() {
    // Initialize game objects with all available shapes and objects
    gameObjects = [
      ObjectData(shapeType: ShapeType.circle, objectName: 'clock', imagePath: 'assets/images/circle_clock.png', displayName: 'Clock'),
      ObjectData(shapeType: ShapeType.square, objectName: 'giftbox', imagePath: 'assets/images/square_giftbox.png', displayName: 'Gift Box'),
      ObjectData(shapeType: ShapeType.triangle, objectName: 'tree', imagePath: 'assets/images/triangle_tree.png', displayName: 'Tree'),
      ObjectData(shapeType: ShapeType.star, objectName: 'badge', imagePath: 'assets/images/star_sheriffbadge.png', displayName: 'Sheriff Badge'),
      ObjectData(shapeType: ShapeType.rectangle, objectName: 'door', imagePath: 'assets/images/rectangle_door.png', displayName: 'Door'),
      ObjectData(shapeType: ShapeType.heart, objectName: 'card', imagePath: 'assets/images/heart_valentinecard.png', displayName: 'Valentine Card'),
      ObjectData(shapeType: ShapeType.circle, objectName: 'ball', imagePath: 'assets/images/circle_ball.png', displayName: 'Ball'),
      ObjectData(shapeType: ShapeType.triangle, objectName: 'pizza', imagePath: 'assets/images/triangle_pizzaslice.png', displayName: 'Pizza Slice'),
      ObjectData(shapeType: ShapeType.diamond, objectName: 'roadsign', imagePath: 'assets/images/diamond_roadsign..png', displayName: 'Road Sign'),
      ObjectData(shapeType: ShapeType.diamond, objectName: 'kite', imagePath: 'assets/images/diamond_kite.png', displayName: 'Kite'),
      ObjectData(shapeType: ShapeType.hexagon, objectName: 'honey', imagePath: 'assets/images/hexagon_honey.png', displayName: 'Honey'),
      ObjectData(shapeType: ShapeType.hexagon, objectName: 'wall', imagePath: 'assets/images/hexagon_wall.png', displayName: 'Wall'),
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
      duration: Duration(seconds: 12), // Slower for cosmic effect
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

  void _onCorrectAnswer() {
    setState(() {
      score++;
      mascotState = MascotState.correct;
    });

    LevelManager.onCorrectAction(); // Use level manager for sound

    _showObjectIdentificationDialog(
      isCorrect: true,
      message: "Stellar! It's a ${currentObject!.displayName}!\nIt has a ${currentObject!.shapeType.name} shape! 🌟",
    );

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onWrongAnswer() {
    setState(() {
      mascotState = MascotState.wrong;
    });

    LevelManager.onWrongAction(); // Use level manager for sound

    _showObjectIdentificationDialog(
      isCorrect: false,
      message: "Houston, try again! 🚀\nLook closely at the shape of the ${currentObject!.displayName}!",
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
        final screenSize = MediaQuery.of(context).size;
        final isTablet = ResponsiveHelper.isTablet(context);
        final scaleFactor = ResponsiveHelper.getScaleFactor(context);

        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          backgroundColor: isCorrect ? Colors.green.shade50 : Colors.orange.shade50,
          title: Container(
            padding: EdgeInsets.all(isTablet ? 24 : 16) * scaleFactor,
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
              isCorrect ? '🌟 Cosmic! 🌟' : '🚀 Try Again! 🚀',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 24),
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
                padding: EdgeInsets.all(16 * scaleFactor),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                    color: isCorrect ? Colors.green.shade700 : Colors.orange.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 20 * scaleFactor),
              Wrap(
                spacing: 10,
                children: isCorrect ? [
                  Text('🛸', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('⭐', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('🌟', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('🚀', style: TextStyle(fontSize: 35 * scaleFactor)),
                ] : [
                  Text('👽', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('🛸', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('🌌', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('✨', style: TextStyle(fontSize: 35 * scaleFactor)),
                ],
              ),
              SizedBox(height: 20 * scaleFactor),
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
                  padding: EdgeInsets.symmetric(
                      horizontal: 30 * scaleFactor,
                      vertical: 15 * scaleFactor
                  ),
                ),
                child: Text(
                  isCorrect ? 'Next Object! 🚀' : 'Got it! 💫',
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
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
    LevelManager.onLevelSuccess(); // Use level manager for success sound
    _confettiController.play();

    // Build level result using the helper method
    final levelResult = LevelManager.buildRecognitionLevelResult(
      levelNumber: 9,
      startTime: startTime!,
      attempts: attempts,
      score: score,
      maxScore: gameObjects.length,
      targetCount: gameObjects.length,
      matchedCount: score,
      isPerfect: score == gameObjects.length && attempts == gameObjects.length,
    );

    // Finish level using the universal system
    Future.delayed(Duration(seconds: 2), () {
      LevelManager.finishLevel(context, levelResult, showDialog: true);
    });
  }

  void _showCompletionDialog() {
    // This method is now handled by LevelManager.finishLevel()
    // Keeping the original code commented for reference
    /*
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        final isTablet = ResponsiveHelper.isTablet(context);
        final scaleFactor = ResponsiveHelper.getScaleFactor(context);

        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          backgroundColor: Colors.deepPurple.shade50,
          title: Container(
            padding: EdgeInsets.all(20 * scaleFactor),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple.shade400,
                  Colors.indigo.shade400,
                  Colors.blue.shade400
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
              '🌌 Level 9 Complete! 🌌',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 28),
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
                padding: EdgeInsets.all(16 * scaleFactor),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  'Galactic work! You identified all cosmic objects and their shapes!\nScore: $score/${gameObjects.length} ⭐',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                    color: Colors.indigo.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 20 * scaleFactor),
              Wrap(
                spacing: 10,
                children: [
                  Text('🛸', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('🌟', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('🚀', style: TextStyle(fontSize: 35 * scaleFactor)),
                  Text('👽', style: TextStyle(fontSize: 35 * scaleFactor)),
                ],
              ),
              SizedBox(height: 25 * scaleFactor),
              isTablet
                  ? Row(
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
              )
                  : Column(
                children: [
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
                    ],
                  ),
                  SizedBox(height: 12 * scaleFactor),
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
    */
  }

  Widget _buildDialogButton(String text, Color color, IconData icon, VoidCallback onPressed) {
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);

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
            padding: EdgeInsets.symmetric(
                horizontal: 16 * scaleFactor,
                vertical: 12 * scaleFactor
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 24 * scaleFactor),
                SizedBox(height: 4 * scaleFactor),
                Text(
                    text,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: ResponsiveHelper.getResponsiveFontSize(context, 12),
                        fontWeight: FontWeight.bold
                    )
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
      currentObjectIndex = 0;
      score = 0;
      attempts = 0;
      hasAnswered = false;
      mascotState = MascotState.idle;
      gameObjects.shuffle();
      _setupCurrentObject();
    });
    startTime = LevelManager.startLevel(); // Reset start time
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
      case ShapeType.hexagon:
        return Colors.orange.shade300;
      case ShapeType.pentagon:
        return Colors.lime.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isLandscape = ResponsiveHelper.isLandscape(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    return Scaffold(
      body: Stack(
        children: [
          // Galaxy animated background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.5,
                    colors: [
                      Color(0xFF1A0033),
                      Color(0xFF2D1B69),
                      Color(0xFF0F0C29),
                    ],
                  ),
                ),
                child: CustomPaint(
                  painter: GalaxyBackgroundPainter(
                    animation: _backgroundAnimation.value,
                    screenSize: screenSize,
                  ),
                  size: Size.infinite,
                ),
              );
            },
          ),

          SafeArea(
            child: isLandscape && !isTablet
                ? _buildLandscapeLayout()
                : _buildPortraitLayout(),
          ),
          _buildMascot(),
          _buildConfetti(),
        ],
      ),
    );
  }

  Widget _buildPortraitLayout() {
    return Column(
      children: [
        _buildTopControls(),
        _buildLevelHeader(),
        Expanded(flex: 3, child: _buildObjectDisplay()),
        Expanded(flex: 2, child: _buildShapeOptions()),
      ],
    );
  }

  Widget _buildLandscapeLayout() {
    return Column(
      children: [
        _buildTopControls(),
        _buildLevelHeader(),
        Expanded(
          child: Row(
            children: [
              Expanded(flex: 3, child: _buildObjectDisplay()),
              Expanded(flex: 2, child: _buildShapeOptions()),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopControls() {
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    return Padding(
      padding: ResponsiveHelper.getResponsivePadding(context, mobile: 12.0, tablet: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            flex: isTablet ? 3 : 2,
            child: AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 16 * scaleFactor,
                        vertical: 8 * scaleFactor
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.deepPurple.shade400, Colors.indigo.shade400],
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
                        '⭐ Score: $score/${gameObjects.length} | Object: ${currentObjectIndex + 1}/${gameObjects.length}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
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
          SizedBox(width: 8 * scaleFactor),
          Row(
            children: [
              _buildControlButton(icon: Icons.refresh, onPressed: _restartLevel, color: Colors.orange),
              SizedBox(width: 8 * scaleFactor),
              _buildControlButton(icon: Icons.home, onPressed: () => Navigator.pop(context), color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelHeader() {
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);

    return Padding(
      padding: ResponsiveHelper.getResponsivePadding(context, mobile: 12.0, tablet: 16.0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
            horizontal: 20 * scaleFactor,
            vertical: 12 * scaleFactor
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade400, Colors.indigo.shade400],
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
            Text('🌌', style: TextStyle(fontSize: 28 * scaleFactor)),
            SizedBox(width: 8 * scaleFactor),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Level 9 - Galaxy Shape Explorer!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
                  ),
                ),
              ),
            ),
            SizedBox(width: 8 * scaleFactor),
            Text('🚀', style: TextStyle(fontSize: 28 * scaleFactor)),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({required IconData icon, required VoidCallback onPressed, required Color color}) {
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);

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
                  padding: EdgeInsets.all(12.0 * scaleFactor),
                  child: Icon(icon, color: Colors.white, size: 28 * scaleFactor),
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

    final scaleFactor = ResponsiveHelper.getScaleFactor(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    return Container(
      margin: ResponsiveHelper.getResponsivePadding(context),
      padding: EdgeInsets.all(20 * scaleFactor),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.deepPurple.withOpacity(0.3),
            Colors.indigo.withOpacity(0.2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), offset: Offset(0, 8), blurRadius: 16),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: 16 * scaleFactor,
                vertical: 8 * scaleFactor
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white.withOpacity(0.9), Colors.cyan.shade50.withOpacity(0.9)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'What shape is this cosmic object?',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade700,
                ),
              ),
            ),
          ),
          SizedBox(height: 20 * scaleFactor),
          Expanded(
            child: AnimatedBuilder(
              animation: _objectAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _objectAnimation.value,
                  child: Container(
                    padding: EdgeInsets.all(16 * scaleFactor),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.9),
                          Colors.deepPurple.shade50.withOpacity(0.9),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.2),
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
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              return Container(
                                constraints: BoxConstraints(
                                  maxHeight: constraints.maxHeight,
                                  maxWidth: constraints.maxWidth,
                                ),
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
                                        size: math.min(constraints.maxWidth, constraints.maxHeight) * 0.3,
                                        color: Colors.grey.shade500,
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 12 * scaleFactor),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16 * scaleFactor,
                              vertical: 8 * scaleFactor
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.deepPurple.shade300, Colors.indigo.shade300],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              currentObject!.displayName,
                              style: TextStyle(
                                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 20),
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
                              ),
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
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);
    final isLandscape = ResponsiveHelper.isLandscape(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    return Container(
      margin: EdgeInsets.fromLTRB(
          12 * scaleFactor,
          4 * scaleFactor,
          12 * scaleFactor,
          12 * scaleFactor
      ),
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.indigo.shade300.withOpacity(0.8),
            Colors.deepPurple.shade300.withOpacity(0.6),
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
            padding: EdgeInsets.symmetric(
                horizontal: 12 * scaleFactor,
                vertical: 6 * scaleFactor
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '🛸 Choose the correct shape! 🛸',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade700,
                ),
              ),
            ),
          ),
          SizedBox(height: 16 * scaleFactor),
          Expanded(
            child: isLandscape && !isTablet
                ? Column(
              children: shapeOptions.map((shapeType) {
                return Expanded(child: _buildShapeOptionButton(shapeType));
              }).toList(),
            )
                : Row(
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
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);
    final isLandscape = ResponsiveHelper.isLandscape(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    Widget buttonContent = GestureDetector(
      onTap: isDisabled ? null : () => _onShapeSelected(shapeType),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(12 * scaleFactor),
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
        child: isLandscape && !isTablet
            ? Row(
          children: [
            Expanded(
              flex: 2,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Image.asset(
                    _getShapeImagePath(shapeType),
                    fit: BoxFit.contain,
                    color: isDisabled ? Colors.grey.shade600 : Colors.white,
                    height: math.min(constraints.maxHeight, 40 * scaleFactor),
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.help_outline,
                        color: isDisabled ? Colors.grey.shade600 : Colors.white,
                        size: 30 * scaleFactor,
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(width: 8 * scaleFactor),
            Expanded(
              flex: 3,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 8 * scaleFactor,
                    vertical: 4 * scaleFactor
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    shapeType.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDisabled ? Colors.grey.shade600 : Colors.indigo.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 12),
                    ),
                  ),
                ),
              ),
            ),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Image.asset(
                    _getShapeImagePath(shapeType),
                    fit: BoxFit.contain,
                    color: isDisabled ? Colors.grey.shade600 : Colors.white,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.help_outline,
                        color: isDisabled ? Colors.grey.shade600 : Colors.white,
                        size: math.min(constraints.maxWidth, constraints.maxHeight) * 0.5,
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 8 * scaleFactor),
            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 8 * scaleFactor,
                    vertical: 4 * scaleFactor
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    shapeType.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDisabled ? Colors.grey.shade600 : Colors.indigo.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 12),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (isLandscape && !isTablet) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 4 * scaleFactor),
        child: buttonContent,
      );
    } else {
      return Expanded(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8 * scaleFactor),
          child: buttonContent,
        ),
      );
    }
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
      case ShapeType.hexagon:
        return 'assets/images/hexagon.png';
      case ShapeType.pentagon:
        return 'assets/images/pentagon.png';
      default:
        return 'assets/images/circle.png';
    }
  }

  Widget _buildMascot() {
    final scaleFactor = ResponsiveHelper.getScaleFactor(context);
    final mascotSize = 100.0 * scaleFactor;

    return Positioned(
      bottom: 20 * scaleFactor,
      right: 20 * scaleFactor,
      child: Container(
        width: mascotSize,
        height: mascotSize,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Colors.white,
              Colors.deepPurple.shade50,
            ],
          ),
          borderRadius: BorderRadius.circular(mascotSize / 2),
          border: Border.all(color: Colors.deepPurple.shade300, width: 4),
          boxShadow: [
            BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 12),
            BoxShadow(color: Colors.deepPurple.withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
          ],
        ),
        child: AnimatedMascot(
            mascotType: currentMascot,
            state: mascotState,
            size: mascotSize * 0.8
        ),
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
        colors: [
          Colors.red,
          Colors.blue,
          Colors.green,
          Colors.yellow,
          Colors.purple,
          Colors.orange,
          Colors.cyan,
          Colors.pink,
        ],
      ),
    );
  }
}