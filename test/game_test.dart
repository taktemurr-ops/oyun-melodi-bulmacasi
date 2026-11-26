import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_melodi_bulmacasi/oyun_melodi_bulmacasi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(melodiBulmacasiConfig.title.length, 33);
    expect(melodiBulmacasiConfig.tagline.length, 33);
    for (final s in melodiBulmacasiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(melodiBulmacasiConfig.gameId, melodiBulmacasiId);
    expect(melodiBulmacasiRules.gameId, melodiBulmacasiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(melodiBulmacasiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: melodiBulmacasiId, optionalMechanics: melodiBulmacasiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(melodiBulmacasiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
