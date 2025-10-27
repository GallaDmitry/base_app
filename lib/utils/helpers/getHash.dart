import 'package:bcrypt/bcrypt.dart';

String getHash(String password) {
  return BCrypt.hashpw(password, BCrypt.gensalt());
}