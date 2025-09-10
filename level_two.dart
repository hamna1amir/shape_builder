import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import 'core/level_manager.dart'; // Updated import
import 'star.dart';

class LevelTwoPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelTwoPage({
    Key? key,
    required this.musicMuted,
    required this.sfxMuted,
  }) : super(key: key);

  @override
  _LevelTwoPageState createState() => _LevelTwoPageState();
}

class _LevelTwoPageState extends State<LevelTwoPage>
    with TickerProviderStateMixin {
  late GameLevel currentLevel;
  List<ShapeData> matchedShapes = [];
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.panda;

  // Performance tracking
  late DateTime _startTime;
  int _attempts = 0;
  int _wrongAttempts = 0;
  int _score = 0;
  final int _maxScore = 100;
  final int _currentLevelNumber = 2;

  // Animation controllers for UI elements
  late AnimationController _buttonAnimController;
  late AnimationController _backgroundAnimController;
  late Animation<double> _buttonScaleAnimation;
  late Animation<double> _backgroundAnimation;

  // Colorful box colors for different shape types
  final Map<ShapeType, List<Color>> _shapeColors = {
    ShapeType.circle: [Colors.red.shade300, Colors.red.shade500],
    ShapeType.square: [Colors.blue.shade300, Colors.blue.shade500],
    ShapeType.triangle: [Colors.green.shade300, Colors.green.shade500],
    ShapeType.star: [Colors.yellow.shade300, Colors.orange.shade500],
    ShapeType.heart: [Colors.pink.shade300, Colors.pink.shade500],
    ShapeType.diamond: [Colors.purple.shade300, Colors.purple.shade500],
  };

  @override
  void initState() {
    super.initState();
    _initializeGame();

    // Initialize LevelManager instead of AccessoriesSystem
    LevelManager.initialize();

    // Map MascotCharacter to MascotType using LevelManager
    currentMascot = _mapMascotCharacterToType(LevelManager.currentMascot);
  }

  // Helper method to map MascotCharacter to MascotType
  MascotType _mapMascotCharacterToType(MascotCharacter mascotCharacter) {
    switch (mascotCharacter.id) {
      case 'buddy':
        return MascotType.panda; // Using panda as the bear equivalent
      case 'leo':
        return MascotType.lion;
      case 'bella':
        return MascotType.bunny;
      case 'max':
        return MascotType.monkey;
      case 'stella':
        return MascotType.panda; // Fallback to panda for star
      case 'cosmic':
        return MascotType.panda; // Fallback to panda for cat
      case 'rainbow':
        return MascotType.panda; // Fallback to panda for dragon
      default:
        return MascotType.panda; // fallback
    }
  }

  void _initializeGame() {
    currentLevel = LevelGenerator.generateLevel(2);
    _startTime = LevelManager.startLevel(); // Use LevelManager method
    _attempts = 0;
    _wrongAttempts = 0;
    _score = 0;

    _confettiController = ConfettiController(duration: Duration(seconds: 3));

    _buttonAnimController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonAnimController, curve: Curves.easeInOut),
    );

    // Background animation controller
    _backgroundAnimController = AnimationController(
      duration: Duration(seconds: 12),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _backgroundAnimController, curve: Curves.linear),
    );

    // LevelManager automatically plays level start sound
  }

  @override
  void dispose() {
    sfxPlayer.dispose();
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundAnimController.dispose();
    super.dispose();
  }

  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sound/$soundFile'));
    }
  }

  void _onShapeDragStarted() {
    LevelManager.onCorrectAction(); // Use LevelManager for sounds
    setState(() {
      _attempts++;
    });
  }

  void _onShapeMatched(ShapeData shape) {
    setState(() {
      matchedShapes.add(shape);
      mascotState = MascotState.correct;
      // Calculate score: base points + bonus for fewer attempts
      _score += 25 - (_wrongAttempts * 2);
    });

    LevelManager.onCorrectAction(); // Use LevelManager sound

    // Reset mascot state after animation
    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
        });
      }
    });

    // Check if level complete
    if (matchedShapes.length == currentLevel.shapes.length) {
      _onLevelComplete();
    }
  }

  void _onWrongMatch(ShapeData shape) {
    setState(() {
      mascotState = MascotState.wrong;
      _wrongAttempts++;
    });

    LevelManager.onWrongAction(); // Use LevelManager sound

    // Reset mascot state after animation
    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
        });
      }
    });
  }

  void _onLevelComplete() {
    setState(() {
      mascotState = MascotState.celebrate;
    });

    LevelManager.onLevelSuccess(); // Use LevelManager sound
    _confettiController.play();

    // Complete level using LevelManager
    _completeLevel();
  }

  Future<void> _completeLevel() async {
    final isPerfect = _wrongAttempts == 0;

    // Create LevelResult using LevelManager's helper method
    final result = LevelManager.buildBasicLevelResult(
      levelNumber: _currentLevelNumber,
      startTime: _startTime,
      attempts: _attempts,
      matchedCount: matchedShapes.length,
      targetCount: currentLevel.shapes.length,
      isPerfect: isPerfect,
    );

    // Let LevelManager handle everything - star calculation, saving, rewards, dialog
    await LevelManager.finishLevel(context, result);
  }

  void _restartLevel() {
    setState(() {
      matchedShapes.clear();
      mascotState = MascotState.idle;
      _startTime = LevelManager.startLevel(); // Use LevelManager
      _attempts = 0;
      _wrongAttempts = 0;
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.orange.shade200,
                  Colors.pink.shade200,
                  Colors.purple.shade200,
                  Colors.red.shade200,
                ],
              ),
            ),
            child: CustomPaint(
              painter: ToddlerBackgroundPainter(animation: _backgroundAnimation.value),
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Responsive layout adjustments
                    bool isSmallScreen = constraints.maxHeight < 600;
                    double topPadding = isSmallScreen ? 8 : 16;

                    return Stack(
                      children: [
                        Column(
                          children: [
                            // Top controls
                            Padding(
                              padding: EdgeInsets.only(top: topPadding),
                              child: _buildTopControls(),
                            ),

                            // Level title - responsive sizing
                            _buildLevelTitle(constraints),

                            // Game area - responsive flex
                            Expanded(
                              flex: isSmallScreen ? 2 : 3,
                              child: _buildGameArea(),
                            ),

                            // Shape tray - responsive flex
                            Expanded(
                              flex: 2,
                              child: _buildShapeTray(),
                            ),
                          ],
                        ),

                        // Mascot - responsive positioning
                        _buildMascot(constraints),

                        // Current mascot display
                        _buildCurrentMascotDisplay(),

                        // Confetti
                        Align(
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
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLevelTitle(BoxConstraints constraints) {
    double titleFontSize = math.min(26, constraints.maxWidth * 0.06);

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: math.max(12, constraints.maxWidth * 0.03),
        vertical: constraints.maxHeight < 600 ? 8 : 16,
      ),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.shade400,
            Colors.pink.shade400,
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Text(
        '🎨 Level 2 - Match 4 Shapes! 🎨',
        style: TextStyle(
          fontSize: titleFontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: [
            Shadow(
              offset: Offset(2, 2),
              blurRadius: 4,
              color: Colors.black26,
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTopControls() {
    return LayoutBuilder(
      builder: (context, constraints) {
        double fontSize = math.min(18, constraints.maxWidth * 0.04);

        return Container(
          margin: EdgeInsets.symmetric(horizontal: 12),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.orange.shade300, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  '📊 Progress: ${matchedShapes.length}/${currentLevel.shapes.length}',
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade700,
                  ),
                ),
              ),
              Row(
                children: [
                  _buildControlButton(
                    icon: Icons.refresh,
                    onPressed: _restartLevel,
                    color: Colors.orange.shade400,
                  ),
                  SizedBox(width: 8),
                  _buildControlButton(
                    icon: Icons.home,
                    onPressed: () => Navigator.pop(context),
                    color: Colors.red.shade400,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return AnimatedBuilder(
      animation: _buttonScaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonScaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(2, 2),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  _buttonAnimController.forward().then((_) {
                    _buttonAnimController.reverse();
                  });
                  onPressed();
                },
                borderRadius: BorderRadius.circular(15),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameArea() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive target shape sizing
        double baseSize = math.min(constraints.maxWidth, constraints.maxHeight) * 0.3;
        double shapeSize = math.max(80, math.min(baseSize, 150));

        // Responsive spacing
        double spacing = math.max(12, constraints.maxWidth * 0.03);

        return Container(
          margin: EdgeInsets.all(math.max(8, constraints.maxWidth * 0.02)),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.orange.shade300,
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 4),
                blurRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: spacing,
                runSpacing: spacing,
                alignment: WrapAlignment.center,
                children: currentLevel.shapes.map((shape) {
                  bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);
                  return _buildColorfulShapeTarget(shape, shapeSize, isMatched);
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildColorfulShapeTarget(ShapeData shape, double size, bool isMatched) {
    List<Color> colors = _shapeColors[shape.type] ?? [Colors.grey.shade300, Colors.grey.shade500];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isMatched
              ? [Colors.green.shade300, Colors.green.shade500]
              : colors,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isMatched ? Colors.green.shade700 : colors[1],
          width: 4,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: DragTarget<ShapeData>(
        onAccept: (droppedShape) {
          if (droppedShape.type == shape.type) {
            _onShapeMatched(shape);
          }
        },
        onWillAccept: (droppedShape) {
          if (droppedShape?.type != shape.type) {
            if (droppedShape != null) {
              _onWrongMatch(droppedShape);
            }
          }
          return droppedShape?.type == shape.type;
        },
        onLeave: (droppedShape) {},
        builder: (context, candidateData, rejectedData) {
          return Container(
            child: Center(
              child: isMatched
                  ? Icon(
                Icons.check_circle,
                color: Colors.white,
                size: size * 0.5,
              )
                  : Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: colors[1].withOpacity(0.5), width: 2),
                ),
                child: Center(
                  child: Text(
                    _getShapeEmoji(shape.type),
                    style: TextStyle(
                      fontSize: size * 0.3,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _getShapeEmoji(ShapeType type) {
    switch (type) {
      case ShapeType.circle:
        return '⭕';
      case ShapeType.square:
        return '⬜';
      case ShapeType.triangle:
        return '🔺';
      case ShapeType.star:
        return '⭐';
      case ShapeType.heart:
        return '💖';
      case ShapeType.diamond:
        return '💎';
      default:
        return '❓';
    }
  }

  Widget _buildShapeTray() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive shape sizing for tray
        double baseSize = constraints.maxWidth * 0.25;
        double shapeSize = math.max(70, math.min(baseSize, 120));

        return Container(
          margin: EdgeInsets.symmetric(
            horizontal: math.max(8, constraints.maxWidth * 0.02),
            vertical: 12,
          ),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.pink.shade300.withOpacity(0.9),
                Colors.orange.shade300.withOpacity(0.9),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white,
              width: 4,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 3),
                blurRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: currentLevel.shapes.where((shape) {
                  return !matchedShapes.any((matched) => matched.type == shape.type);
                }).map((shape) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: math.max(8, constraints.maxWidth * 0.02)),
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
        );
      },
    );
  }

  Widget _buildMascot(BoxConstraints constraints) {
    // Responsive mascot sizing and positioning
    double mascotSize = math.max(80, math.min(120, constraints.maxWidth * 0.25));
    double bottomPosition = math.max(16, constraints.maxHeight * 0.03);
    double rightPosition = math.max(16, constraints.maxWidth * 0.03);

    return Positioned(
      bottom: bottomPosition,
      right: rightPosition,
      child: Container(
        width: mascotSize,
        height: mascotSize,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Colors.white,
              Colors.pink.shade100,
            ],
          ),
          borderRadius: BorderRadius.circular(mascotSize / 2),
          border: Border.all(color: Colors.pink.shade300, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(2, 2),
              blurRadius: 8,
            ),
          ],
        ),
        child: AnimatedMascot(
          mascotType: currentMascot,
          state: mascotState,
          size: mascotSize * 0.8,
        ),
      ),
    );
  }

  Widget _buildCurrentMascotDisplay() {
    final currentMascotItem = LevelManager.currentMascot; // Use LevelManager

    return Positioned(
      top: 20,
      left: 20,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: currentMascotItem.primaryColor.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(currentMascotItem.emoji, style: TextStyle(fontSize: 20)),
            SizedBox(width: 6),
            Text(
              currentMascotItem.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}