import 'dart:async';

import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';

/// Efek mengetik berulang untuk daftar kata. Dengan reduce-motion, hanya menampilkan kata pertama.
class TypingText extends StatefulWidget {
  const TypingText({super.key, required this.words, required this.style});
  final List<String> words;
  final TextStyle style;

  @override
  State<TypingText> createState() => _TypingTextState();
}

class _TypingTextState extends State<TypingText> {
  Timer? _timer;
  int _w = 0;
  int _n = 0;
  bool _deleting = false;
  int _hold = 0;
  bool _cursor = true;
  int _tick = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (!Motion.reduce(context) && widget.words.isNotEmpty) {
      _timer = Timer.periodic(const Duration(milliseconds: 60), (_) => _step());
    }
  }

  void _step() {
    if (!mounted) return;
    final word = widget.words[_w];
    setState(() {
      _tick++;
      if (_tick % 8 == 0) _cursor = !_cursor;
      if (_hold > 0) {
        _hold--;
        return;
      }
      if (!_deleting) {
        if (_n < word.length) {
          _n++;
        } else {
          _hold = 30;
          _deleting = true;
        }
      } else {
        if (_n > 0) {
          _n--;
        } else {
          _deleting = false;
          _w = (_w + 1) % widget.words.length;
          _hold = 6;
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Motion.reduce(context) || widget.words.isEmpty) {
      return Text(
        widget.words.isEmpty ? '' : widget.words.first,
        style: widget.style,
      );
    }
    final word = widget.words[_w];
    return Semantics(
      label: widget.words.join(', '),
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: word.substring(0, _n.clamp(0, word.length))),
            TextSpan(
              text: '▌',
              style: TextStyle(
                color: _cursor ? ColorSource.accent : Colors.transparent,
              ),
            ),
          ],
        ),
        style: widget.style,
      ),
    );
  }
}
