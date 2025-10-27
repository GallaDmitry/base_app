import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  final int id;
  final String email;
  final String userName;
  final String accessToken;
  final String? name;
  final String? surname;
  final String? phone;
  final String? imageUrl;
  final String? rememberMeToken;

  const AppUser({
    required this.id,
    required this.email,
    required this.userName,
    required this.accessToken,
    this.name,
    this.surname,
    this.phone,
    this.imageUrl,
    this.rememberMeToken,
  });

  bool get isGuest => id == -1;

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'],
      email: json['email'],
      userName: json['username'],
      accessToken: json['personal_access_token'],
      name: json['name'],
      surname: json['surname'],
      phone: json['phone'],
      imageUrl: json['image_url'],
      rememberMeToken: json['remember_token'],
    );
  }

  factory AppUser.guest() {
    return const AppUser(
      id: -1,
      email: '',
      userName: '',
      accessToken: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': userName,
      'personal_access_token': accessToken,
      'name': name,
      'surname': surname,
      'phone': phone,
      'image_url': imageUrl,
      'remember_token': rememberMeToken,
    };
  }

  @override
  List<Object?> get props =>
      [id, email, userName, name, surname, phone, imageUrl];
}
