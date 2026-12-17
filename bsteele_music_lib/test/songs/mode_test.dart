import 'dart:math';

import 'package:bsteele_music_lib/app_logger.dart';
import 'package:bsteele_music_lib/songs/chord_descriptor.dart';
import 'package:bsteele_music_lib/songs/key.dart';
import 'package:bsteele_music_lib/songs/mode.dart';
import 'package:bsteele_music_lib/songs/music_constants.dart';
import 'package:bsteele_music_lib/songs/scale_chord.dart';
import 'package:bsteele_music_lib/songs/scale_note.dart';
import 'package:bsteele_music_lib/util/util.dart';
import 'package:logger/logger.dart';
import 'package:test/test.dart';

void main() {
  Logger.level = Level.info;

  test('test modes', () {
    logger.i('modes:');
    for (var mode in Mode.values) {
      logger.i('  ${mode.name}  ');
      logger.i('     ${mode.chordComponents}');
      logger.i('     ${mode.diatonics.map((e) => e.name)}');
      bool isMajor = Util.startsWithUppercase(mode.diatonics.first.label);
      expect(isMajor, mode.isMajor);
    }
    
    expect(
      Mode.ionian.diatonics.map((e) => e.name).toString(),
      '(I, ii, iii, IV, V, vi, vii)',
    );
    expect(
      Mode.dorian.diatonics.map((e) => e.name).toString(),
      '(i, ii, III, IV, v, vi, VII)',
    );
    expect(
      Mode.phrygian.diatonics.map((e) => e.name).toString(),
      '(i, ii, III, IV, v, VI, vii)',
    );
    expect(
      Mode.lydian.diatonics.map((e) => e.name).toString(),
      '(I, II, iii, iv, V, vi, vii)',
    );
    expect(
      Mode.mixolydian.diatonics.map((e) => e.name).toString(),
      '(I, ii, iii, IV, v, vi, VII)',
    );
    expect(
      Mode.aeolian.diatonics.map((e) => e.name).toString(),
      '(i, ii, III, iv, v, VI, VII)',
    );
    expect(
      Mode.locrian.diatonics.map((e) => e.name).toString(),
      '(i, II, iii, iv, V, VI, vii)',
    );

  });

  test('test triads', () {
    logger.i('triads:');
    for (var key in MajorKey.values) {
      for (var mode in Mode.values) {
        logger.i('$key: ${mode.name}:');
        logger.i('     ${mode.chordComponents}');
        for (int note = 0; note < MusicConstants.notesPerScale; note++) {
          logger.i('     ${key.toMarkup()}: $note: ${mode.chordComponents[note]}: ${getModeTriad(key, mode, note)}');
        }
      }
    }
  });

  test('triad sampling', () {
    expect(
      getModeTriad(MajorKey.Fs, Mode.ionian, 1 - 1),
      ScaleChord(ScaleNote.Fs, ChordDescriptor.major),
    );
    expect(getModeTriad(MajorKey.Fs, Mode.mixolydian, 1 - 1), ScaleChord(ScaleNote.Fs, ChordDescriptor.major));
    expect(
      getModeTriad(MajorKey.Gb, Mode.mixolydian, 1 - 1),
      ScaleChord(ScaleNote.Gb, ChordDescriptor.major),
    );
    expect(getModeTriad(MajorKey.Db, Mode.ionian, 6 - 1), ScaleChord(ScaleNote.Bb, ChordDescriptor.minor));
    expect(getModeTriad(MajorKey.Db, Mode.ionian, 7 - 1), ScaleChord(ScaleNote.C, ChordDescriptor.diminished));
    expect(getModeTriad(MajorKey.Ab, Mode.phrygian, 6 - 1), ScaleChord(ScaleNote.E, ChordDescriptor.major));
    expect(getModeTriad(MajorKey.Ab, Mode.mixolydian, 3 - 1), ScaleChord(ScaleNote.C, ChordDescriptor.diminished));
    expect(getModeTriad(MajorKey.Ab, Mode.mixolydian, 4 - 1), ScaleChord(ScaleNote.Db, ChordDescriptor.major));
    expect(getModeTriad(MajorKey.Ab, Mode.mixolydian, 5 - 1), ScaleChord(ScaleNote.Eb, ChordDescriptor.minor));
    expect(getModeTriad(MajorKey.C, Mode.dorian, 3 - 1), ScaleChord(ScaleNote.Eb, ChordDescriptor.major));
    expect(getModeTriad(MajorKey.F, Mode.locrian, 3 - 1), ScaleChord(ScaleNote.Ab, ChordDescriptor.minor));
    expect(getModeTriad(MajorKey.F, Mode.locrian, 5 - 1), ScaleChord(ScaleNote.B, ChordDescriptor.major));
  });
}
