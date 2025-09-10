import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as math;
import 'dart:convert';


enum LevelType {
  basic,        // Simple completion-based levels (1-6)
  recognition,  // Object recognition levels (7-13)
  timed,        // Time/score challenge levels (14-16)
  boss,         // Special boss levels
}

enum StarRating { zero, one, two, three }

class StarPerformance {
  final StarRating stars;
  final int score;
  final Duration timeSpent;
  final int attempts;
  final bool isPerfect;
  final Map<String, dynamic> extraData;

  StarPerformance({
    required this.stars,
    required this.score,
    required this.timeSpent,
    required this.attempts,
    required this.isPerfect,
    this.extraData = const {},
  });

  Map<String, dynamic> toJson() => {
    'stars': stars.index,
    'score': score,
    'timeSpent': timeSpent.inSeconds,
    'attempts': attempts,
    'isPerfect': isPerfect,
    'extraData': extraData,
  };

  factory StarPerformance.fromJson(Map<String, dynamic> json) => StarPerformance(
    stars: StarRating.values[json['stars'] ?? 0],
    score: json['score'] ?? 0,
    timeSpent: Duration(seconds: json['timeSpent'] ?? 0),
    attempts: json['attempts'] ?? 1,
    isPerfect: json['isPerfect'] ?? false,
    extraData: Map<String, dynamic>.from(json['extraData'] ?? {}),
  );
}

class StarSystem {
  static const String _keyPrefix = 'star_performance_level_';

  /// Auto-detect level type based on level number
  static LevelType getLevelType(int levelNumber) {
    if (levelNumber >= 1 && levelNumber <= 6) return LevelType.basic;
    if (levelNumber >= 7 && levelNumber <= 13) return LevelType.recognition;
    if (levelNumber >= 14 && levelNumber <= 16) return LevelType.timed;
    return LevelType.boss; // Any other levels are treated as boss
  }

  /// Calculate stars based on level type and performance metrics
  static StarRating calculateStars({
    required int levelNumber,
    required Duration timeSpent,
    required int attempts,
    required bool completed,
    int score = 0,
    int maxScore = 100,
    int targetCount = 0,
    int matchedCount = 0,
    bool isPerfect = false,
    Map<String, dynamic> extraMetrics = const {},
  }) {
    if (!completed) return StarRating.zero;

    final levelType = getLevelType(levelNumber);

    switch (levelType) {
      case LevelType.basic:
        return _calculateBasicLevelStars(
          timeSpent: timeSpent,
          attempts: attempts,
          isPerfect: isPerfect,
          targetCount: targetCount,
          matchedCount: matchedCount,
        );

      case LevelType.recognition:
        return _calculateRecognitionLevelStars(
          timeSpent: timeSpent,
          attempts: attempts,
          score: score,
          maxScore: maxScore,
          isPerfect: isPerfect,
        );

      case LevelType.timed:
        return _calculateTimedLevelStars(
          score: score,
          maxScore: maxScore,
          timeSpent: timeSpent,
          extraMetrics: extraMetrics,
        );

      case LevelType.boss:
        return _calculateBossLevelStars(
          score: score,
          maxScore: maxScore,
          attempts: attempts,
          isPerfect: isPerfect,
        );
    }
  }

  /// Basic levels (drag & drop completion) - Level 1-6
  static StarRating _calculateBasicLevelStars({
    required Duration timeSpent,
    required int attempts,
    required bool isPerfect,
    required int targetCount,
    required int matchedCount,
  }) {
    double performance = 0.0;

    // Perfect completion bonus (40%)
    if (isPerfect && matchedCount == targetCount) {
      performance += 0.4;
    } else if (matchedCount == targetCount) {
      performance += 0.2;
    } else {
      // Partial completion based on ratio
      performance += (matchedCount / math.max(1, targetCount)) * 0.15;
    }

    // Time performance (35%)
    int timeInSeconds = timeSpent.inSeconds;
    if (timeInSeconds <= 30) {
      performance += 0.35;  // Lightning fast!
    } else if (timeInSeconds <= 60) {
      performance += 0.25;  // Quick
    } else if (timeInSeconds <= 120) {
      performance += 0.15;  // Average
    } else {
      performance += 0.05;  // Slow but completed
    }

    // Attempts efficiency (25%)
    if (attempts <= 3) {
      performance += 0.25;  // Excellent
    } else if (attempts <= 6) {
      performance += 0.15;  // Good
    } else if (attempts <= 10) {
      performance += 0.08;  // Fair
    } else {
      performance += 0.03;  // Many attempts but finished
    }

    return _performanceToStars(performance);
  }

