import 'package:bsteele_music_lib/songs/chord_descriptor.dart';
import 'package:bsteele_music_lib/songs/scale_chord.dart';
import 'package:bsteele_music_lib/songs/scale_note.dart';

import 'chord_component.dart';
import 'key.dart';
import 'music_constants.dart';

enum PentatonicScale {
  major([
    ChordComponent.root,
    ChordComponent.second,
    ChordComponent.third,
    ChordComponent.fifth,
    ChordComponent.sixth,
  ]),
  minor([
    ChordComponent.root,
    ChordComponent.flatThird,
    ChordComponent.fourth,
    ChordComponent.fifth,
    ChordComponent.flatSeventh,
  ]);

  const PentatonicScale(this.degrees);

  static final int notesPerScale = 5;

  final List<ChordComponent> degrees;
}

enum Mode {
  // The standard "major" scale (e.g., C-D-E-F-G-A-B-C).
  ionian(
    0,
    true,
    [.root, .second, .third, .fourth, .fifth, .sixth, .seventh],
    [.I, .ii, .iii, .IV, .V, .vi, .vii],
  ),

  // const List<Diatonic> minorDiatonics = ;),
  // A minor mode with a raised 6th (e.g., D-E-F-G-A-B-C-D).
  dorian(
    2,
    false,
    [.root, .second, .flatThird, .fourth, .fifth, .sixth, .flatSeventh],
    [.i, .ii, .III, .IV, .v, .vi, .VII],
  ),
  // A minor mode with a lowered 2nd (e.g., E-F-G-A-B-C-D-E).
  phrygian(
    4,
    false,
    [.root, .flatSecond, .flatThird, .fourth, .fifth, .flatSixth, .flatSeventh],
    [.i, .ii, .III, .IV, .v, .VI, .vii],
  ),
  // A major mode with a raised 4th (e.g., F-G-A-B-C-D-E-F).
  lydian(
    5,
    true,
    [.root, .second, .third, .sharpFourth, .fifth, .sixth, .seventh],
    [.I, .II, .iii, .iv, .V, .vi, .vii],
  ),
  // A major mode with a lowered 7th (e.g., G-A-B-C-D-E-F-G).
  mixolydian(
    7,
    true,
    [.root, .second, .third, .fourth, .fifth, .sixth, .flatSeventh],
    [.I, .ii, .iii, .IV, .v, .vi, .VII],
  ),
  // The "natural minor" scale (e.g., A-B-C-D-E-F-G-A).
  aeolian(
    9,
    false,
    [.root, .second, .flatThird, .fourth, .fifth, .flatSixth, .flatSeventh],
    [.i, .ii, .III, .iv, .v, .VI, .VII],
  ),
  // A diminished mode, rarely used (e.g., B-C-D-E-F-G-A-B).
  locrian(
    11,
    false,
    [
      .root,
      .flatSecond,
      .flatThird,
      .fourth,
      .flatFifth,
      .flatSixth,
      .flatSeventh,
    ],
    [.i, .II, .iii, .iv, .V, .VI, .vii],
  );

  const Mode(
    this.halfStep,
    this._isMajor,
    this._chordComponents,
    this.diatonics,
  );

  PentatonicScale get pentatonicScale =>
      isMajor ? PentatonicScale.major : PentatonicScale.minor;

  bool get isMajor => _isMajor;

  bool get isMinor => !_isMajor;

  static List<Mode> byPopularity = [
    .ionian,
    .mixolydian,
    .aeolian,
    .dorian,
    .phrygian,
    .lydian,
    .locrian,
  ];

  final int halfStep;
  final _isMajor;
  final List<ChordComponent> _chordComponents;

  List<ChordComponent> get chordComponents => _chordComponents;

  final List<Diatonic> diatonics;
}

