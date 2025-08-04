import 'package:flutter/material.dart';

class ImagePreview extends StatelessWidget {
  final String path;

  const ImagePreview({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // show image preview
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Center(
          child: Hero(tag: path, child: Image.asset(path)),
        ),
      ),
    );
  }
}
