import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'language_provider.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  static const _langs = [
    {'code': 'en', 'label': 'ENGLISH'},
    {'code': 'hi', 'label': 'हिन्दी'},
    {'code': 'ta', 'label': 'தமிழ்'},
    {'code': 'kn', 'label': 'ಕನ್ನಡ'},
    {'code': 'te', 'label': 'తెలుగు'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        // color: Colors.white, // button background
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          // value: selected,

          /* ───────────  colors  ─────────── */
          dropdownColor: Colors.black, // popup menu background
          iconEnabledColor: Colors.white, // default icons (if any)
          icon: SvgPicture.asset(
            'assets/app_images/translate.svg',
            height: 22,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          style: const TextStyle(
            // text inside the button
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),

          /* ───────────  behaviour  ─────────── */
          onChanged:
              (c) => context.read<LanguageProvider>().setLocale(Locale(c!)),

          items:
              _langs
                  .map(
                    (m) => DropdownMenuItem<String>(
                      value: m['code'],
                      child: Text(
                        m['label']!,
                        style: const TextStyle(
                          // text inside the popup
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                  .toList(),
        ),
      ),
    );
  }
}