Map<Mode, List<ChordDescriptor>> _modeChordDescriptorMap =
    <Mode, List<ChordDescriptor>>{
      .ionian: [
        ChordDescriptor.major, // root
        ChordDescriptor.minor, // second
        ChordDescriptor.minor, // third
        ChordDescriptor.major, // fourth
        ChordDescriptor.major, // fifth
        ChordDescriptor.minor, // sixth
        ChordDescriptor.diminished, // seventh
      ],
      .dorian: [
        ChordDescriptor.minor, // root
        ChordDescriptor.minor, // second
        ChordDescriptor.major, // flatThird
        ChordDescriptor.major, // fourth
        ChordDescriptor.minor, // fifth
        ChordDescriptor.diminished, // sixth
        ChordDescriptor.major, // flatSeventh
      ],
      .phrygian: [
        ChordDescriptor.minor, // root
        ChordDescriptor.major, // flatSecond
        ChordDescriptor.major, // flatThird
        ChordDescriptor.minor, // fourth
        ChordDescriptor.diminished, // fifth
        ChordDescriptor.major, // flatSixth
        ChordDescriptor.minor, // flatSeventh
      ],
      .lydian: [
        ChordDescriptor.major, // root
        ChordDescriptor.major, // second
        ChordDescriptor.minor, // third
        ChordDescriptor.diminished, // sharpFourth
        ChordDescriptor.major, // fifth
        ChordDescriptor.minor, // sixth
        ChordDescriptor.minor, // sixth
      ],
      .mixolydian: [
        ChordDescriptor.major, // root
        ChordDescriptor.minor, // second
        ChordDescriptor.diminished, // third
        ChordDescriptor.major, // fourth
        ChordDescriptor.minor, // fifth
        ChordDescriptor.minor, // sixth
        ChordDescriptor.major, // flatSeventh
      ],
      .aeolian: [
        ChordDescriptor.minor, // root
        ChordDescriptor.diminished, // second
        ChordDescriptor.major, // flatThird
        ChordDescriptor.minor, // fourth
        ChordDescriptor.minor, // fifth
        ChordDescriptor.major, // flatSixth
        ChordDescriptor.major, // flatSeventh
      ],
      .locrian: [
        ChordDescriptor.diminished, // root
        ChordDescriptor.major, // flatSecond
        ChordDescriptor.minor, // flatThird
        ChordDescriptor.minor, // fourth
        ChordDescriptor.major, // flatFifth
        ChordDescriptor.major, // flatSixth
        ChordDescriptor.minor, // flatSeventh
      ],
    };

ScaleNote getModeScaleNote(MajorKey key, Mode mode, int note) {
  //  note counts from zero, not one!
  final List<ChordComponent> components = mode.chordComponents;
  return key
      .getKeyScaleNoteByHalfStep(
        components[note % MusicConstants.notesPerScale].halfSteps,
      )
      .asSharp(value: key.isSharp);
}

ScaleNote? getModeScaleNoteFromHalfSteps(
  MajorKey key,
  Mode mode,
  int halfSteps,
) {
  final List<ChordComponent> components = mode.chordComponents;
  final limitedHalfSteps = halfSteps % MusicConstants.halfStepsPerOctave;
  try {
    var component = components.firstWhere((c) => c.halfSteps == limitedHalfSteps);
    return key
        .getKeyScaleNoteByHalfStep(component.halfSteps)
        .asSharp(value: key.isSharp);
  } catch (e) {
    return null;
  }
}

ScaleNote getModeChromaticNote(MajorKey key, Mode mode, int halfStep) {
  return key.getKeyScaleNoteByHalfStep(halfStep).asSharp(value: key.isSharp);
}

List<ScaleNote> getModeScaleNotes(MajorKey key, Mode mode) {
  List<ScaleNote> ret = [];
  for (int note = 0; note < MusicConstants.notesPerScale; note++) {
    ret.add(getModeScaleNote(key, mode, note).asFlat());
  }
  return ret;
}

List<ScaleChord> getModeTriads(MajorKey key, Mode mode) {
  List<ScaleChord> ret = [];
  for (int note = 0; note < MusicConstants.notesPerScale; note++) {
    final ScaleNote scaleNote = getModeScaleNote(key, mode, note);
    ret.add(ScaleChord(scaleNote, _modeChordDescriptorMap[mode]![note]));
  }
  return ret;
}

ScaleChord getModeTriad(MajorKey key, Mode mode, int note) {
  final int limitedNote = note % MusicConstants.notesPerScale;
  final ScaleNote scaleNote = getModeScaleNote(key, mode, limitedNote);
  return ScaleChord(scaleNote, _modeChordDescriptorMap[mode]![limitedNote]);
}
