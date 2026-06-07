// Exercise 5 - Factory Constructors & Cache
// Goal: Show how factory constructors implement caching / singleton pattern.

class Settings {
  static final Settings _instance = Settings._internal();

  String theme = "Dark Mode";

  Settings._internal();

  factory Settings() {
    return _instance;
  }

  void showSettings() {
    print("Current theme: $theme");
  }
}

void exercise5() {
  print("===== Exercise 5: Factory Constructors & Cache =====");

  Settings settings1 = Settings();
  Settings settings2 = Settings();

  print("settings1 and settings2 are identical: ${identical(settings1, settings2)}");

  settings1.theme = "Light Mode";

  settings2.showSettings();

  print("");
}