  /// Recognition levels (identify shapes in objects) - Level 7-13
  static StarRating _calculateRecognitionLevelStars({
    required Duration timeSpent,
    required int attempts,
    required int score,
    required int maxScore,
    required bool isPerfect,
  }) {
    double performance = 0.0;

    // Score performance (50%)
    double scoreRatio = maxScore > 0 ? score / maxScore : 0.0;
    if (scoreRatio >= 0.95) {
      performance += 0.5;   // Nearly perfect
    } else if (scoreRatio >= 0.85) {
      performance += 0.4;   // Excellent
    } else if (scoreRatio >= 0.7) {
      performance += 0.3;   // Good
    } else if (scoreRatio >= 0.5) {
      performance += 0.2;   // Fair
    } else {
      performance += scoreRatio * 0.15;  // Partial credit
    }

    // Perfect recognition bonus (25%)
    if (isPerfect) {
      performance += 0.25;
    }

    // Time efficiency (25%)
    int timeInSeconds = timeSpent.inSeconds;
    if (timeInSeconds <= 45) {
      performance += 0.25;  // Very fast recognition
    } else if (timeInSeconds <= 90) {
      performance += 0.15;  // Good speed
    } else if (timeInSeconds <= 150) {
      performance += 0.08;  // Average speed
    } else {
      performance += 0.03;  // Slow but completed
    }

    return _performanceToStars(performance);
  }

  /// Timed challenge levels (score-based with time pressure) - Level 14-16
  static StarRating _calculateTimedLevelStars({
    required int score,
    required int maxScore,
    required Duration timeSpent,
    required Map<String, dynamic> extraMetrics,
  }) {
    double performance = 0.0;

    // Score achievement (70%)
    double scoreRatio = maxScore > 0 ? score / maxScore : 0.0;
    if (scoreRatio >= 1.2) {
      performance += 0.7;   // Exceeded target!
    } else if (scoreRatio >= 1.0) {
      performance += 0.6;   // Met target exactly
    } else if (scoreRatio >= 0.8) {
      performance += 0.45;  // Close to target
    } else if (scoreRatio >= 0.6) {
      performance += 0.3;   // Decent attempt
    } else {
      performance += scoreRatio * 0.25;  // Partial credit
    }

    // Time utilization (20%)
    int timeUsed = timeSpent.inSeconds;
    int timeLimit = extraMetrics['timeLimit'] as int? ?? 90;
    double timeRatio = timeUsed / timeLimit;

    if (timeRatio <= 0.6) {
      performance += 0.2;   // Finished early with good score
    } else if (timeRatio <= 0.8) {
      performance += 0.15;  // Good time management
    } else {
      performance += 0.05;  // Used most/all time
    }

    // Bonus metrics (10%)
    int rounds = extraMetrics['roundsCompleted'] as int? ?? 0;
    int streaks = extraMetrics['perfectStreaks'] as int? ?? 0;

    if (rounds >= 3 && streaks >= 2) {
      performance += 0.1;   // Consistent excellence
    } else if (rounds >= 2 || streaks >= 1) {
      performance += 0.05;  // Some excellence
    }

    return _performanceToStars(performance);
  }

  /// Boss levels (special challenge levels)
  static StarRating _calculateBossLevelStars({
    required int score,
    required int maxScore,
    required int attempts,
    required bool isPerfect,
  }) {
    double performance = 0.0;

    // Boss completion bonus (40%)
    if (isPerfect) {
      performance += 0.4;
    } else {
      double scoreRatio = maxScore > 0 ? score / maxScore : 0.0;
      performance += scoreRatio * 0.35;
    }

    // Attempt efficiency for boss (35%)
    if (attempts == 1) {
      performance += 0.35;  // First try!
    } else if (attempts <= 3) {
      performance += 0.25;  // Excellent
    } else if (attempts <= 5) {
      performance += 0.15;  // Good
    } else {
      performance += 0.08;  // Persistent!
    }

    // Boss difficulty bonus (25%)
    performance += 0.25;  // Completing a boss is always impressive

    return _performanceToStars(performance);
  }

  /// Convert performance score (0.0-1.0) to star rating
  static StarRating _performanceToStars(double performance) {
    performance = math.min(1.0, performance); // Cap at 1.0
    if (performance >= 0.85) return StarRating.three;  // Excellent
    if (performance >= 0.65) return StarRating.two;    // Good
    if (performance >= 0.35) return StarRating.one;    // Fair
    return StarRating.zero;                            // Needs improvement
  }

  /// Save star performance for a level
  static Future<void> saveStarPerformance(int levelNumber, StarPerformance performance) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '$_keyPrefix$levelNumber';

