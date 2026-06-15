import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:peblo/pip_pet.dart';
import 'package:peblo/quiz_screen.dart';
import 'package:peblo/theme.dart';


class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _isAudioLoading = false;
  bool _isAudioPlaying = false;

  final String _storyText = 
      "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...";

  @override
  void initState() {
    super.initState();
    _initTTS();
  }

  void _initTTS() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.45); 
    await _tts.setPitch(1.3);       

    _tts.setStartHandler(() {
      setState(() {
        _isAudioLoading = false;
        _isAudioPlaying = true;
      });
    });

    _tts.setCompletionHandler(() {
      setState(() {
        _isAudioPlaying = false;
      });
      // DIRECT AUTO-REDIRECT: Instantly switch views once the audio track finishes
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const QuizScreen()),
      );
    });

    _tts.setErrorHandler((msg) {
      setState(() {
        _isAudioLoading = false;
        _isAudioPlaying = false;
      });
      _showFriendlyErrorSnackBar();
    });
  }

  void _triggerNarration() async {
    setState(() => _isAudioLoading = true);
    try {
      await _tts.speak(_storyText);
    } catch (e) {
      setState(() => _isAudioLoading = false);
      _showFriendlyErrorSnackBar();
    }
  }

  void _showFriendlyErrorSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: const Text(
          "Oh no! Pip lost his voice for a second. Let's try pressing the button again! 🤖",
          style: TextStyle(fontFamily: 'fredoka', fontSize: 16),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu, fontWeight: FontWeight.bold,),
        title: Text("Peblo", style: textTheme.titleLarge),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
  child: SizedBox(
    height: 200, 
    width: 200, 
    // Simply pass down the state 'story' to play story.json
    child: const PetPip(animationState: 'story'), 
  ),
),
              const SizedBox(height: 10),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppTheme.shadowBorder, width: 2),
                ),
                child: Text(
                  _storyText,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _isAudioLoading || _isAudioPlaying ? null : _triggerNarration,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isAudioPlaying ? Colors.purple : const Color.fromARGB(255, 219, 144, 5),
                  ),
                  child: _isAudioLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(_isAudioPlaying ? Icons.volume_up : Icons.play_arrow, color: Colors.black),
                            const SizedBox(width: 8),
                            Text(
                              _isAudioPlaying ? "Pip is Reading..." : "Read Me a Story",
                              style: const TextStyle(fontFamily: 'fredoka', fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

