import 'package:flutter/material.dart';
import 'package:peblo/story_screen.dart';
import 'package:peblo/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(debugShowCheckedModeBanner:false, home:  StoryScreen(), theme: AppTheme.lightTheme,));
}
