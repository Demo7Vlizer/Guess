import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flip_card/flip_card.dart';
import '../models/game_category.dart';
import '../models/game_item.dart';
import '../data/game_data.dart';
import '../widgets/flipable_card.dart';

class GameScreen extends StatefulWidget {
  final GameCategory category;

  const GameScreen({super.key, required this.category});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<GameItem> items;
  late List<GlobalKey<FlipCardState>> cardKeys;
  int currentIndex = 0;
  int score = 0;
  bool isGameComplete = false;
  
  // Timer variables
  bool timerEnabled = false;
  int timerSeconds = 30; // Default 30 seconds per question
  int remainingSeconds = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    items = GameData.getItemsForCategory(widget.category);
    cardKeys = List.generate(
      items.length,
      (index) => GlobalKey<FlipCardState>(),
    );
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    if (timerEnabled) {
      remainingSeconds = timerSeconds;
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (mounted) {
          setState(() {
            if (remainingSeconds > 0) {
              remainingSeconds--;
            } else {
              _timer?.cancel();
              _onTimerComplete();
            }
          });
        }
      });
    }
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  void _resetTimer() {
    _stopTimer();
    if (timerEnabled) {
      _startTimer();
    } else {
      remainingSeconds = timerSeconds;
    }
  }

  void _onTimerComplete() {
    // Show a notification when timer completes
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.timer_off, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'Time\'s up! ⏰',
              style: GoogleFonts.nunito(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red.shade400,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  void _toggleTimer() {
    setState(() {
      timerEnabled = !timerEnabled;
      if (timerEnabled) {
        _startTimer();
      } else {
        _stopTimer();
        remainingSeconds = timerSeconds;
      }
    });
  }

  void _randomizeQuestions() {
    _stopTimer();
    setState(() {
      // Shuffle the items list
      items.shuffle(Random());
      // Reset to first question
      currentIndex = 0;
      // Recreate card keys for shuffled items
      cardKeys = List.generate(
        items.length,
        (index) => GlobalKey<FlipCardState>(),
      );
      // Reset timer
      remainingSeconds = timerSeconds;
    });
    // Show confirmation message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.shuffle, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'Questions randomized! 🔀',
              style: GoogleFonts.nunito(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.blue.shade400,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
    // Restart timer if enabled
    if (timerEnabled) {
      _startTimer();
    }
  }

  void _nextCard() {
    if (currentIndex < items.length - 1) {
      setState(() {
        currentIndex++;
      });
      _resetTimer();
    } else {
      _stopTimer();
      setState(() {
        isGameComplete = true;
      });
    }
  }

  void _previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
      _resetTimer();
    }
  }

  void _resetGame() {
    _stopTimer();
    setState(() {
      currentIndex = 0;
      score = 0;
      isGameComplete = false;
      remainingSeconds = timerSeconds;
      // Recreate card keys to reset all cards
      cardKeys = List.generate(
        items.length,
        (index) => GlobalKey<FlipCardState>(),
      );
    });
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    if (isGameComplete) {
      return _buildCompletionScreen();
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              widget.category.color.withOpacity(0.8),
              widget.category.color.withOpacity(0.4),
              Colors.purple.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            widget.category.emoji,
                            style: const TextStyle(fontSize: 32),
                          ),
                          Text(
                            widget.category.name,
                            style: GoogleFonts.fredoka(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  offset: const Offset(2, 2),
                                  blurRadius: 4,
                                  color: Colors.black.withOpacity(0.3),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${currentIndex + 1}/${items.length}',
                        style: GoogleFonts.fredoka(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: LinearProgressIndicator(
                  value: (currentIndex + 1) / items.length,
                  backgroundColor: Colors.white.withOpacity(0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Colors.yellow.shade300,
                  ),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              const SizedBox(height: 16),

              // Timer Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // Timer and Randomize Buttons Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Timer Toggle Button (Left)
                        GestureDetector(
                          onTap: _toggleTimer,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: timerEnabled
                                  ? Colors.green.shade400
                                  : Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: timerEnabled
                                    ? Colors.green.shade700
                                    : Colors.white.withOpacity(0.5),
                                width: 2,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  timerEnabled ? Icons.timer : Icons.timer_off,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  timerEnabled ? 'ON' : 'OFF',
                                  style: GoogleFonts.nunito(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Randomize Button (Right)
                        GestureDetector(
                          onTap: _randomizeQuestions,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade400,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.orange.shade700,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.shuffle,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Randomize',
                                  style: GoogleFonts.nunito(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                            .animate()
                            .scale(delay: 0.ms, duration: 300.ms)
                            .then()
                            .shimmer(duration: 1000.ms, delay: 100.ms),
                      ],
                    ),

                    // Timer Display (Below buttons, centered)
                    if (timerEnabled)
                      Padding(
                        padding: const EdgeInsets.only(top: 12.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: remainingSeconds <= 5
                                ? Colors.red.shade400
                                : remainingSeconds <= 10
                                    ? Colors.orange.shade400
                                    : Colors.blue.shade400,
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.access_time,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _formatTime(remainingSeconds),
                                style: GoogleFonts.fredoka(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 300.ms)
                          .scale(
                            delay: 0.ms,
                            duration: 300.ms,
                          )
                          .then()
                          .shimmer(
                            duration: 1000.ms,
                            delay: 100.ms,
                          ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Card Display
              Expanded(
                child: PageView.builder(
                  controller: PageController(viewportFraction: 0.9),
                  itemCount: items.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                    _resetTimer();
                  },
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: FlipableCard(
                        item: items[index],
                        cardKey: cardKeys[index],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Navigation Buttons
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Previous Button
                    ElevatedButton.icon(
                      onPressed: currentIndex > 0 ? _previousCard : null,
                      icon: const Icon(Icons.arrow_back),
                      label: Text(
                        'Previous',
                        style: GoogleFonts.nunito(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.3),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),

                    // Next Button
                    ElevatedButton.icon(
                      onPressed: _nextCard,
                      icon: const Icon(Icons.arrow_forward),
                      label: Text(
                        currentIndex < items.length - 1
                            ? 'Next'
                            : 'Finish',
                        style: GoogleFonts.nunito(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow.shade400,
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionScreen() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.green.shade400,
              Colors.teal.shade400,
              Colors.blue.shade400,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Celebration Emoji
                Text(
                  '🎉',
                  style: const TextStyle(fontSize: 80),
                )
                    .animate()
                    .scale(
                      delay: 200.ms,
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                    )
                    .then()
                    .shake(duration: 600.ms),

                const SizedBox(height: 24),

                // Congratulations Text
                Text(
                  'Congratulations!',
                  style: GoogleFonts.fredoka(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        offset: const Offset(3, 3),
                        blurRadius: 6,
                        color: Colors.black.withOpacity(0.3),
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 400.ms)
                    .slideY(begin: 0.2, end: 0, duration: 600.ms, delay: 400.ms),

                const SizedBox(height: 16),

                Text(
                  'You completed ${widget.category.name}!',
                  style: GoogleFonts.nunito(
                    fontSize: 20,
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w600,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 600.ms),

                const SizedBox(height: 48),

                // Action Buttons
                Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: _resetGame,
                      icon: const Icon(Icons.refresh),
                      label: Text(
                        'Play Again',
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow.shade400,
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 800.ms)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1, 1),
                          duration: 600.ms,
                          delay: 800.ms,
                        ),

                    const SizedBox(height: 16),

                    TextButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.home, color: Colors.white),
                      label: Text(
                        'Back to Categories',
                        style: GoogleFonts.nunito(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 1000.ms),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}

