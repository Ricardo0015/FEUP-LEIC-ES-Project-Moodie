class Mood{
  late String _moodName;
  late int _lightColor;
  late int _mediumColor;
  late int _darkColor;

  Mood(String moodName, int darkColor, int mediumColor, int lightColor) {
    this._moodName = moodName;
    this._lightColor = lightColor;
    this._mediumColor = mediumColor;
    this._darkColor = darkColor;
  }

  String getMoodName() => _moodName;
  int getLightColor() => _lightColor;
  int getMediumColor() => _mediumColor;
  int getDarkColor() => _darkColor;
}