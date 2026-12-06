import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class WelcomeScreen extends StatelessWidget {
  // 自适应字体大小方法
  double adaptiveFontSize(BuildContext context, {double mobile = 36, double tablet = 40, double desktop = 44}) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 900) return desktop;
    if (width >= 600) return tablet;
    return mobile;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/welcome.png',
                width: 180,
                height: 180,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 15),
              Text(
                'Dailyspark',
                style: TextStyle(fontSize: adaptiveFontSize(context, mobile: 36, tablet: 40, desktop: 44), fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                AppLocalizations.of(context)!.buildBetterHabits,
                style: TextStyle(fontSize: adaptiveFontSize(context, mobile: 36, tablet: 40, desktop: 44), fontWeight: FontWeight.bold, color: Colors.white60),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(horizontal: 60, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/onboarding');
                },
                child: Text('Start', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 