import 'package:flutter/material.dart';

/// [ALLC-025] AlleyCat emblem — a lightning bolt, rendered as the ⚡ emoji
/// glyph. Used wherever AlleyCat is branded (entry button, headers, station
/// markers/cards) in place of the earlier paw-print icon.
class AlleyCatBolt extends StatelessWidget {
  final double size;
  const AlleyCatBolt({super.key, this.size = 22});

  @override
  Widget build(BuildContext context) {
    return Text(
      '⚡',
      style: TextStyle(fontSize: size, height: 1.0),
    );
  }
}
