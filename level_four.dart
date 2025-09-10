import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import '../core/level_manager.dart'; // ✅ Import Level Manager

// Enhanced Bubble Background Painter with more colorful bubbles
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

class LevelFourPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelFourPage({
    Key? key,
    required this.musicMuted,
    required this.sfxMuted,
  }) : super(key: key);

  @override
  _LevelFourPageState createState() => _LevelFourPageState();
}

class _LevelFourPageState extends State<LevelFourPage>
    with TickerProviderStateMixin {
  late GameLevel currentLevel;
  List<ShapeData> matchedShapes = [];
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.monkey;

  // ✅ Level Manager Integration Variables
  late DateTime _levelStartTime;
  int _attempts = 0;
  bool _isPerfectScore = true;

  late AnimationController _buttonAnimController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    currentLevel = LevelGenerator.generateLevel(4);
    _confettiController = ConfettiController(duration: Duration(seconds: 3));

    // ✅ Initialize Level Manager and start tracking
    _initializeLevelManager();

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
  }

  // ✅ Initialize Level Manager
  void _initializeLevelManager() async {
    await LevelManager.initialize();
    _levelStartTime = LevelManager.startLevel();
  }

  @override
  void dispose() {
    sfxPlayer.dispose();
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sounds/$soundFile'));
    }
  }

  void _onShapeDragStarted() {
    // ✅ Use Level Manager sound system
    LevelManager.onCorrectAction();
  }

  void _onShapeMatched(ShapeData shape) {
    setState(() {
      matchedShapes.add(shape);
      mascotState = MascotState.correct;
    });

    // ✅ Use Level Manager for correct actions
    LevelManager.onCorrectAction();

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });

    if (matchedShapes.length == currentLevel.shapes.length) {
      _onLevelComplete();
    }
  }

  void _onWrongMatch(ShapeData shape) {
    setState(() {
      mascotState = MascotState.wrong;
      _attempts++; // ✅ Track attempts
      _isPerfectScore = false; // ✅ Mark as not perfect
    });

    // ✅ Use Level Manager for wrong actions
    LevelManager.onWrongAction();

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onLevelComplete() async {
    setState(() => mascotState = MascotState.celebrate);

    // ✅ Use Level Manager success sound
    LevelManager.onLevelSuccess();
    _confettiController.play();

    // ✅ Create Level Result and finish level
    final result = LevelManager.buildBasicLevelResult(
      levelNumber: 4,
      startTime: _levelStartTime,
      attempts: math.max(1, _attempts), // Ensure minimum 1 attempt
      matchedCount: matchedShapes.length,
      targetCount: currentLevel.shapes.length,
      isPerfect: _isPerfectScore && _attempts == 0,
    );

    // ✅ Let Level Manager handle completion dialog and rewards
    await LevelManager.finishLevel(context, result);
  }

  void _restartLevel() {
    setState(() {
      matchedShapes.clear();
      mascotState = MascotState.idle;
      // ✅ Reset Level Manager tracking
      _attempts = 0;
      _isPerfectScore = true;
      _levelStartTime = LevelManager.startLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Enhanced animated background with bubbles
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
                Expanded(flex: 3, child: _buildGameArea()),
                Expanded(flex: 2, child: _buildShapeTray()),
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
    return LayoutBuilder(
      builder: (context, constraints) {
        // 🔧 RESPONSIVE: Calculate sizes based on screen width
        double screenWidth = MediaQuery.of(context).size.width;
        double progressFontSize = math.min(16, screenWidth * 0.04);
        double buttonSize = math.min(48, screenWidth * 0.12);
        double horizontalPadding = math.min(12, screenWidth * 0.03);

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 8.0),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: math.min(16, screenWidth * 0.04),
                          vertical: 8,
                        ),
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
                          '⭐ Progress: ${matchedShapes.length}/${currentLevel.shapes.length}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: progressFontSize,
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
                  _buildControlButton(
                      icon: Icons.refresh,
                      onPressed: _restartLevel,
                      color: Colors.orange,
                      size: buttonSize
                  ),
                  SizedBox(width: 6),
                  _buildControlButton(
                      icon: Icons.home,
                      onPressed: () => Navigator.pop(context),
                      color: Colors.red,
                      size: buttonSize
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLevelHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 🔧 RESPONSIVE: Calculate sizes based on screen width
        double screenWidth = MediaQuery.of(context).size.width;
        double headerFontSize = math.min(20, screenWidth * 0.05);
        double emojiSize = math.min(28, screenWidth * 0.07);
        double horizontalPadding = math.min(20, screenWidth * 0.05);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 12),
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
                Text('🚀', style: TextStyle(fontSize: emojiSize)),
                SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Level 4 - Advanced Matching!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: headerFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)],
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text('🚀', style: TextStyle(fontSize: emojiSize)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
    double? size
  }) {
    // 🔧 RESPONSIVE: Use provided size or calculate from screen
    double buttonSize = size ?? math.min(48, MediaQuery.of(context).size.width * 0.12);
    double iconSize = buttonSize * 0.6;

    return AnimatedBuilder(
      animation: _buttonScaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonScaleAnimation.value,
          child: Container(
            width: buttonSize,
            height: buttonSize,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.8)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(buttonSize * 0.375), // Responsive border radius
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
                borderRadius: BorderRadius.circular(buttonSize * 0.375),
                child: Center(
                  child: Icon(icon, color: Colors.white, size: iconSize),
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
      margin: EdgeInsets.all(8), // 🔧 REDUCED from 12 to 8 (saves 8px)
      padding: EdgeInsets.all(12), // 🔧 REDUCED from 16 to 12 (saves 8px)
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), offset: Offset(0, 8), blurRadius: 16),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate available space with proper margins
          double availableWidth = constraints.maxWidth;
          double availableHeight = constraints.maxHeight;

          // Calculate optimal shape size based on number of shapes and available space
          int shapeCount = currentLevel.shapes.length;
          int columns = (shapeCount <= 4) ? 2 : ((shapeCount <= 6) ? 3 : 4);
          int rows = (shapeCount / columns).ceil();

          double shapeSize = math.min(
            (availableWidth - (columns + 1) * 16) / columns,
            (availableHeight - (rows + 1) * 16) / rows,
          );
          shapeSize = math.min(shapeSize, 100); // Maximum size limit

          return Center(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 12, // 🔧 REDUCED from 16 to 12 (saves 4px)
                runSpacing: 12, // 🔧 REDUCED from 16 to 12 (saves 4px)
                alignment: WrapAlignment.center,
                children: currentLevel.shapes.map((shape) {
                  bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);
                  return EnhancedShapeTarget(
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
    return LayoutBuilder(
      builder: (context, outerConstraints) {
        // 🔧 RESPONSIVE: Calculate sizes based on screen
        double screenWidth = MediaQuery.of(context).size.width;
        double instructionFontSize = math.min(14, screenWidth * 0.035);
        double completionFontSize = math.min(18, screenWidth * 0.045);

        return Container(
          margin: EdgeInsets.fromLTRB(8, 4, 8, 8), // 🔧 REDUCED margins from 12 to 8 (saves 8px)
          padding: EdgeInsets.all(12), // 🔧 REDUCED from 16 to 12 (saves 8px)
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
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Calculate shape size based on available space and remaining shapes
              List<ShapeData> remainingShapes = currentLevel.shapes.where((shape) {
                return !matchedShapes.any((matched) => matched.type == shape.type);
              }).toList();

              double availableWidth = constraints.maxWidth - 24; // 🔧 REDUCED from 32 to 24
              double shapeSize = remainingShapes.isEmpty
                  ? 80.0
                  : math.min((availableWidth / remainingShapes.length) - 12, 80.0); // 🔧 REDUCED from 16 to 12
              shapeSize = math.max(shapeSize, 60.0); // Minimum size

              return Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4), // 🔧 REDUCED padding
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '🎯 Drag shapes to match! 🎯',
                      style: TextStyle(
                        fontSize: instructionFontSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                      ),
                    ),
                  ),
                  SizedBox(height: 8), // 🔧 REDUCED from 12 to 8
                  Expanded(
                    child: remainingShapes.isEmpty
                        ? Center(
                      child: Text(
                        'All shapes matched! 🎉',
                        style: TextStyle(
                          fontSize: completionFontSize,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    )
                        : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: remainingShapes.map((shape) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6.0), // 🔧 REDUCED from 8 to 6
                            child: DraggableShape(
                              shapeData: shape,
                              size: shapeSize,
                              onDragStarted: _onShapeDragStarted,
                              onDragEnd: () {},
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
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

// Enhanced target widget with better colors and animations
class EnhancedShapeTarget extends StatefulWidget {
  final ShapeData targetShape;
  final double size;
  final bool isMatched;
  final void Function(ShapeData) onAccept;
  final bool Function(ShapeData)? onWillAccept;

  const EnhancedShapeTarget({
    Key? key,
    required this.targetShape,
    required this.size,
    required this.isMatched,
    required this.onAccept,
    this.onWillAccept,
  }) : super(key: key);

  @override
  _EnhancedShapeTargetState createState() => _EnhancedShapeTargetState();
}

class _EnhancedShapeTargetState extends State<EnhancedShapeTarget>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();
    _shimmerAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_shimmerController);
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  Map<String, Map<String, dynamic>> get _shapeStyle => {
    'circle': {
      'colors': [Color(0xFFFF6B9D), Color(0xFFFF8E9B)],
      'imagePath': 'assets/images/circle.png',
    },
    'square': {
      'colors': [Color(0xFF4ECDC4), Color(0xFF44A08D)],
      'imagePath': 'assets/images/square.png',
    },
    'triangle': {
      'colors': [Color(0xFF45B7D1), Color(0xFF96CEB4)],
      'imagePath': 'assets/images/triangle.png',
    },
    'star': {
      'colors': [Color(0xFFFFA726), Color(0xFFFFCC02)],
      'imagePath': 'assets/images/star.png',
    },
    'heart': {
      'colors': [Color(0xFFFF6B9D), Color(0xFFF093FB)],
      'imagePath': 'assets/images/heart.png',
    },
    'diamond': {
      'colors': [Color(0xFFB19CD9), Color(0xFFFFB7FF)],
      'imagePath': 'assets/images/diamond.png',
    },
    'rectangle': {
      'colors': [Color(0xFF66BB6A), Color(0xFF4CAF50)],
      'imagePath': 'assets/images/rectangle.png',
    },
    'pentagon': {
      'colors': [Color(0xFFFF7043), Color(0xFFFF5722)],
      'imagePath': 'assets/images/pentagon.png',
    },
  };

  @override
  Widget build(BuildContext context) {
    final type = widget.targetShape.type.name.toLowerCase();
    final style = _shapeStyle[type] ?? _shapeStyle['circle']!;

    return DragTarget<ShapeData>(
      onWillAccept: (data) => widget.onWillAccept?.call(data!) ?? true,
      onAccept: (data) => widget.onAccept(data),
      builder: (context, candidateData, rejectedData) {
        return AnimatedBuilder(
          animation: _shimmerAnimation,
          builder: (context, child) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: widget.size,
              height: widget.size,
              padding: EdgeInsets.all(6), // 🔧 REDUCED from 8 to 6 (saves 4px)
              decoration: BoxDecoration(
                gradient: widget.isMatched
                    ? LinearGradient(
                  colors: [Colors.green.shade400, Colors.green.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: List<Color>.from(style['colors']),
                ),
                borderRadius: BorderRadius.circular(16), // 🔧 REDUCED from 20 to 16
                border: Border.all(
                  color: Colors.white,
                  width: 2, // 🔧 REDUCED from 3 to 2 (saves 2px)
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    offset: Offset(0, 3), // 🔧 REDUCED from 4 to 3
                    blurRadius: 10, // 🔧 REDUCED from 12 to 10
                  ),
                  if (!widget.isMatched)
                    BoxShadow(
                      color: Colors.white.withOpacity(0.4 + _shimmerAnimation.value * 0.3),
                      offset: Offset(-2, -2),
                      blurRadius: 6,
                    ),
                ],
              ),
              child: Stack(
                children: [
                  // Background overlay for better contrast
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10), // 🔧 REDUCED from 12 to 10
                    ),
                  ),

                  // Content
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Shape image with pulsing animation
                        Expanded(
                          flex: 3,
                          child: AnimatedBuilder(
                            animation: _shimmerAnimation,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: 1.0 + (_shimmerAnimation.value * 0.1),
                                child: Container(
                                  padding: EdgeInsets.all(2), // 🔧 REDUCED from 4 to 2
                                  child: Image.asset(
                                    style['imagePath'],
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.help_outline,
                                        size: widget.size * 0.4,
                                        color: Colors.white,
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        // Shape name
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: EdgeInsets.only(top: 2), // 🔧 REDUCED from 4 to 2
                            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1), // 🔧 REDUCED padding
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(6), // 🔧 REDUCED from 8 to 6
                            ),
                            child: Text(
                              widget.targetShape.type.name.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.indigo.shade700,
                                fontWeight: FontWeight.bold,
                                fontSize: math.max(8, widget.size * 0.06),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Success overlay with celebration animation
                  if (widget.isMatched)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(14), // 🔧 REDUCED from 16 to 14
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AnimatedBuilder(
                                animation: _shimmerAnimation,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: 1.0 + (math.sin(_shimmerAnimation.value * 2 * math.pi) * 0.2),
                                    child: Container(
                                      padding: EdgeInsets.all(4), // 🔧 REDUCED from 6 to 4
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.green.withOpacity(0.4),
                                            blurRadius: 6, // 🔧 REDUCED from 8 to 6
                                            spreadRadius: 1, // 🔧 REDUCED from 2 to 1
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.check_circle,
                                        color: Colors.green.shade600,
                                        size: widget.size * 0.2,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 2), // 🔧 REDUCED from 4 to 2
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1), // 🔧 REDUCED padding
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4), // 🔧 REDUCED from 6 to 4
                                ),
                                child: Text(
                                  'MATCHED!',
                                  style: TextStyle(
                                    color: Colors.green.shade700,
                                    fontWeight: FontWeight.bold,
                                    fontSize: math.max(6, widget.size * 0.05),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// Enhanced Draggable Shape with better animations and effects
class DraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final double size;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnd;

  const DraggableShape({
    Key? key,
    required this.shapeData,
    required this.size,
    required this.onDragStarted,
    required this.onDragEnd,
  }) : super(key: key);

  @override
  _DraggableShapeState createState() => _DraggableShapeState();
}

class _DraggableShapeState extends State<DraggableShape>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    )
      ..repeat(reverse: true);
    _bounceAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  Map<String, Map<String, dynamic>> get _shapeStyle =>
      {
        'circle': {
          'colors': [Color(0xFFFF6B9D), Color(0xFFFF8E9B)],
          'imagePath': 'assets/images/circle.png',
        },
        'square': {
          'colors': [Color(0xFF4ECDC4), Color(0xFF44A08D)],
          'imagePath': 'assets/images/square.png',
        },
        'triangle': {
          'colors': [Color(0xFF45B7D1), Color(0xFF96CEB4)],
          'imagePath': 'assets/images/triangle.png',
        },
        'star': {
          'colors': [Color(0xFFFFA726), Color(0xFFFFCC02)],
          'imagePath': 'assets/images/star.png',
        },
        'heart': {
          'colors': [Color(0xFFFF6B9D), Color(0xFFF093FB)],
          'imagePath': 'assets/images/heart.png',
        },
        'diamond': {
          'colors': [Color(0xFFB19CD9), Color(0xFFFFB7FF)],
          'imagePath': 'assets/images/diamond.png',
        },
        'rectangle': {
          'colors': [Color(0xFF66BB6A), Color(0xFF4CAF50)],
          'imagePath': 'assets/images/rectangle.png',
        },
        'pentagon': {
          'colors': [Color(0xFFFF7043), Color(0xFFFF5722)],
          'imagePath': 'assets/images/pentagon.png',
        },
      };

  @override
  Widget build(BuildContext context) {
    final type = widget.shapeData.type.name.toLowerCase();
    final style = _shapeStyle[type] ?? _shapeStyle['circle']!;

    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _isDragging ? 1.1 : _bounceAnimation.value,
          child: Draggable<ShapeData>(
            data: widget.shapeData,
            onDragStarted: () {
              setState(() => _isDragging = true);
              widget.onDragStarted();
            },
            onDragEnd: (details) {
              setState(() => _isDragging = false);
              widget.onDragEnd();
            },
            feedback: Material(
              color: Colors.transparent,
              child: Transform.scale(
                scale: 1.2,
                child: _buildShapeWidget(style, isFloating: true),
              ),
            ),
            childWhenDragging: Opacity(
              opacity: 0.3,
              child: _buildShapeWidget(style),
            ),
            child: _buildShapeWidget(style),
          ),
        );
      },
    );
  }

  Widget _buildShapeWidget(Map<String, dynamic> style,
      {bool isFloating = false}) {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: List<Color>.from(style['colors']),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12), // 🔧 REDUCED from 16 to 12
        border: Border.all(
          color: Colors.white,
          width: isFloating ? 3 : 2, // 🔧 REDUCED border widths
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isFloating ? 0.4 : 0.2),
            offset: Offset(0, isFloating ? 6 : 3), // 🔧 REDUCED shadow offsets
            blurRadius: isFloating ? 16 : 10, // 🔧 REDUCED blur radius
          ),
          if (isFloating)
            BoxShadow(
              color: Colors.white.withOpacity(0.5),
              offset: Offset(-2, -2),
              blurRadius: 6, // 🔧 REDUCED from 8 to 6
            ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(6), // 🔧 REDUCED from 8 to 6
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              flex: 3,
              child: Image.asset(
                style['imagePath'],
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.help_outline,
                    size: widget.size * 0.4,
                    color: Colors.white,
                  );
                },
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                margin: EdgeInsets.only(top: 1),
                // 🔧 REDUCED from 2 to 1
                padding: EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                // 🔧 REDUCED padding
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(
                      4), // 🔧 REDUCED from 6 to 4
                ),
                child: Text(
                  widget.shapeData.type.name.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.indigo.shade700,
                    fontWeight: FontWeight.bold,
                    fontSize: math.max(6, widget.size * 0.06),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}