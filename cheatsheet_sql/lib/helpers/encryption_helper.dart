import 'package:encrypt/encrypt.dart';

class EncryptionHelper {
  static final key = Key.fromLength(32);
  static final iv = IV.fromLength(16);

  static final encrypter = Encrypter(AES(key));

  static String encryptText(String plainText) {
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base64;
  }

  static String decryptText(String encryptedText) {
    final decrypted = encrypter.decrypt64(encryptedText, iv: iv);
    return decrypted;
  }
}
