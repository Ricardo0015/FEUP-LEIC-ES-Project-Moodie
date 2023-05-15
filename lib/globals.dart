import 'package:moodie/models/mood.dart';

final List<Mood> moods = [
  Mood("Funny", 0xffAF9300, 0xffCFB942, 0xffEFE614),
  Mood("Scary", 0xff8D2929, 0xffC34141, 0xffE51F1F),
  Mood("Sad", 0xff0D0B83, 0xff3578A8, 0xff1914E9),
  Mood("Weird", 0xff126711, 0xff3E8E22, 0xff52A550),
  Mood("Heartfelt", 0xff632C50, 0xff8A548D, 0xff946B97)
]..sort((a, b) => a.getMoodName().compareTo(b.getMoodName()));

Mood getMood(String moodName) => moods.firstWhere((mood) => mood.getMoodName() == moodName);

List<String> getMoodNames() => moods.map((Mood e) => e.getMoodName()).toList();
