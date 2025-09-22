import 'package:flutter/material.dart';

class TarjetaButtons extends StatefulWidget {
  const TarjetaButtons({super.key});

  @override
  State<TarjetaButtons> createState() => _TarjetaButtonsState();
}

class _TarjetaButtonsState extends State<TarjetaButtons> {
  bool _isLike = true;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              _isLike = !_isLike;
            });
          },
          icon: Icon(_isLike ? Icons.thumb_up : Icons.thumb_up_outlined),
          color: Colors.deepPurple,
        ),
        IconButton(
          onPressed: () {
            setState(() {
              _isLike = !_isLike;
            });
          },
          icon: Icon(!_isLike ? Icons.thumb_down : Icons.thumb_down_outlined),
          color: Colors.deepPurple,
        ),
      ],
    );
  }
}
