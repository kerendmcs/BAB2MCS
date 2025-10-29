import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class AppProvider extends ChangeNotifier {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  final firebaseApp = FirebaseAuth.instance;
  bool visilityIcon = true;
  final String hintUsername = "Enter Your Email";
  final String hintPassword = "Enter Your Password";
  final String buttonText = "Login";
  final Color? backroundCollor = Colors.white12;
  final Color? iconCollor = Colors.blueGrey;

  final titleFontStyle = GoogleFonts.oswald(
    fontSize: 17,
    color: const Color.fromARGB(137, 80, 78, 78),
  );
  final hintFontStyle = GoogleFonts.oswald(
    fontSize: 14,
    color: const Color.fromARGB(136, 194, 105, 105),
  );
  final buttonFontStyle = GoogleFonts.oswald(
    fontSize: 14,
    color: Colors.white10,
    fontWeight: FontWeight.bold,
  );
  final universalFontStyle = GoogleFonts.oswald(
    fontSize: 14,
    color: Colors.black12,
  );

  get visibilityUcon => null;

  // Method login Firebase

  Future loginToApp(String username, String password) async {
    try {
      UserCredential userCredential = await firebaseApp
          .signInWithEmailAndPassword(email: username, password: password);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future logoutAccount() async {
    await firebaseApp.signOut();
  }

  Future validationForm(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      notifyListeners();
      try {
        await loginToApp(username.text, password.text);
      } catch (e) {
        showDialog(
          context: context,
          builder: (builder) {
            return AlertDialog(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Login Failed"),
                  SizedBox(width: 10),
                  LottieBuilder.asset(
                    height: MediaQuery.of(context).size.width / 6,
                    width: MediaQuery.of(context).size.width / 6,
                    "assets/lottie_failed_animation.json",
                    repeat: true,
                  ),
                ],
              ),
              content: Text(
                "Silahkan Masukkan Username dan Password yang Benar",
                textAlign: TextAlign.center,
              ),
            );
          },
        );
      }
    }
    // Methot Reset Form
    void resetForm() {
      username.clear();
      password.clear();
      formKey.currentState!.reset();
      notifyListeners();
    }
  }
}
