import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import 'core/level_manager.dart'; // 🌟 UNIVERSAL LEVEL MANAGER IMPORT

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

// Enhanced Jungle Background Painter with tropical elements
class JunglePainter extends CustomPainter {
  final double animation;

  JunglePainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawJungleBackground(canvas, size);
    _drawTropicalVines(canvas, size);
    _drawFlutteringButterflies(canvas, size);
    _drawJunglePlants(canvas, size);
    _drawSunRays(canvas, size);
    _drawTropicalFlowers(canvas, size);
    _drawFloatingParticles(canvas, size);
  }

  void _drawJungleBackground(Canvas canvas, Size size) {
    // Create tropical jungle gradient
    final junglePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF87CEEB), // Sky blue
          Color(0xFF98FB98), // Pale green
          Color(0xFF228B22), // Forest green
          Color(0xFF006400), // Dark green
          Color(0xFF013220), // Deep jungle
        ],
        stops: [0.0, 0.2, 0.5, 0.8, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), junglePaint);
  }

  void _drawTropicalVines(Canvas canvas, Size size) {
    final vinePaint = Paint()
      ..color = Colors.green.shade700.withOpacity(0.6)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    // Draw hanging vines
    for (int i = 0; i < 6; i++) {
      double x = size.width * (0.1 + i * 0.15);
      double vineLength = size.height * 0.8 + math.sin(animation * 0.5 + i) * 40;

      Path vinePath = Path();
      vinePath.moveTo(x, 0);

      // Create wavy vine effect
      for (double y = 0; y < vineLength; y += 20) {
        double waveX = x + math.sin(animation * 2 + y * 0.02 + i) * 15;
        vinePath.lineTo(waveX, y);
      }

      canvas.drawPath(vinePath, vinePaint);

      // Draw leaves on vines
      for (double y = 30; y < vineLength; y += 50) {
        double leafX = x + math.sin(animation * 2 + y * 0.02 + i) * 15;
        _drawLeaf(canvas, Offset(leafX, y), 12 + math.sin(animation + i) * 3);
      }
    }
  }

  void _drawLeaf(Canvas canvas, Offset position, double size) {
    final leafPaint = Paint()
      ..color = Colors.green.shade600.withOpacity(0.8);

    Path leafPath = Path();
    leafPath.moveTo(position.dx, position.dy - size);
    leafPath.quadraticBezierTo(
        position.dx + size * 0.7, position.dy - size * 0.5,
        position.dx + size * 0.5, position.dy
    );
    leafPath.quadraticBezierTo(
        position.dx, position.dy + size * 0.3,
        position.dx - size * 0.5, position.dy
    );
    leafPath.quadraticBezierTo(
        position.dx - size * 0.7, position.dy - size * 0.5,
        position.dx, position.dy - size
    );

    canvas.drawPath(leafPath, leafPaint);
  }

  void _drawFlutteringButterflies(Canvas canvas, Size size) {
    final butterflies = [
      {'x': size.width * 0.2, 'y': size.height * 0.3, 'color': Colors.orange.shade400},
      {'x': size.width * 0.7, 'y': size.height * 0.2, 'color': Colors.purple.shade400},
      {'x': size.width * 0.4, 'y': size.height * 0.6, 'color': Colors.yellow.shade400},
      {'x': size.width * 0.8, 'y': size.height * 0.7, 'color': Colors.pink.shade400},
    ];

    for (int i = 0; i < butterflies.length; i++) {
      final butterfly = butterflies[i];
      double animOffset = math.sin(animation * 3 + i * 1.5) * 25;
      double wingFlap = math.sin(animation * 6 + i * 0.8) * 0.3 + 0.7;

      double x = (butterfly['x']! as double) + animOffset;
      double y = (butterfly['y']! as double) + math.cos(animation * 2 + i) * 15;
      Color color = butterfly['color']! as Color;

      _drawButterfly(canvas, Offset(x, y), color, wingFlap);
    }
  }

  void _drawButterfly(Canvas canvas, Offset position, Color color, double wingFlap) {
    final butterflyPaint = Paint()
      ..color = color.withOpacity(0.8);

    // Butterfly body
    canvas.drawRect(
        Rect.fromCenter(center: position, width: 2, height: 12),
        Paint()..color = Colors.brown.shade800
    );

    // Wings
    double wingSize = 8 * wingFlap;

    // Upper wings
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(position.dx - 6, position.dy - 4),
        width: wingSize,
        height: wingSize * 1.2,
      ),
      butterflyPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(position.dx + 6, position.dy - 4),
        width: wingSize,
        height: wingSize * 1.2,
      ),
      butterflyPaint,
    );

    // Lower wings
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(position.dx - 4, position.dy + 3),
        width: wingSize * 0.7,
        height: wingSize * 0.8,
      ),
      butterflyPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(position.dx + 4, position.dy + 3),
        width: wingSize * 0.7,
        height: wingSize * 0.8,
      ),
      butterflyPaint,
    );
  }

  void _drawJunglePlants(Canvas canvas, Size size) {
    final plantPaint = Paint()
      ..color = Colors.green.shade600.withOpacity(0.4);

    // Draw jungle plants at the bottom
    for (int i = 0; i < 8; i++) {
      double x = size.width * (i * 0.12 + 0.05);
      double plantHeight = size.height * 0.3 + math.sin(animation * 0.8 + i) * 30;

      // Plant stem
      canvas.drawRect(
        Rect.fromLTWH(x - 2, size.height - plantHeight, 4, plantHeight),
        plantPaint,
      );

      // Large tropical leaves
      for (int j = 0; j < 3; j++) {
        double leafY = size.height - plantHeight + j * (plantHeight / 3);
        double leafSize = 20 + math.sin(animation + i + j) * 5;
        _drawTropicalLeaf(canvas, Offset(x, leafY), leafSize, i % 2 == 0);
      }
    }
  }

  void _drawTropicalLeaf(Canvas canvas, Offset position, double size, bool faceLeft) {
    final leafPaint = Paint()
      ..color = Colors.green.shade500.withOpacity(0.7);

    Path leafPath = Path();
    double direction = faceLeft ? -1 : 1;

    leafPath.moveTo(position.dx, position.dy);
    leafPath.quadraticBezierTo(
        position.dx + direction * size * 0.8, position.dy - size * 0.3,
        position.dx + direction * size, position.dy - size * 0.6
    );
    leafPath.quadraticBezierTo(
        position.dx + direction * size * 0.6, position.dy - size * 0.8,
        position.dx + direction * size * 0.2, position.dy - size
    );
    leafPath.quadraticBezierTo(
        position.dx - direction * size * 0.2, position.dy - size * 0.6,
        position.dx, position.dy
    );

    canvas.drawPath(leafPath, leafPaint);
  }

  void _drawSunRays(Canvas canvas, Size size) {
    final sunPaint = Paint()
      ..color = Colors.yellow.shade300.withOpacity(0.3)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    Offset sunCenter = Offset(size.width * 0.85, size.height * 0.15);

    // Draw animated sun rays
    for (int i = 0; i < 12; i++) {
      double angle = (i * math.pi / 6) + animation * 0.5;
      double rayLength = 40 + math.sin(animation * 2 + i * 0.3) * 10;

      Offset start = Offset(
        sunCenter.dx + math.cos(angle) * 25,
        sunCenter.dy + math.sin(angle) * 25,
      );
      Offset end = Offset(
        sunCenter.dx + math.cos(angle) * rayLength,
        sunCenter.dy + math.sin(angle) * rayLength,
      );

      canvas.drawLine(start, end, sunPaint);
    }

    // Draw sun
    canvas.drawCircle(
      sunCenter,
      20,
      Paint()..color = Colors.yellow.shade400.withOpacity(0.8),
    );
  }

  void _drawTropicalFlowers(Canvas canvas, Size size) {
    final flowers = [
      {'x': size.width * 0.1, 'y': size.height * 0.8, 'color': Colors.red.shade400},
      {'x': size.width * 0.3, 'y': size.height * 0.9, 'color': Colors.orange.shade400},
      {'x': size.width * 0.6, 'y': size.height * 0.85, 'color': Colors.pink.shade400},
      {'x': size.width * 0.9, 'y': size.height * 0.9, 'color': Colors.purple.shade400},
    ];

    for (int i = 0; i < flowers.length; i++) {
      final flower = flowers[i];
      double x = flower['x']! as double;
      double y = flower['y']! as double;
      Color color = flower['color']! as Color;
      double bloom = math.sin(animation + i) * 0.2 + 0.8;

      _drawTropicalFlower(canvas, Offset(x, y), color, bloom);
    }
  }

  void _drawTropicalFlower(Canvas canvas, Offset position, Color color, double bloom) {
    final flowerPaint = Paint()..color = color.withOpacity(0.8);

    // Flower petals
    for (int i = 0; i < 6; i++) {
      double angle = (i * math.pi / 3);
      double petalSize = 8 * bloom;

      Offset petalCenter = Offset(
        position.dx + math.cos(angle) * petalSize * 0.5,
        position.dy + math.sin(angle) * petalSize * 0.5,
      );

      canvas.drawCircle(petalCenter, petalSize, flowerPaint);
    }

    // Flower center
    canvas.drawCircle(
      position,
      4 * bloom,
      Paint()..color = Colors.yellow.shade600,
    );
  }

  void _drawFloatingParticles(Canvas canvas, Size size) {
    final particlePaint = Paint()..color = Colors.white.withOpacity(0.6);

    for (int i = 0; i < 15; i++) {
      double x = (size.width * (i * 0.07 + 0.1)) + math.sin(animation * 1.5 + i) * 30;
      double y = (size.height * 0.5) + math.cos(animation * 2 + i * 0.5) * 100;
      double particleSize = 2 + math.sin(animation * 3 + i) * 1;

      canvas.drawCircle(Offset(x, y), particleSize, particlePaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LevelElevenPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelElevenPage({
    Key? key,
    this.musicMuted = false,
    this.sfxMuted = false,
  }) : super(key: key);

  @override
  _LevelElevenPageState createState() => _LevelElevenPageState();
}

class _LevelElevenPageState extends State<LevelElevenPage>
    with TickerProviderStateMixin {

  // 🎮 LEVEL MANAGER INTEGRATION
  late DateTime levelStartTime;
  int attempts = 0;
  int correctAnswers = 0;
  int totalQuestions = 0;

  // Game state
  List<ObjectData> gameObjects = [];
  ObjectData? currentObject;
  List<ShapeType> shapeOptions = [];
  int currentObjectIndex = 0;
  int score = 0;
  bool hasAnswered = false;

  // Audio and animations
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.bunny; // Jungle theme mascot

  // Animation controllers
  late AnimationController _buttonAnimController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _objectController;
  late Animation<double> _objectAnimation;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeGame();

    // 🌟 LEVEL MANAGER: Initialize and start level
    _initializeLevelManager();
  }

  // 🎯 LEVEL MANAGER: Initialize the level management system
  Future<void> _initializeLevelManager() async {
    await LevelManager.initialize();
    levelStartTime = LevelManager.startLevel();
    print('🦁 Level 11 started with Level Manager!');
  }

  void _initializeGame() {
    // Initialize game objects with ALL shapes including semicircles
    gameObjects = [
      // Previous level objects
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
      ObjectData(shapeType: ShapeType.oval, objectName: 'balloon', imagePath: 'assets/images/oval_balloon.png', displayName: 'Balloon'),
      ObjectData(shapeType: ShapeType.oval, objectName: 'mirror', imagePath: 'assets/images/oval_mirror.png', displayName: 'Mirror'),
      ObjectData(shapeType: ShapeType.pentagon, objectName: 'scene', imagePath: 'assets/images/pentagon_scene.png', displayName: 'Scene'),
      ObjectData(shapeType: ShapeType.pentagon, objectName: 'scenery', imagePath: 'assets/images/pentagon_scenery.png', displayName: 'Scenery'),

      // New Level 11 semicircle objects
      ObjectData(shapeType: ShapeType.semicircle, objectName: 'fan', imagePath: 'assets/images/semi_circle_fan.png', displayName: 'Fan'),
      ObjectData(shapeType: ShapeType.semicircle, objectName: 'rainbow', imagePath: 'assets/images/semi_circle_rainbow.png', displayName: 'Rainbow'),
    ];

    // Shuffle the objects for variety
    gameObjects.shuffle();
    totalQuestions = gameObjects.length;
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
      duration: Duration(seconds: 12), // Jungle rhythm timing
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

    _shakeController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: -5.0, end: 5.0).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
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
    _shakeController.dispose();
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
      correctAnswers++;
      mascotState = MascotState.correct;
    });

    // 🎯 LEVEL MANAGER: Track correct action
    LevelManager.onCorrectAction();

    _playSound('correct.mp3');

    _showObjectIdentificationDialog(
      isCorrect: true,
      message: "Roaaaar! Perfect! It's a ${currentObject!.displayName}!\nIt has a ${currentObject!.shapeType.name} shape! 🦁",
    );

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onWrongAnswer() {
    setState(() {
      mascotState = MascotState.wrong;
    });

    // 🎯 LEVEL MANAGER: Track wrong action
    LevelManager.onWrongAction();

    _playSound('wrong.mp3');
    _shakeController.forward().then((_) => _shakeController.reset());

    _showObjectIdentificationDialog(
      isCorrect: false,
      message: "Swing again through the jungle! 🐒\nLook closely at the shape of the ${currentObject!.displayName}!",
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
              isCorrect ? '🦁 Jungle King! 🦁' : '🐒 Try Again! 🐒',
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
                  Text('🦁', style: TextStyle(fontSize: 35)),
                  Text('🌿', style: TextStyle(fontSize: 35)),
                  Text('🏆', style: TextStyle(fontSize: 35)),
                  Text('🎉', style: TextStyle(fontSize: 35)),
                ] : [
                  Text('🐒', style: TextStyle(fontSize: 35)),
                  Text('🦜', style: TextStyle(fontSize: 35)),
                  Text('🌺', style: TextStyle(fontSize: 35)),
                  Text('🌴', style: TextStyle(fontSize: 35)),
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
                  isCorrect ? 'Next Object! 🌿' : 'Got it! 💪',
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

  // 🎯 LEVEL MANAGER: Complete level with full integration
  Future<void> _onLevelComplete() async {
    setState(() => mascotState = MascotState.celebrate);

    // 🎯 LEVEL MANAGER: Trigger success sounds
    LevelManager.onLevelSuccess();

    _confettiController.play();

    // 🌟 LEVEL MANAGER: Build recognition level result and finish level
    final levelResult = LevelManager.buildRecognitionLevelResult(
      levelNumber: 11,
      startTime: levelStartTime,
      attempts: attempts,
      score: correctAnswers,
      maxScore: totalQuestions,
      targetCount: totalQuestions,
      matchedCount: correctAnswers,
      isPerfect: correctAnswers == totalQuestions && attempts == totalQuestions,
    );

    // 🎆 LEVEL MANAGER: Let the level manager handle completion dialog and rewards
    await LevelManager.finishLevel(context, levelResult, showDialog: true);
  }

  void _restartLevel() {
    setState(() {
      currentObjectIndex = 0;
      score = 0;
      correctAnswers = 0;
      attempts = 0;
      hasAnswered = false;
      mascotState = MascotState.idle;
      gameObjects.shuffle();
      _setupCurrentObject();
    });

    // 🎯 LEVEL MANAGER: Restart level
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
        return Colors.yellow.shade500;
      case ShapeType.rectangle:
        return Colors.purple.shade400;
      case ShapeType.heart:
        return Colors.pink.shade400;
      case ShapeType.diamond:
        return Colors.cyan.shade400;
      case ShapeType.hexagon:
        return Colors.orange.shade400;
      case ShapeType.pentagon:
        return Colors.lime.shade400;
      case ShapeType.oval:
        return Colors.teal.shade400;
      case ShapeType.semicircle:
        return Colors.indigo.shade400;
      default:
        return Colors.grey.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Enhanced Jungle animated background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF87CEEB),
                      Color(0xFF98FB98),
                      Color(0xFF228B22),
                    ],
                  ),
                ),
                child: CustomPaint(
                  painter: JunglePainter(animation: _backgroundAnimation.value),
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
                Expanded(flex: 2, child: _buildEnhancedShapeOptions()),
              ],
            ),
          ),
          _buildEnhancedMascot(),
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
            flex: 3,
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // 🌟 LEVEL MANAGER: Display current stars
                        LevelManager.buildLevelStarDisplay(11, size: 16),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            '🏆 Score: $score/$totalQuestions | Object: ${currentObjectIndex + 1}/$totalQuestions',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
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
          SizedBox(width: 8),
          Row(
            children: [
              _buildControlButton(icon: Icons.refresh, onPressed: _restartLevel, color: Colors.orange),
              SizedBox(width: 6),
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
            Text('🦁', style: TextStyle(fontSize: 28)),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'Level 11 - Jungle Safari Adventure!',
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
            Text('🌿', style: TextStyle(fontSize: 28)),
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
                  child: Icon(icon, color: Colors.white, size: 24),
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

    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_shakeAnimation.value, 0),
          child: Container(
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
                    'What shape is this jungle treasure?',
                    style: TextStyle(
                      fontSize: 16,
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
                                    fontSize: 18,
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
          ),
        );
      },
    );
  }

  // 🌟 ENHANCED SHAPE OPTIONS WITH PERFECT LAYOUT FIX
  Widget _buildEnhancedShapeOptions() {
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
              '🦁 Choose the correct shape! 🌿',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
          ),
          SizedBox(height: 12),
          // 🎯 PERFECT FIX: Use LayoutBuilder to ensure all 3 options are visible
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                double buttonWidth = (constraints.maxWidth - 32) / 3; // Account for spacing
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: shapeOptions.asMap().entries.map((entry) {
                      int index = entry.key;
                      ShapeType shapeType = entry.value;
                      return Container(
                        width: buttonWidth,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        child: _buildShapeOptionButton(shapeType, index),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShapeOptionButton(ShapeType shapeType, int index) {
    Color shapeColor = _getShapeColor(shapeType);
    bool isDisabled = hasAnswered;

    return GestureDetector(
      onTap: isDisabled ? null : () => _onShapeSelected(shapeType),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(8),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            // Fixed height container for image
            Container(
              height: 45,
              child: Image.asset(
                _getShapeImagePath(shapeType),
                fit: BoxFit.contain,
                color: isDisabled ? Colors.grey.shade600 : Colors.white,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.help_outline,
                    color: isDisabled ? Colors.grey.shade600 : Colors.white,
                    size: 30,
                  );
                },
              ),
            ),
            SizedBox(height: 6),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 3),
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
                  fontSize: 9,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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
      case ShapeType.hexagon:
        return 'assets/images/hexagon.png';
      case ShapeType.pentagon:
        return 'assets/images/pentagon.png';
      case ShapeType.oval:
        return 'assets/images/oval.png';
      case ShapeType.semicircle:
        return 'assets/images/semi_circle.png';
      default:
        return 'assets/images/circle.png';
    }
  }

  // 🌟 ENHANCED TALKING TOM STYLE MASCOT WITH LEVEL MANAGER
  Widget _buildEnhancedMascot() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: GestureDetector(
        onTap: () {
          // 🎯 Show mascot interaction
          setState(() {
            mascotState = MascotState.celebrate;
          });
          _playSound('mascot_interact.mp3');
          Future.delayed(Duration(milliseconds: 1500), () {
            if (mounted) setState(() => mascotState = MascotState.idle);
          });
        },
        child: Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.9),
                Colors.green.shade50.withOpacity(0.8),
                Colors.transparent,
              ],
            ),
            borderRadius: BorderRadius.circular(55),
            border: Border.all(color: Colors.green.shade300, width: 4),
            boxShadow: [
              BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 12),
              BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 🌟 LEVEL MANAGER: Enhanced Talking Tom style mascot display
              LevelManager.buildEnhancedMascotDisplay(
                size: 90,
                showAccessories: true,
                showBackground: false,
                isInteractive: true,
              ),

              // Overlay traditional mascot for animation states
              if (mascotState != MascotState.idle)
                AnimatedMascot(
                    mascotType: currentMascot,
                    state: mascotState,
                    size: 70
                ),
            ],
          ),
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
          Colors.teal,
          Colors.lime,
        ],
        numberOfParticles: 50,
        gravity: 0.3,
        emissionFrequency: 0.02,
      ),
    );
  }
}