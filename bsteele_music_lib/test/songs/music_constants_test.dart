import 'package:bsteele_music_lib/songs/music_constants.dart';
import 'package:logger/logger.dart';
import 'package:test/test.dart';

void main() {
  Logger.level = Level.info;

  test('diatonics test', () {
    {
      List<Diatonic> list = parseTest('I iv V I');
      expect(list[0].isMajor(), true);
      expect(list[1].isMajor(), false);
      expect(list[2].isMajor(), true);
      expect(list[3].isMajor(), true);
    }

    expect(Diatonic.major_I.scaleOffset, 0);
    expect(Diatonic.minor_III.scaleOffset, 2);
    expect(Diatonic.major_IV.scaleOffset, 3);
    expect(Diatonic.major_vii.scaleOffset, 6);

    for (Diatonic d in majorDiatonics) {
      List<Diatonic> list = parseTest(d.label);
      assert(list.first == d);
    }
    for (Diatonic d in minorDiatonics) {
      List<Diatonic> list = parseTest(d.label);
      assert(list.first == d);
    }

    for (Diatonic d0 in Diatonic.values) {
      for (Diatonic d1 in Diatonic.values) {
        for (Diatonic d2 in Diatonic.values) {
          List<Diatonic> list = parseTest('${d0.label} ${d1.label} ${d2.label}');
          assert(list.length == 3);
          assert(list[0] == d0);
          assert(list[1] == d1);
          assert(list[2] == d2);
        }
      }
    }
  });
}

List<Diatonic> parseTest(String s) {
  print(s);
  List<Diatonic> list = Diatonic.parse(s);
  assert(s == list.map<String>((e) => e.label).toString().replaceAll(extrasRegExp, ''));
  return list;
}

RegExp extrasRegExp = RegExp(r'[,()]');
