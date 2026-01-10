import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../i18n/strings.g.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    final currentLocale = LocaleSettings.currentLocale;

    final List<Map<String, dynamic>> languages = [
      {'locale': AppLocale.en, 'name': 'English US'},
      {'locale': AppLocale.ar, 'name': 'العربية'},
      {'locale': AppLocale.es, 'name': 'Español'},
      {'locale': AppLocale.fr, 'name': 'Français'},
      {'locale': AppLocale.hi, 'name': 'हिंदी'},
      {'locale': AppLocale.ja, 'name': '日本語'},
      {'locale': AppLocale.ko, 'name': '한국인'},
      {'locale': AppLocale.pl, 'name': 'Polski'},
      {'locale': AppLocale.pt, 'name': 'Português'},
      {'locale': AppLocale.ro, 'name': 'Română'},
      {'locale': AppLocale.th, 'name': 'ภาษาไทย'},
      {'locale': AppLocale.tr, 'name': 'Türkçe'},
    ];

    return Scaffold(
      appBar: customAppbar(context: context, title: context.t.profile.general.language),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: languages.length,
                separatorBuilder: (context, index) => SizedBox(height: 24),
                itemBuilder: (context, index) {
                  final language = languages[index];
                  final AppLocale locale = language['locale'];
                  final String name = language['name'];
                  final bool isSelected = currentLocale == locale;

                  return GestureDetector(
                    onTap: () async {
                      // Save locale preference first and ensure it's committed
                      final prefs = await SharedPreferences.getInstance();
                      final saved = await prefs.setString('selected_locale', locale.languageCode);
                      debugPrint('Saved locale to SharedPreferences: ${locale.languageCode}, success: $saved');
                      
                      // Verify it was saved
                      final verify = prefs.getString('selected_locale');
                      debugPrint('Verified saved locale: $verify');
                      
                      // Then set the locale
                      await LocaleSettings.setLocale(locale);
                      debugPrint('Locale set to: ${locale.languageCode}, current: ${LocaleSettings.currentLocale.languageCode}');
                      
                      // Force rebuild of the entire app
                      if (mounted) {
                        setState(() {});
                        // Navigate back to refresh the app
                       Navigator.pop(context);
                      }
                    },
                    child: Container(
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          Expanded(
                            child: MyText(
                              text: name,
                              size: 16,
                              weight: FontWeight.w500,
                              color: kAppTextColor,
                            ),
                          ),
                          if (isSelected)
                            Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black, // Check/circle background
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.check,
                                size: 12,
                                color: Colors.white,
                              ),
                            )
                          else
                            Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: kAppGreyColor.withValues(alpha: 0.5),
                                  width: 1.5,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
