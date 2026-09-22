import 'package:flutter/material.dart';

// [ALLC-031] Readable content colour for an AlleyCat fill (QR badges, marker
// letters, accent chips…). Keeps text/icons on the light-theme gold and the
// pending amber dark, and white on the dark-theme accent — content never
// vanishes as white-on-gold / white-on-amber.
Color alleycatOnColor(Color bg) =>
    bg.computeLuminance() > 0.30 ? Colors.black : Colors.white;
