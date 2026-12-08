import 'package:flutter/material.dart';

class AppLoading extends StatelessWidget {
  final Color color;

  const AppLoading({super.key, this.color = const Color(0xFF3D5CFF)});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: color));
  }
}
