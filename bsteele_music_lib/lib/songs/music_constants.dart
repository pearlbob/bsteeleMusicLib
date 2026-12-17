import 'dart:math';

import 'package:bsteele_music_lib/util/util.dart';

import 'chord_descriptor.dart';

enum Diatonic {
  I(1 - 1, 0),
  II(2 - 1, 2),
  III(3 - 1, 4),
  IV(4 - 1, 5),
  V(5 - 1, 7),
  VI(6 - 1, 9),
  VII(7 - 1, 10),

  i(1 - 1, 1),
  ii(2 - 1, 2),
  iii(3 - 1, 4),
  iv(4 - 1, 5),
  v(5 - 1, 7),
  vi(6 - 1, 9),
  vii(7 - 1, 10);

  Diatonic(this.scaleOffset, this.halfStep);

  static List<Diatonic> parse(String s) {
    List<Diatonic> ret = [];

    for (String diatonicLabel in s.trim().split(' ')) {
      if (diatonicLabel.isEmpty) continue;
      Diatonic? diatonic;
      for (Diatonic d in Diatonic.values) {
        if (diatonicLabel == d.name) {
          diatonic = d;
          break;
        }
      }
      if (diatonic == null) {
        throw ('Diatonic not found for: "$diatonicLabel"');
      } else
        ret.add(diatonic);
    }

    return ret;
  }

  bool isMinor() {
    return !isMajor();
  }

  bool isMajor() {
    return _cache.putIfAbsent(this, () => Util.startsWithUppercase(name));
  }

  static final _cache = <Diatonic, bool>{};

  String get label => name;
  final int scaleOffset;
  final int halfStep;
}

class MusicConstants {
  static const int tuningStandardHz = 440;

  static const int maxMeasuresPerChordRow = 8;
  static const int nominalMeasuresPerChordRow = 4;
  static const int defaultBeatsPerBar = 4;

  static const String flatChar = '\u266D';
  static const String naturalChar = '\u266E';
  static const String sharpChar = '\u266F';
  static const String greekCapitalDelta = '\u0394';
  static const String diminishedCircle = '\u00BA';

  static const String flatHtml = '&#9837;';
  static const String naturalHtml = '&#9838;';
  static const String sharpHtml = '&#9839;';
  static const String greekCapitalDeltaHtml = '&#916;';
  static const String whiteBulletHtml = '&#25e6;';
  static const String diminishedCircleHtml = whiteBulletHtml;

  static const String fClef = '\uD834\uDD22';
  static const String bassClef = fClef;
  static const String gClef = '\uD834\uDD1E';
  static const String trebleClef = gClef;

  static const int halfStepsPerOctave = 12;
  static const int notesPerScale = 7;
  static const int halfStepsFromAtoC = 3;
  static const int halfStepsFromMajorToAssociatedMinorKey = 3;
  static const int halfStepsToFifth = 7;

  static const int minBpm = 50;
  static const int maxBpm = 400;
  static const int defaultBpm = 106;

  static double halfStepsToRatio(int halfSteps) {
    return pow(2, (halfSteps / 12)).toDouble();
  }

  static double centsToRatio(double cents) {
    return pow(2, (cents / 1200)).toDouble();
  }

  static const double halfStepFrequencyRatio =
      1.0594630943592953; //  halfStepsToRatio(1)

  //  has to be ahead of it's use since it's static
  static final List<ChordDescriptor> _majorDiatonicChordModifiers = [
    ChordDescriptor.major, //  0 + 1 = 1
    ChordDescriptor.minor, //  1 + 1 = 2
    ChordDescriptor.minor, //  2 + 1 = 3
    ChordDescriptor.major, //  3 + 1 = 4
    ChordDescriptor.dominant7, //  4 + 1 = 5
    ChordDescriptor.minor, //  5 + 1 = 6
    ChordDescriptor.minor7b5, //  6 + 1 = 7
  ];

  ///    Return the major diatonic chord descriptor for the given degree.
  static ChordDescriptor getMajorDiatonicChordModifier(int degree) {
    return _majorDiatonicChordModifiers[degree %
        _majorDiatonicChordModifiers.length];
  }

  //  has to be ahead of it's use since it's static
  static final List<ChordDescriptor> _minorDiatonicChordModifiers = [
    ChordDescriptor.minor, //  0 + 1 = 1
    ChordDescriptor.diminished, //  1 + 1 = 2
    ChordDescriptor.major, //  2 + 1 = 3
    ChordDescriptor.minor, //  3 + 1 = 4
    ChordDescriptor.minor, //  4 + 1 = 5
    ChordDescriptor.major, //  5 + 1 = 6
    ChordDescriptor.major, //  6 + 1 = 7
  ];

  ///  Return the major diatonic chord descriptor for the given degree.
  static ChordDescriptor getMinorDiatonicChordModifier(int degree) {
    return _minorDiatonicChordModifiers[degree %
        _minorDiatonicChordModifiers.length];
  }
}

enum Clef { treble, bass, bass8vb }
