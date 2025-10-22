import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// ✅ Ye class Google service account se access token generate karti hai
class GetServerKey {
  Future<String> getServerKeyToken() async {
    try {
      // 🔥 Yahan apna service account file ka path do (json jo Firebase console se download hota hai)
      final serviceAccountFile = File("assets/service-account.json");
      final accountData = jsonDecode(await serviceAccountFile.readAsString());

      final clientEmail = accountData["client_email"];
      final privateKey = accountData["private_key"];

      final header = {
        "alg": "RS256",
        "typ": "JWT",
      };

      final claimSet = {
        "iss": clientEmail,
        "scope": "https://www.googleapis.com/auth/firebase.messaging",
        "aud": "https://oauth2.googleapis.com/token",
        "exp": (DateTime.now().millisecondsSinceEpoch ~/ 1000) + 3600,
        "iat": DateTime.now().millisecondsSinceEpoch ~/ 1000,
      };

      String base64UrlEncode(String input) =>
          base64Url.encode(utf8.encode(input)).replaceAll("=", "");

      final headerEncoded = base64UrlEncode(jsonEncode(header));
      final claimSetEncoded = base64UrlEncode(jsonEncode(claimSet));

      final jwt = "$headerEncoded.$claimSetEncoded";

      // ✅ JWT ko sign karna (RSA256)
      final rsaSigner = Signer(privateKey);
      final signature = rsaSigner.sign(jwt);

      final signedJwt = "$jwt.${base64Url.encode(signature)}";

      final response = await http.post(
        Uri.parse("https://oauth2.googleapis.com/token"),
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {
          "grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
          "assertion": signedJwt,
        },
      );

      final responseData = jsonDecode(response.body);
      if (responseData["access_token"] != null) {
        return responseData["access_token"];
      } else {
        throw Exception("❌ Access token nahi mila: ${response.body}");
      }
    } catch (e) {
      print("❌ Server key generate error: $e");
      rethrow;
    }
  }
}

/// 🔐 RSA Signer (JWT signing ke liye)
class Signer {
  final String privateKey;

  Signer(this.privateKey);

  List<int> sign(String data) {
    // ⚠️ Dart me RSA sign ke liye `package:crypto` direct kaam nahi karta
    // Tumhe `package:pointycastle` add karna hoga pubspec.yaml me
    // dependencies:
    //   pointycastle: ^3.6.2
    //
    // Ab yahan implement karna hoga private key se sign logic
    // Agar chaho to ma tumhe ready made helper code bhi de sakta hoon
    return utf8.encode("fake_signature"); // 🛑 Placeholder, implement needed
  }
}
