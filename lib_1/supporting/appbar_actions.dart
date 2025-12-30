import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../home.dart';
import '../main.dart';

class AppBarActions extends StatelessWidget {
  final String packageName;

  const AppBarActions({super.key, required this.packageName});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);

    try {
      if (!await launchUrl(uri, mode: LaunchMode.platformDefault)) {
        if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          throw 'No app can open this URL.';
        }
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
      ScaffoldMessenger.of(
        navigatorKey.currentContext!,
      ).showSnackBar(const SnackBar(content: Text('Could not open the link.')));
    }
  }

  void _shareApp(BuildContext context) {
    String shareLink;
    if (Platform.isAndroid) {
      shareLink = 'https://play.google.com/store/apps/details?id=$packageName';
    } else if (Platform.isIOS) {
      shareLink = 'https://apps.apple.com/app/id6744365836';
    } else {
      shareLink = 'https://pixoplayusa.com';
    }
    Share.share('Check out this awesome app: $shareLink');
  }

  void _showLicenseDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            backgroundColor: const Color(0xFF0C1826),
            title: const Text(
              'License Details',
              style: TextStyle(color: Colors.white),
            ),
            content: const SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'Note',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'This app features licensed content from Storyblocks, Envato, and Freepik.\n\n'
                    'All assets meet copyright standards for secure and compliant use.',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Pregnancy Tracker Pro',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
    );
  }

  void _showAboutUsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            backgroundColor: const Color(0xFF0C1826),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text(
              'About Us',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  const Text(
                    'Welcome to PixoPlay',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'With over 11 years of experience, PixoPlay delivers exceptional mobile applications and digital solutions. '
                    'We provide high-quality apps with innovative design and reliable development practices.',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'For custom projects or questions, contact us:',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  _buildContactRow(Icons.email, 'avinash@pixoplayusa.com'),
                  _buildContactRow(FontAwesomeIcons.whatsapp, '+919885731220'),
                  const SizedBox(height: 12),
                  const Text(
                    'Thank you for considering PixoPlay.',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Close',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }

  static Widget _buildContactRow(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.copy, color: Colors.white70, size: 20),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: text));
            ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
              SnackBar(content: Text('$text copied to clipboard')),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      icon: const Icon(Icons.more_vert, color: Colors.white),
      onSelected: (value) {
        switch (value) {
          case 0:
            _showLicenseDetailsDialog(context);
            break;
          case 1:
            _launchURL('https://pixoplayusa.com/privacy.html');
            break;
          case 2:
            _launchURL('https://pixoplayusa.com/terms.html');
            break;
          case 3: // ✅ More Apps → Tab 4
            final state = HomeScreen.globalKey.currentState;
            if (state != null && state.mounted) {
              state.tabController.animateTo(4);
            }
            break;
          case 4:
            final url =
                Platform.isAndroid
                    ? 'https://play.google.com/store/apps/details?id=$packageName'
                    : 'https://apps.apple.com/app/id6744365836';
            _launchURL(url);
            break;
          case 5:
            _shareApp(context);
            break;
          case 6:
            _showAboutUsDialog(context);
            break;
        }
      },
      itemBuilder:
          (_) => const [
            PopupMenuItem<int>(value: 0, child: Text("License Details")),
            PopupMenuItem<int>(value: 1, child: Text("Privacy Policy")),
            PopupMenuItem<int>(value: 2, child: Text("Terms")),
            // PopupMenuItem<int>(value: 3, child: Text("More Apps")),
            PopupMenuItem<int>(value: 4, child: Text("Rate Now")),
            PopupMenuItem<int>(value: 5, child: Text("Share")),
            PopupMenuItem<int>(value: 6, child: Text("About Us")),
          ],
    );
  }
}
