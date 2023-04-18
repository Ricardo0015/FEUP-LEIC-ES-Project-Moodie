import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';

class CheckThenWidget extends Then1WithWorld<String, FlutterWorld> {
  @override
  Future<void> executeStep(String input1) async {
    final widget1 = find.byValueKey(input1);

    bool widget1Exists =
        await FlutterDriverUtils.isPresent(world.driver, widget1);

    expect(widget1Exists, true);
  }

  @override
  RegExp get pattern => RegExp(r"I have {string} on screen");
}
