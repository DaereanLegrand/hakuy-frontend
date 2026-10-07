import 'package:flutter/material.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import 'alleycat_colors.dart';

// [ALLC-SHELL] Public home-map checkpoint marker. The rally chrome and the home
// map both render it, so it lives in its own file instead of inside the chrome.
class EventCheckpointMarker extends StatelessWidget {
  final String letter; // '' means the start/finish (no letter).
  final bool isStart;
  final bool isFinish;
  final bool isVisited;
  final bool isSelected;
  final VoidCallback onTap;

  const EventCheckpointMarker({
    super.key,
    required this.letter,
    required this.isStart,
    this.isFinish = false,
    required this.isVisited,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    // Confirmed stations read success (same semantic as the QR sheet); the
    // start/finish own the flag and unvisited stations stay on primary.
    final isLine = isStart || isFinish;
    final bg = isVisited
        ? colors.success
        : isLine
            ? HakuyColors.prismaLegendary
            : colors.primary;
    final label = isVisited
        ? '✓'
        : isLine
            ? '⚑'
            : letter;
    final size = isVisited ? 34.0 : 42.0;
    final fontSize = isVisited ? 16.0 : 19.0;
    final fg = alleycatOnColor(bg);

    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bg.withValues(alpha: isVisited ? 1 : 0.9),
            shape: BoxShape.circle,
            border: Border.all(
              color: fg,
              width: isSelected ? 3 : 2,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: bg.withValues(alpha: 0.6),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: fg,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Station letter badge (A–Z), skipping the start and finish stations.
String eventStationBadge(List<AlleyCatCheckpoint> checkpoints, int index) {
  if (index < 0 || index >= checkpoints.length) return '';
  if (checkpoints[index].isStart || checkpoints[index].isFinish) return '';
  var stationsBefore = 0;
  for (var k = 0; k < index; k++) {
    if (!checkpoints[k].isStart && !checkpoints[k].isFinish) stationsBefore++;
  }
  return stationsBefore >= 26 ? '' : String.fromCharCode(0x41 + stationsBefore);
}