      // Only save if it's better than existing performance
      final existing = await getStarPerformance(levelNumber);
      if (existing == null || performance.stars.index > existing.stars.index) {
        final jsonString = jsonEncode(performance.toJson());
        await prefs.setString(key, jsonString);

        // Trigger accessory unlock check
        await _checkAccessoryUnlocks(levelNumber, performance.stars);

        print('⭐ Level $levelNumber: ${performance.stars.index} stars saved!');
      }
    } catch (e) {
      print('Error saving star performance: $e');
    }
  }

  /// Get saved star performance for a level
  static Future<StarPerformance?> getStarPerformance(int levelNumber) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '$_keyPrefix$levelNumber';
      final jsonString = prefs.getString(key);

      if (jsonString != null) {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return StarPerformance.fromJson(json);
      }
    } catch (e) {
      print('Error loading star performance: $e');
    }
    return null;
  }

  /// Get star rating for a level (just the rating, not full performance)
  static Future<StarRating> getStarRating(int levelNumber) async {
    final performance = await getStarPerformance(levelNumber);
    return performance?.stars ?? StarRating.zero;
  }

  /// Get total stars earned across all levels
  static Future<int> getTotalStars() async {
    int total = 0;
    for (int level = 1; level <= 16; level++) {
      final rating = await getStarRating(level);
      total += rating.index;
    }
    return total;
  }

  /// Get stars earned for specific level range
  static Future<int> getStarsInRange(int startLevel, int endLevel) async {
    int total = 0;
    for (int level = startLevel; level <= endLevel; level++) {
      final rating = await getStarRating(level);
      total += rating.index;
    }
    return total;
  }

  /// Get level completion percentage
  static Future<double> getCompletionPercentage() async {
    int completedLevels = 0;
    for (int level = 1; level <= 16; level++) {
      final rating = await getStarRating(level);
      if (rating.index > 0) completedLevels++;
    }
    return completedLevels / 16.0;
  }

  /// Check if player has enough stars for accessory unlock
  static Future<void> _checkAccessoryUnlocks(int levelNumber, StarRating newStars) async {
    final totalStars = await getTotalStars();

    // Define accessory unlock thresholds
    const unlockThresholds = {
      'hat_detective': 15,      // Detective hat at 15 stars
      'glasses_smart': 25,      // Smart glasses at 25 stars
      'bow_tie_fancy': 35,      // Fancy bow tie at 35 stars
      'cape_superhero': 45,     // Superhero cape at 45 stars
      'crown_golden': 48,       // Golden crown at perfect score
    };

    try {
      final prefs = await SharedPreferences.getInstance();

      for (final entry in unlockThresholds.entries) {
        final accessoryId = entry.key;
        final threshold = entry.value;
        final unlockKey = 'accessory_unlocked_$accessoryId';

        if (totalStars >= threshold && !(prefs.getBool(unlockKey) ?? false)) {
          await prefs.setBool(unlockKey, true);
          print('🎉 Accessory unlocked: $accessoryId with $totalStars stars!');
        }
      }
    } catch (e) {
      print('Error checking accessory unlocks: $e');
    }
  }

  static Future<bool> isAccessoryUnlocked(String accessoryId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('accessory_unlocked_$accessoryId') ?? false;
    } catch (e) {
      print('Error checking accessory unlock: $e');
      return false;
    }
  }

  /// Build animated star display widget
  static Widget buildStarDisplay({
    required StarRating rating,
    double size = 30.0,
    bool animated = true,
    Color? color,
    Duration animationDuration = const Duration(milliseconds: 500),
  }) {
    return StarDisplayWidget(
      rating: rating,
      size: size,
      animated: animated,
      color: color,
      animationDuration: animationDuration,
    );
  }

  /// Build star row with labels
  static Widget buildStarRow({
    required StarRating rating,
    String? label,
    double size = 24.0,
    bool showLabel = true,
    Color? color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        buildStarDisplay(rating: rating, size: size, color: color),
        if (showLabel && label != null) ...[
          SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: size * 0.6,
              fontWeight: FontWeight.w600,
              color: color ?? getStarColor(rating),
            ),
          ),
        ],
      ],
    );
  }

  /// Get performance message based on star rating
  static String getPerformanceMessage(StarRating rating) {
    switch (rating) {
      case StarRating.three:
        return 'Outstanding! Perfect performance! 🌟';
      case StarRating.two:
        return 'Excellent work! Well done! ⭐';
      case StarRating.one:
        return 'Good job! Keep practicing! ✨';
      case StarRating.zero:
        return 'Try again! You can do better! 💪';
    }
  }

  /// Get star color based on rating
  static Color getStarColor(StarRating rating) {
    switch (rating) {
      case StarRating.three:
        return Color(0xFFFFD700);    // Gold for 3 stars
      case StarRating.two:
        return Color(0xFFFFA500);    // Orange for 2 stars
      case StarRating.one:
        return Color(0xFFC0C0C0);    // Silver for 1 star
      case StarRating.zero:
        return Color(0xFF808080);    // Grey for 0 stars
    }
  }

  /// Get detailed performance stats
  static Future<Map<String, dynamic>> getPerformanceStats() async {
    final totalStars = await getTotalStars();
    final completionPercentage = await getCompletionPercentage();
    final basicStars = await getStarsInRange(1, 6);
    final recognitionStars = await getStarsInRange(7, 13);
    final timedStars = await getStarsInRange(14, 16);

    return {
      'totalStars': totalStars,
      'maxStars': 48, // 16 levels × 3 stars
      'completionPercentage': completionPercentage,
      'basicStars': basicStars,
      'recognitionStars': recognitionStars,
      'timedStars': timedStars,
      'unlockedAccessories': await _getUnlockedAccessoryCount(),
    };
  }

  static Future<int> _getUnlockedAccessoryCount() async {
    int count = 0;
    const accessories = ['hat_detective', 'glasses_smart', 'bow_tie_fancy', 'cape_superhero', 'crown_golden'];

    for (final accessory in accessories) {
      if (await isAccessoryUnlocked(accessory)) count++;
    }

    return count;
  }
}

