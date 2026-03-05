import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../../utils/responsive.dart';
import '../widgets/left_panel/left_panel.dart';
import '../widgets/right_panel/login_right_panel.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginResponsiveLayout extends StatefulWidget {
  const LoginResponsiveLayout({super.key});

  @override
  State<LoginResponsiveLayout> createState() => _LoginResponsiveLayoutState();
}

class _LoginResponsiveLayoutState extends State<LoginResponsiveLayout> {
  Future<void> _openLink() async {
    final Uri url = Uri.parse(
      'https://v.hdfc.bank.in/htdocs/common/cookie-policy/cookie-policy.html',
    );

    if (!await launchUrl(url, webOnlyWindowName: '_blank')) {
      throw Exception('Could not Load $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: AppBar(
          backgroundColor: Color.fromARGB(255, 11, 23, 59),
          title: Image.asset(
            "assets/images/hdfc_logo.png",
            width: 120,
            height: 120,
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          if (Responsive.isDesktop(context)) {
            return Row(
              children: const [
                Expanded(flex: 4, child: LeftPanel()),
                Expanded(flex: 5, child: LoginRightPanel()),
              ],
            );
          }

          return Column(
            children: const [
              SizedBox(
                // height: 170, // header height
                child: LeftPanel(),
              ),
              Expanded(child: LoginRightPanel()),
            ],
          );
        },
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        color: const Color.fromARGB(255, 34, 47, 86),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              const TextSpan(
                text:
                    " 🍪 We use cookies to enhance your digital banking experience. "
                    "By browsing this site, you agree to our use of cookies. ",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              TextSpan(
                text: "View cookie policy",
                style: const TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w400,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    _openLink();
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
