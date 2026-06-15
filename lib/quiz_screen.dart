import 'dart:convert';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:peblo/pip_pet.dart';
import 'package:peblo/theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late ConfettiController _confettiController;
  late Map<String, dynamic> _quizData;
  String? _selectedOption;
  bool _hasAnsweredCorrectly = false;
  int _shakeTriggerCounter = 0; 

  // Track Pip's emotional animation state dynamically!
  String _pipAnimationState = 'quiz';

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _loadBackendQuizJson();
  }

  void _loadBackendQuizJson() {
    const String rawJsonFromBackend = '''
    {
      "question": "What colour was Pip the Robot's lost gear?",
      "options": ["Red", "Green", "Blue", "Yellow"],
      "answer": "Blue"
    }
    ''';
    _quizData = jsonDecode(rawJsonFromBackend);
  }

  void _handleOptionSelection(String chosenOption) {
    if (_hasAnsweredCorrectly) return; 

    setState(() {
      _selectedOption = chosenOption;
    });

    if (chosenOption == _quizData["answer"]) {
      HapticFeedback.lightImpact();
      _confettiController.play(); 
      setState(() {
        _hasAnsweredCorrectly = true;
        _pipAnimationState = 'right'; // Correct Answer! Play right.json 🎉
      });
    } else {
      HapticFeedback.vibrate(); 
      setState(() {
        _shakeTriggerCounter++; 
        _pipAnimationState = 'wrong'; // Incorrect! Play wrong.json 🤖
      });

      // Optional: After playing the wrong animation bounce once, 
      // return back to the thinking/quiz loop after 1.5 seconds.
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!_hasAnsweredCorrectly && mounted) {
          setState(() {
            _pipAnimationState = 'quiz'; 
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text("Peblo Quiz", style: textTheme.titleLarge),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  
                  // NEW: Render Pip using our responsive states!
                  Center(
                    child: SizedBox(
                      height: 150,
                      width: 150,
                      child: PetPip(animationState: _pipAnimationState),
                    ),
                  ),
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppTheme.shadowBorder, width: 2),
                    ),
                    child: Text(
                      _quizData['question'],
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(color: AppTheme.accentAmber),
                    ),
                  ).animate().fade(duration: 400.ms).slideY(begin: 0.1),
                  const SizedBox(height: 16),

                  Animate(
                    target: _shakeTriggerCounter.toDouble(),
                    effects: [ShakeEffect(curve: Curves.elasticIn, duration: 400.ms, offset: const Offset(10, 0))],
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppTheme.shadowBorder.withOpacity(0.5), width: 1),
                      ),
                      child: Column(
                        children: (_quizData['options'] as List<dynamic>).map((option) {
                          final optionStr = option.toString();
                          final isSelected = _selectedOption == optionStr;
                          final isCorrectAnswer = optionStr == _quizData['answer'];

                          Color itemBorderColor = Colors.grey.shade700;
                          Color itemBgColor = Colors.transparent;
                          Widget trailingIcon = const SizedBox.shrink();

                          if (isSelected) {
                            if (_hasAnsweredCorrectly && isCorrectAnswer) {
                              itemBorderColor = Colors.green;
                              itemBgColor = Colors.green.withOpacity(0.2);
                              trailingIcon = const Icon(Icons.check_circle_rounded, color: Colors.green);
                            } else {
                              itemBorderColor = Colors.red;
                              itemBgColor = Colors.red.withOpacity(0.2);
                              trailingIcon = const Icon(Icons.cancel_rounded, color: Colors.red);
                            }
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: InkWell(
                              onTap: () => _handleOptionSelection(optionStr),
                              borderRadius: BorderRadius.circular(16),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: itemBgColor,
                                  border: Border.all(color: itemBorderColor, width: 2.5),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(optionStr, style: textTheme.titleMedium),
                                    const SizedBox(width: 8),
                                    trailingIcon
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ).animate().fade(delay: 150.ms).slideY(begin: 0.1),

                  if (_hasAnsweredCorrectly)
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.green.shade600,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))],
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "🌟 Brilliant! You Found The Blue Gear! 🌟", 
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: 'fredoka', color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.green.shade900,
                              ),
                              child: const Text("Back to Story 📖", 
                                                 style: TextStyle(fontFamily: 'fredoka', fontWeight: FontWeight.bold, fontSize: 16)),
                            ),
                          ),
                        ],
                      ),
                    ).animate().scale(curve: Curves.bounceOut, duration: 500.ms),
                ],
              ),
            ),
          ),
        ),
        
        ConfettiWidget(
          confettiController: _confettiController,
          blastDirectionality: BlastDirectionality.explosive, 
          shouldLoop: false,
          colors: const [
            Colors.amber,
            Colors.pinkAccent,
            Colors.cyanAccent,
            Colors.greenAccent,
            Colors.purpleAccent
          ],
        ),
      ],
    );
  }
}