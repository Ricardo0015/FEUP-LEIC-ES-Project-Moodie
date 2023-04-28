import 'package:moodie/models/mood.dart';

final List<Mood> moods = [
  Mood("Funny", 0xffAF9300, 0xffCFB942, 0xffEFE614),
  Mood("Gorey", 0xff8D2929, 0xffC34141, 0xffE51F1F),
  Mood("Sad", 0xff0D0B83, 0xff3578A8, 0xff1914E9),
  Mood("Steamy", 0xff96157A, 0xffB02091, 0xffEE13BE),
  Mood("Heartwarming", 0xff632C50, 0xff8A548D, 0xff946B97)
]..sort((a, b) => a.getMoodName().compareTo(b.getMoodName()));

Mood getMood(String moodName) => moods.firstWhere((mood) => mood.getMoodName() == moodName);
