import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';

class Check5GivenWidgets extends Given5WithWorld<String, String, String, String,
    String, FlutterWorld> {
  @override
  Future<void> executeStep(String input1, String input2, String input3,
      String input4, String input5) async {
    final widget1 = find.byValueKey(input1);
    final widget2 = find.byValueKey(input2);
    final widget3 = find.byValueKey(input3);
    final widget4 = find.byValueKey(input4);
    final widget5 = find.byValueKey(input5);

    bool widget1Exists =
        await FlutterDriverUtils.isPresent(world.driver, widget1);
    bool widget2Exists =
        await FlutterDriverUtils.isPresent(world.driver, widget2);
    bool widget3Exists =
        await FlutterDriverUtils.isPresent(world.driver, widget3);
    bool widget4Exists =
        await FlutterDriverUtils.isPresent(world.driver, widget4);
    bool widget5Exists =
        await FlutterDriverUtils.isPresent(world.driver, widget5);

    expect(widget1Exists, true);
    expect(widget2Exists, true);
    expect(widget3Exists, true);
    expect(widget4Exists, true);
    expect(widget5Exists, true);
  }

  @override
  RegExp get pattern => RegExp(
      r"I have {string} and {string} and {string} and {string} and {string}");
}
