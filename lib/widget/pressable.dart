import 'package:flutter/material.dart';

/// Dasar semua elemen interaktif: hover, fokus keyboard, dan tap dalam satu widget.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.builder,
    this.onTap,
    this.borderRadius = 12,
    this.semanticLabel,
    this.cursor,
  });

  final Widget Function(BuildContext context, bool active, bool pressed)
  builder;
  final VoidCallback? onTap;
  final double borderRadius;
  final String? semanticLabel;
  final MouseCursor? cursor;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _hover = false;
  bool _focus = false;
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(widget.borderRadius);
    return Semantics(
      button: widget.onTap != null,
      label: widget.semanticLabel,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: r,
          mouseCursor:
              widget.cursor ??
              (widget.onTap != null
                  ? SystemMouseCursors.click
                  : MouseCursor.defer),
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashColor: Colors.white10,
          focusColor: Colors.white10,
          onHover: (v) => setState(() => _hover = v),
          onFocusChange: (v) => setState(() => _focus = v),
          onHighlightChanged: (v) => setState(() => _down = v),
          child: widget.builder(context, _hover || _focus, _down),
        ),
      ),
    );
  }
}
