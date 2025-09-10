import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import 'core/level_manager.dart'; // Import the LevelManager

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
class EnchantedForestPainter extends CustomPainter {
  final double animation;

  EnchantedForestPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawMagicalBackground(canvas, size);
    _drawFloatingOrbs(canvas, size);
    _drawMagicalTrees(canvas, size);
    _drawShimmeringParticles(canvas, size);
    _drawRainbowArcs(canvas, size);
  }

  void _drawMagicalBackground(Canvas canvas, Size size) {
    // Create magical forest gradient
    final forestPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF2E1065), // Deep magical purple
          Color(0xFF1E3A8A), // Mystical blue
          Color(0xFF059669), // Enchanted green
          Color(0xFF064E3B), // Deep forest
        ],
        stops: [0.0, 0.3, 0.7, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), forestPaint);
  }

  void _drawFloatingOrbs(Canvas canvas, Size size) {
    final orbs = [
      {'x': size.width * 0.1, 'y': size.height * 0.2, 'size': 15.0, 'color': Colors.pink.shade300},
      {'x': size.width * 0.9, 'y': size.height * 0.3, 'size': 20.0, 'color': Colors.cyan.shade300},
      {'x': size.width * 0.2, 'y': size.height * 0.7, 'size': 12.0, 'color': Colors.yellow.shade300},
      {'x': size.width * 0.8, 'y': size.height * 0.8, 'size': 18.0, 'color': Colors.purple.shade300},
      {'x': size.width * 0.5, 'y': size.height * 0.1, 'size': 14.0, 'color': Colors.green.shade300},
    ];

    for (int i = 0; i < orbs.length; i++) {
      final orb = orbs[i];
      double animOffset = math.sin(animation * 0.8 + i * 1.2) * 15;
      double pulse = math.sin(animation * 2 + i * 0.5) * 0.3 + 0.7;

      double x = orb['x']! as double;
      double y = (orb['y']! as double) + animOffset;
      double size = (orb['size']! as double) * pulse;
      Color color = orb['color']! as Color;

      // Draw magical orb with glow
      final orbPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(0.8),
            color.withOpacity(0.6),
            color.withOpacity(0.2),
            Colors.transparent,
          ],
          stops: [0.0, 0.3, 0.7, 1.0],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: size * 1.5));

      canvas.drawCircle(Offset(x, y), size * 1.5, orbPaint);

      // Inner orb
      final innerPaint = Paint()
        ..color = color.withOpacity(0.9);
      canvas.drawCircle(Offset(x, y), size * 0.6, innerPaint);
    }
  }

  void _drawMagicalTrees(Canvas canvas, Size size) {
    final treePaint = Paint()
      ..color = Colors.green.shade800.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    // Draw silhouettes of magical trees
    for (int i = 0; i < 5; i++) {
      double x = size.width * (0.1 + i * 0.2);
      double treeHeight = size.height * 0.4 + math.sin(animation * 0.5 + i) * 20;

      // Tree trunk
      canvas.drawRect(
        Rect.fromLTWH(x - 5, size.height - treeHeight, 10, treeHeight * 0.6),
        treePaint,
      );

      // Tree crown
      canvas.drawCircle(
        Offset(x, size.height - treeHeight + 20),
        25 + math.sin(animation + i) * 5,
        treePaint,
      );
    }
  }

  void _drawShimmeringParticles(Canvas canvas, Size size) {
    final particlePaint = Paint()
      ..color = Colors.white.withOpacity(0.6);

    for (int i = 0; i < 50; i++) {
      double x = (size.width * (i * 0.02)) + math.sin(animation * 2 + i * 0.1) * 30;
      double y = (size.height * (i * 0.015 + 0.1)) + math.cos(animation * 1.5 + i * 0.2) * 25;
      double particleSize = 1 + math.sin(animation * 3 + i * 0.5) * 1;

      if (x >= 0 && x <= size.width && y >= 0 && y <= size.height) {
        canvas.drawCircle(Offset(x, y), particleSize, particlePaint);
      }
    }
  }

  void _drawRainbowArcs(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 1.2);
    final colors = [
      Colors.red.withOpacity(0.3),
      Colors.orange.withOpacity(0.3),
      Colors.yellow.withOpacity(0.3),
      Colors.green.withOpacity(0.3),
      Colors.blue.withOpacity(0.3),
      Colors.indigo.withOpacity(0.3),
      Colors.purple.withOpacity(0.3),
    ];

    for (int i = 0; i < colors.length; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8;

      double radius = size.width * 0.4 + i * 15 + math.sin(animation + i * 0.5) * 5;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi, // Start angle
        math.pi, // Sweep angle
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LevelTenPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelTenPage({
    Key? key,
    this.musicMuted = false,
    this.sfxMuted = false,
  }) : super(key: key);

  @override
  _LevelTenPageState createState() => _LevelTenPageState();
}

