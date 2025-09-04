import 'package:flutter/material.dart';

class LodingWidget extends StatelessWidget {
  const LodingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: Colors.transparent,
      ),
    );
  }
}
