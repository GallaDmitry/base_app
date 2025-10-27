import 'package:equatable/equatable.dart';

class AppSettings extends Equatable {
  final String? locale;
  final bool? isDarkMode;

  const AppSettings({
    this.locale,
    this.isDarkMode,
  });

  @override
  List<Object?> get props => [locale, isDarkMode];

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      locale: json['locale'],
      isDarkMode: json['isDarkMode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'locale': locale,
      'isDarkMode': isDarkMode,
    };
  }

  AppSettings copyWith({
    String? locale,
    bool? isDarkMode,
  }) {
    return AppSettings(
      locale: locale ?? this.locale,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}