class _LevelTenPageState extends State<LevelTenPage>
    with TickerProviderStateMixin {

  // Game state
  List<ObjectData> gameObjects = [];
  ObjectData? currentObject;
  List<ShapeType> shapeOptions = [];
  int currentObjectIndex = 0;
  int score = 0;
  int wrongAttempts = 0;
  bool hasAnswered = false;
  DateTime? levelStartTime;

  // Audio and animations
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.lion; // Magical theme mascot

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

    // Initialize LevelManager and start level
    LevelManager.initialize();
    levelStartTime = LevelManager.startLevel();
    _playSound('level_start.wav');
  }

  void _initializeGame() {
    // Initialize game objects with ALL shapes including ovals
    gameObjects = [
      // Original Level 9 objects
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

      // New Oval objects for Level 10
      ObjectData(shapeType: ShapeType.oval, objectName: 'balloon', imagePath: 'assets/images/oval_balloon.png', displayName: 'Balloon'),
      ObjectData(shapeType: ShapeType.oval, objectName: 'mirror', imagePath: 'assets/images/oval_mirror.png', displayName: 'Mirror'),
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
      duration: Duration(seconds: 15), // Slower for magical effect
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

    // Use LevelManager sound system
    LevelManager.onCorrectAction();

    _showObjectIdentificationDialog(
      isCorrect: true,
      message: "Magical! It's a ${currentObject!.displayName}!\nIt has an ${currentObject!.shapeType.name} shape! ✨",
    );

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onWrongAnswer() {
    setState(() {
      wrongAttempts++;
      mascotState = MascotState.wrong;
    });

    // Use LevelManager sound system
    LevelManager.onWrongAction();

    _showObjectIdentificationDialog(
      isCorrect: false,
      message: "Try the magic again! 🪄\nLook closely at the shape of the ${currentObject!.displayName}!",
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
              isCorrect ? '✨ Enchanting! ✨' : '🪄 Try Again! 🪄',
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
                  Text('🌟', style: TextStyle(fontSize: 35)),
                  Text('✨', style: TextStyle(fontSize: 35)),
                  Text('🏆', style: TextStyle(fontSize: 35)),
                  Text('🎉', style: TextStyle(fontSize: 35)),
                ] : [
                  Text('🪄', style: TextStyle(fontSize: 35)),
                  Text('🔮', style: TextStyle(fontSize: 35)),
                  Text('⭐', style: TextStyle(fontSize: 35)),
                  Text('💫', style: TextStyle(fontSize: 35)),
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
                  isCorrect ? 'Next Object! ✨' : 'Got it! 🪄',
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

    // Use LevelManager celebration sounds
    LevelManager.onLevelSuccess();
    _confettiController.play();

    // Calculate level results and finish with LevelManager
    _finishLevelWithManager();
  }

  void _finishLevelWithManager() async {
    if (levelStartTime == null) return;

    // Create level result using LevelManager recognition level builder
    final result = LevelManager.buildRecognitionLevelResult(
      levelNumber: 10,
      startTime: levelStartTime!,
      attempts: wrongAttempts + score, // Total attempts
      score: score,
      maxScore: gameObjects.length,
      targetCount: gameObjects.length,
      matchedCount: score,
      isPerfect: score == gameObjects.length && wrongAttempts == 0,
    );

    // Let LevelManager handle everything - stars, rewards, unlocks, dialogs
    await LevelManager.finishLevel(context, result, showDialog: true);
  }

  void _showCompletionDialog() {
    // This method is kept but won't be called since LevelManager handles the dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          backgroundColor: Colors.purple.shade50,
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
              '🏆 LEVEL 10 COMPLETE! 🏆\nUltimate Shape Master!',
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
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  'Absolutely magical! You mastered ALL shapes including the tricky oval!\nFinal Score: $score/${gameObjects.length} 🌟\n\nYou are now a Shape Recognition Champion!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.purple.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('🏆', style: TextStyle(fontSize: 35)),
                  Text('👑', style: TextStyle(fontSize: 35)),
                  Text('🌟', style: TextStyle(fontSize: 35)),
                  Text('✨', style: TextStyle(fontSize: 35)),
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
      wrongAttempts = 0;
      hasAnswered = false;
      mascotState = MascotState.idle;
      gameObjects.shuffle();
      _setupCurrentObject();
    });

    // Restart with LevelManager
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
        return Colors.teal.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Enchanted Forest animated background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF2E1065),
                      Color(0xFF1E3A8A),
                      Color(0xFF059669),
                    ],
                  ),
                ),
                child: CustomPaint(
                  painter: EnchantedForestPainter(animation: _backgroundAnimation.value),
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
                        colors: [Colors.purple.shade400, Colors.pink.shade400],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.2), offset: Offset(0, 4), blurRadius: 8),
                      ],
                    ),
                    child: Text(
                      '🏆 Score: $score/${gameObjects.length} | Object: ${currentObjectIndex + 1}/${gameObjects.length}',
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
            colors: [Colors.purple.shade400, Colors.pink.shade400],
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
            Text('✨', style: TextStyle(fontSize: 28)),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'Level 10 - Ultimate Shape Challenge!',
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
            Text('🏆', style: TextStyle(fontSize: 28)),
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
            Colors.purple.withOpacity(0.3),
            Colors.pink.withOpacity(0.2),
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
                colors: [Colors.white.withOpacity(0.9), Colors.purple.shade50.withOpacity(0.9)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'What shape is this magical object?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade700,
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
                          Colors.purple.shade50.withOpacity(0.9),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.2),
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
            Colors.pink.shade300.withOpacity(0.8),
            Colors.purple.shade300.withOpacity(0.6),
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
              '✨ Choose the correct shape! ✨',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade700,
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
                        color: isDisabled ? Colors.grey.shade600 : Colors.purple.shade700,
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
              Colors.purple.shade50,
            ],
          ),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: Colors.purple.shade300, width: 4),
          boxShadow: [
            BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 12),
            BoxShadow(color: Colors.purple.withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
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