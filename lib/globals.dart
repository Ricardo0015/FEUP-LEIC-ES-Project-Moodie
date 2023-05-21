import 'package:moodie/models/mood.dart';

final List<Mood> moods = [
  Mood("Funny", 0xffD8CB3F,0xffEFE256, 0xfff5ee9e),
  Mood("Scary",0xffB84232 ,0xffDC4A36, 0xffEE6352),
  Mood("Sad", 0xff407D8B,0xff4099AD, 0xff4fb0c6),
  Mood("Weird", 0xff8EC46E,0xffA8DA8B, 0xffcae7b9),
  Mood("Heartfelt", 0xffBB6FB5,0xffD28ACC, 0xffE2AFDE)
]..sort((a, b) => a.getMoodName().compareTo(b.getMoodName()));

Mood getMood(String moodName) => moods.firstWhere((mood) => mood.getMoodName() == moodName);

List<String> getMoodNames() => moods.map((Mood e) => e.getMoodName()).toList();
