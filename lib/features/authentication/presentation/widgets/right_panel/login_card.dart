import 'package:flutter/material.dart';
import 'dart:ui';
import '../right_panel/header_section.dart';
import '../right_panel/mobile_field.dart';
import '../right_panel/identify_section.dart';
import '../right_panel/qr_section.dart';
import '../right_panel/security_banner.dart';
import '../right_panel/login_button.dart';

class LoginCard extends StatefulWidget {
  const LoginCard({super.key});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  // This variable tracks if the mobile number is valid
  bool _isMobileValid = false;
  bool _isIdentifyValid = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, minWidth: 280),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.3),
                    Colors.white.withOpacity(0.1),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.5),
                  width: 1.6,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 25,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const HeaderSection(),
                  const SizedBox(height: 6),
                  const QrLoginSection(),
                  const SizedBox(height: 25),

                  MobileField(
                    onValidationChanged: (isValid) {
                      setState(() {
                        _isMobileValid = isValid;
                      });
                    },
                  ),

                  const SizedBox(height: 12),

                  IdentifySection(
                    onValidationChanged: (isValid) {
                      setState(() => _isIdentifyValid = isValid);
                    },
                  ),

                  const SizedBox(height: 30),
                  const SecurityBanner(),
                  const SizedBox(height: 18),

                  
                  LoginButton(isEnabled: _isMobileValid && _isIdentifyValid,),

                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
