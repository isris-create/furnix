import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Button extends StatefulWidget {
  void Function()? onpressed;
  final String child;
  Button({super.key, required this.onpressed, required this.child});

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onpresssed
      onTap: widget.onpressed,
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: Colors.black,
        ),
        //  child
        child: Center(
          child: Text(
            widget.child,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