/// Animated Star Display Widget
class StarDisplayWidget extends StatefulWidget {
  final StarRating rating;
  final double size;
  final bool animated;
  final Color? color;
  final Duration animationDuration;

  const StarDisplayWidget({
    Key? key,
    required this.rating,
    this.size = 30.0,
    this.animated = true,
    this.color,
    this.animationDuration = const Duration(milliseconds: 500),
  }) : super(key: key);

  @override
  _StarDisplayWidgetState createState() => _StarDisplayWidgetState();
}

class _StarDisplayWidgetState extends State<StarDisplayWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _rotationAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _scaleAnimations = List.generate(3, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * 0.2,
          math.min(1.0, index * 0.2 + 0.6),
          curve: Curves.elasticOut,
        ),
      ));
    });

    _rotationAnimations = List.generate(3, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * 0.15,
          math.min(1.0, index * 0.15 + 0.4),
          curve: Curves.easeInOut,
        ),
      ));
    });

    if (widget.animated && widget.rating.index > 0) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final isEarned = index < widget.rating.index;

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final scale = widget.animated && isEarned
                ? _scaleAnimations[index].value
                : (isEarned ? 1.0 : 1.0);
            final rotation = widget.animated && isEarned
                ? _rotationAnimations[index].value * 0.25
                : 0.0;

            return Transform.scale(
              scale: scale,
              child: Transform.rotate(
                angle: rotation * 2 * math.pi,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.0),
                  child: _buildStar(index, isEarned),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildStar(int index, bool isEarned) {
    final starColor = widget.color ?? (isEarned
        ? StarSystem.getStarColor(widget.rating)
        : Color(0xFF808080));

    return Stack(
      alignment: Alignment.center,
      children: [
        // Glow effect for earned stars
        if (isEarned) ...[
          Container(
            width: widget.size * 1.3,
            height: widget.size * 1.3,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: starColor.withOpacity(0.4),
                  blurRadius: widget.size * 0.3,
                  spreadRadius: widget.size * 0.1,
                ),
              ],
            ),
          ),
        ],
        // Star icon
        Icon(
          isEarned ? Icons.star : Icons.star_border,
          size: widget.size,
          color: starColor,
        ),
      ],
    );
  }
}

/// Star Progress Widget for level completion screens
class StarProgressWidget extends StatelessWidget {
  final int currentStars;
  final int totalPossible;
  final double size;
  final String? title;

  const StarProgressWidget({
    Key? key,
    required this.currentStars,
    this.totalPossible = 48, // 16 levels × 3 stars each
    this.size = 20.0,
    this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = (currentStars / totalPossible * 100).toInt();

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.purple.withOpacity(0.2),
            Colors.blue.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: TextStyle(
                fontSize: size,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 12),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.star,
                color: Colors.amber,
                size: size * 1.5,
              ),
              SizedBox(width: 8),
              Text(
                '$currentStars / $totalPossible',
                style: TextStyle(
                  fontSize: size * 1.2,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: currentStars / totalPossible,
              backgroundColor: Colors.grey.shade700,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
              minHeight: 8,
            ),
          ),
          SizedBox(height: 4),
          Text(
            '$percentage% Complete',
            style: TextStyle(
              fontSize: size * 0.7,
              color: Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }
}