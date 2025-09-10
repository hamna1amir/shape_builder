import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
// Import the Universal Level Manager
import '../core/level_manager.dart';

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

// Enchanted Forest Background Painter with magical elements
class EnchantedForestBackgroundPainter extends CustomPainter {
  final double animation;

  EnchantedForestBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawForestBackground(canvas, size);
    _drawFloatingFireflies(canvas, size);
    _drawMagicalTrees(canvas, size);
    _drawMysticalMist(canvas, size);
    _drawFallingLeaves(canvas, size);
    _drawMagicSparkles(canvas, size);
  }

  void _drawForestBackground(Canvas canvas, Size size) {
    // Create enchanted forest gradient
    final forestPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF1A4B5C), // Deep forest blue
          Color(0xFF2D6B4F), // Forest green
          Color(0xFF1F4037), // Deep green
          Color(0xFF99B898), // Light green
          Color(0xFF2C5F2D), // Rich forest floor
        ],
        stops: [0.0, 0.3, 0.6, 0.8, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), forestPaint);

    // Add depth with overlapping forest layers
    _drawForestLayers(canvas, size);
  }

  void _drawForestLayers(Canvas canvas, Size size) {
    // Background trees (silhouettes)
    final backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.2);

    for (int i = 0; i < 6; i++) {
      double treeX = size.width * (i * 0.15 + 0.1);
      double treeHeight = size.height * (0.4 + math.sin(i) * 0.1);

      // Draw tree trunk
      canvas.drawRect(
        Rect.fromLTWH(treeX - 8, size.height - treeHeight * 0.3, 16, treeHeight * 0.3),
        backgroundPaint,
      );

      // Draw tree crown (triangle)
      final treePath = Path();
      treePath.moveTo(treeX, size.height - treeHeight);
      treePath.lineTo(treeX - 30, size.height - treeHeight * 0.7);
      treePath.lineTo(treeX + 30, size.height - treeHeight * 0.7);
      treePath.close();
      canvas.drawPath(treePath, backgroundPaint);
    }
  }

  void _drawFloatingFireflies(Canvas canvas, Size size) {
    final fireflies = [
      {'x': size.width * 0.2, 'y': size.height * 0.3, 'phase': 0.0},
      {'x': size.width * 0.8, 'y': size.height * 0.4, 'phase': 1.5},
      {'x': size.width * 0.15, 'y': size.height * 0.6, 'phase': 2.0},
      {'x': size.width * 0.9, 'y': size.height * 0.25, 'phase': 0.8},
      {'x': size.width * 0.35, 'y': size.height * 0.5, 'phase': 2.5},
      {'x': size.width * 0.7, 'y': size.height * 0.7, 'phase': 1.2},
      {'x': size.width * 0.05, 'y': size.height * 0.8, 'phase': 3.0},
      {'x': size.width * 0.6, 'y': size.height * 0.2, 'phase': 0.5},
    ];

    for (int i = 0; i < fireflies.length; i++) {
      final firefly = fireflies[i];
      double phase = firefly['phase']! as double;
      double glow = (math.sin(animation * 3 + phase) + 1) / 2;
      double floatX = math.sin(animation * 0.5 + phase) * 15;
      double floatY = math.cos(animation * 0.3 + phase) * 10;

      double x = (firefly['x']! as double) + floatX;
      double y = (firefly['y']! as double) + floatY;

      // Draw firefly glow
      final glowPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.yellow.withOpacity(0.6 * glow),
            Colors.orange.withOpacity(0.3 * glow),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: 12));

      canvas.drawCircle(Offset(x, y), 12, glowPaint);

      // Draw firefly body
      final fireflyPaint = Paint()
        ..color = Colors.yellow.withOpacity(0.8 + glow * 0.2);
      canvas.drawCircle(Offset(x, y), 3, fireflyPaint);
    }
  }

  void _drawMagicalTrees(Canvas canvas, Size size) {
    final magicPaint = Paint()
      ..color = Colors.green.withOpacity(0.3);

    for (int i = 0; i < 4; i++) {
      double treeX = size.width * (i * 0.25 + 0.1);
      double sway = math.sin(animation * 0.8 + i) * 5;

      // Magical tree with swaying motion
      final treePath = Path();
      treePath.moveTo(treeX + sway, size.height * 0.9);
      treePath.quadraticBezierTo(
        treeX + sway * 0.5, size.height * 0.6,
        treeX - sway, size.height * 0.3,
      );

      final treePaint = Paint()
        ..color = Colors.brown.withOpacity(0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round;

      canvas.drawPath(treePath, treePaint);
    }
  }

  void _drawMysticalMist(Canvas canvas, Size size) {
    final mistPaint = Paint()
      ..color = Colors.white.withOpacity(0.1);

    for (int i = 0; i < 20; i++) {
      double x = (size.width * (i * 0.05)) + math.sin(animation * 0.3 + i * 0.5) * 30;
      double y = size.height * 0.8 + math.cos(animation * 0.2 + i * 0.3) * 20;
      double mistSize = 15 + math.sin(animation + i) * 5;

      canvas.drawCircle(Offset(x, y), mistSize, mistPaint);
    }
  }

  void _drawFallingLeaves(Canvas canvas, Size size) {
    final leafPaint = Paint()
      ..style = PaintingStyle.fill;

    final leafColors = [
      Colors.orange.withOpacity(0.7),
      Colors.red.withOpacity(0.7),
      Colors.yellow.withOpacity(0.7),
      Colors.brown.withOpacity(0.7),
    ];

    for (int i = 0; i < 10; i++) {
      double fallProgress = (animation * 0.2 + i * 0.1) % 1.0;
      double x = size.width * (i * 0.1) + math.sin(animation * 2 + i) * 20;
      double y = fallProgress * size.height;
      double rotation = animation + i;

      leafPaint.color = leafColors[i % leafColors.length];

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rotation);

      // Draw leaf shape
      final leafPath = Path();
      leafPath.moveTo(0, -8);
      leafPath.quadraticBezierTo(6, -4, 8, 0);
      leafPath.quadraticBezierTo(6, 4, 0, 8);
      leafPath.quadraticBezierTo(-6, 4, -8, 0);
      leafPath.quadraticBezierTo(-6, -4, 0, -8);

      canvas.drawPath(leafPath, leafPaint);
      canvas.restore();
    }
  }

  void _drawMagicSparkles(Canvas canvas, Size size) {
    final sparklePaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      double twinkle = (math.sin(animation * 4 + i * 0.8) + 1) / 2;
      double x = size.width * (0.1 + i * 0.06) + math.sin(animation + i) * 10;
      double y = size.height * (0.2 + i * 0.04) + math.cos(animation * 1.5 + i) * 15;
      double sparkleSize = 2 + twinkle * 3;

      // Draw sparkle as small star
      _drawSparkle(canvas, Offset(x, y), sparkleSize, Colors.white.withOpacity(0.6 + twinkle * 0.4));
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    for (int i = 0; i < 4; i++) {
      double angle = i * math.pi / 2;
      double outerX = center.dx + size * math.cos(angle);
      double outerY = center.dy + size * math.sin(angle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LevelTwelvePage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelTwelvePage({
    Key? key,
    this.musicMuted = false,
    this.sfxMuted = false,
  }) : super(key: key);

  @override
  _LevelTwelvePageState createState() => _LevelTwelvePageState();
}

class _LevelTwelvePageState extends State<LevelTwelvePage>
    with TickerProviderStateMixin {

  // Game state
  List<ObjectData> gameObjects = [];
  ObjectData? currentObject;
  List<ShapeType> shapeOptions = [];
  int currentObjectIndex = 0;
  int score = 0;
  int attempts = 1;
  bool hasAnswered = false;
  late DateTime levelStartTime; // Track level start time

  // Audio and animations
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.bunny; // Forest theme mascot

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

    // Initialize Level Manager and start tracking
    LevelManager.initialize();
    levelStartTime = LevelManager.startLevel();
  }

  void _initializeGame() {
    // Initialize with comprehensive object collection for Level 12
    gameObjects = [
      // Circle objects
      ObjectData(shapeType: ShapeType.circle, objectName: 'ball', imagePath: 'assets/images/circle_ball.png', displayName: 'Ball'),
      ObjectData(shapeType: ShapeType.circle, objectName: 'clock', imagePath: 'assets/images/circle_clock.png', displayName: 'Clock'),

      // Diamond objects
      ObjectData(shapeType: ShapeType.diamond, objectName: 'kite', imagePath: 'assets/images/diamond_kite.png', displayName: 'Kite'),
      ObjectData(shapeType: ShapeType.diamond, objectName: 'roadsign', imagePath: 'assets/images/diamond_roadsign..png', displayName: 'Road Sign'),

      // Heart objects
      ObjectData(shapeType: ShapeType.heart, objectName: 'card', imagePath: 'assets/images/heart_valentinecard.png', displayName: 'Valentine Card'),

      // Hexagon objects
      ObjectData(shapeType: ShapeType.hexagon, objectName: 'honey', imagePath: 'assets/images/hexagon_honey.png', displayName: 'Honey'),
      ObjectData(shapeType: ShapeType.hexagon, objectName: 'wall', imagePath: 'assets/images/hexagon_wall.png', displayName: 'Wall'),

      // Oval objects
      ObjectData(shapeType: ShapeType.oval, objectName: 'balloon', imagePath: 'assets/images/oval_balloon.png', displayName: 'Balloon'),
      ObjectData(shapeType: ShapeType.oval, objectName: 'mirror', imagePath: 'assets/images/oval_mirror.png', displayName: 'Mirror'),

      // Pentagon objects
      ObjectData(shapeType: ShapeType.pentagon, objectName: 'scene', imagePath: 'assets/images/pentagon_scene.png', displayName: 'Scene'),
      ObjectData(shapeType: ShapeType.pentagon, objectName: 'scenery', imagePath: 'assets/images/pentagon_scenery.png', displayName: 'Scenery'),

      // Rectangle objects
      ObjectData(shapeType: ShapeType.rectangle, objectName: 'book', imagePath: 'assets/images/rectangle_book.png', displayName: 'Book'),
      ObjectData(shapeType: ShapeType.rectangle, objectName: 'door', imagePath: 'assets/images/rectangle_door.png', displayName: 'Door'),

      // Semi-circle objects (new shape type for Level 12!)
      ObjectData(shapeType: ShapeType.semicircle, objectName: 'fan', imagePath: 'assets/images/semi_circle_fan.png', displayName: 'Fan'),
      ObjectData(shapeType: ShapeType.semicircle, objectName: 'rainbow', imagePath: 'assets/images/semi_circle_rainbow.png', displayName: 'Rainbow'),

      // Square objects
      ObjectData(shapeType: ShapeType.square, objectName: 'giftbox', imagePath: 'assets/images/square_giftbox.png', displayName: 'Gift Box'),
      ObjectData(shapeType: ShapeType.square, objectName: 'window', imagePath: 'assets/images/square_window.png', displayName: 'Window'),

      // Star objects
      ObjectData(shapeType: ShapeType.star, objectName: 'magicwand', imagePath: 'assets/images/star_magicwand.png', displayName: 'Magic Wand'),
      ObjectData(shapeType: ShapeType.star, objectName: 'badge', imagePath: 'assets/images/star_sheriffbadge.png', displayName: 'Sheriff Badge'),

      // Trapezoid objects (another new shape type for Level 12!)
      ObjectData(shapeType: ShapeType.trapezoid, objectName: 'bucket', imagePath: 'assets/images/trapezoid_buck.png', displayName: 'Bucket'),

      // Triangle objects
      ObjectData(shapeType: ShapeType.triangle, objectName: 'pizza', imagePath: 'assets/images/triangle_pizzaslice.png', displayName: 'Pizza Slice'),
      ObjectData(shapeType: ShapeType.triangle, objectName: 'tree', imagePath: 'assets/images/triangle_tree.png', displayName: 'Tree'),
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
      duration: Duration(seconds: 15), // Slower for enchanted forest effect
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

    // Use Level Manager sound system
    LevelManager.onCorrectAction();

    _showObjectIdentificationDialog(
      isCorrect: true,
      message: "Magical! It's a ${currentObject!.displayName}!\nIt has a ${currentObject!.shapeType.name} shape! 🌟",
    );

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onWrongAnswer() {
    setState(() {
      mascotState = MascotState.wrong;
      attempts++; // Track attempts for star calculation
    });

    // Use Level Manager sound system
    LevelManager.onWrongAction();

    _showObjectIdentificationDialog(
      isCorrect: false,
      message: "Not quite! Try again! 🌳\nLook closely at the shape of the ${currentObject!.displayName}!",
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
              isCorrect ? '🌟 Enchanted! 🌟' : '🌳 Try Again! 🌳',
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
                  Text('🌿', style: TextStyle(fontSize: 35)),
                  Text('✨', style: TextStyle(fontSize: 35)),
                  Text('🌟', style: TextStyle(fontSize: 35)),
                  Text('🦋', style: TextStyle(fontSize: 35)),
                ] : [
                  Text('🌳', style: TextStyle(fontSize: 35)),
                  Text('🍄', style: TextStyle(fontSize: 35)),
                  Text('🌺', style: TextStyle(fontSize: 35)),
                  Text('🍀', style: TextStyle(fontSize: 35)),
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
                  isCorrect ? 'Next Object! 🌿' : 'Got it! 💫',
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

    // Use Level Manager celebration system
    LevelManager.onLevelSuccess();
    _confettiController.play();

    // Build level result for Universal Level Manager
    final levelResult = LevelManager.buildRecognitionLevelResult(
      levelNumber: 12,
      startTime: levelStartTime,
      attempts: attempts,
      score: score,
      maxScore: gameObjects.length,
      targetCount: gameObjects.length,
      matchedCount: score,
      isPerfect: score == gameObjects.length && attempts <= gameObjects.length,
    );

    // Process completion through Universal Level Manager
    Future.delayed(Duration(seconds: 1), () {
      LevelManager.finishLevel(context, levelResult);
    });
  }

  void _showCompletionDialog() {
    // This method is now handled by the Universal Level Manager
    // The old dialog code has been removed in favor of the centralized system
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
      attempts = 1; // Reset attempts
      hasAnswered = false;
      mascotState = MascotState.idle;
      gameObjects.shuffle();
      _setupCurrentObject();
    });

    // Restart level tracking
    levelStartTime = LevelManager.startLevel();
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
      case ShapeType.oval:
        return Colors.indigo.shade300;
      case ShapeType.semicircle:
        return Colors.teal.shade300;
      case ShapeType.trapezoid:
        return Colors.amber.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Enchanted forest animated background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF1A4B5C),
                      Color(0xFF2D6B4F),
                      Color(0xFF2C5F2D),
                    ],
                  ),
                ),
                child: CustomPaint(
                  painter: EnchantedForestBackgroundPainter(animation: _backgroundAnimation.value),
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
                        colors: [Colors.green.shade400, Colors.teal.shade400],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 4), blurRadius: 8),
                      ],
                    ),
                    child: Text(
                      '🌟 Score: $score/${gameObjects.length} | Object: ${currentObjectIndex + 1}/${gameObjects.length}',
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
            Text('🌲', style: TextStyle(fontSize: 28)),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'Level 12 - Enchanted Forest Explorer!',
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
            Text('🦋', style: TextStyle(fontSize: 28)),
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
        gradient: LinearGradient(
          colors: [
            Colors.green.withOpacity(0.3),
            Colors.teal.withOpacity(0.2),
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
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white.withOpacity(0.9), Colors.green.shade50.withOpacity(0.9)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'What shape is this magical object?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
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
                        colors: [
                          Colors.white.withOpacity(0.9),
                          Colors.green.shade50.withOpacity(0.9),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.2),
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
                              colors: [Colors.green.shade300, Colors.teal.shade300],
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
              '🌿 Choose the correct shape! 🌿',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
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
                        color: isDisabled ? Colors.grey.shade600 : Colors.green.shade700,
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
      case ShapeType.hexagon:
        return 'assets/images/hexagon.png';
      case ShapeType.pentagon:
        return 'assets/images/pentagon.png';
      case ShapeType.oval:
        return 'assets/images/oval.png';
      case ShapeType.semicircle:
        return 'assets/images/semi_circle.png';
      case ShapeType.trapezoid:
        return 'assets/images/trapezoid.png';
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
            colors: [
              Colors.white,
              Colors.green.shade50,
            ],
          ),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: Colors.green.shade300, width: 4),
          boxShadow: [
            BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 12),
            BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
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