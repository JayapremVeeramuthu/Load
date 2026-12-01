
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loadlink/features/customer/presentation/pages/profile_setup_page.dart';
class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  static const Color purple = Color(0xFF6500A8);
  static const Color dark = Color(0xFF25203A);
  static const Color muted = Color(0xFF858094);
  static const Color lavender = Color(0xFFF4EEFF);

  String selectedLanguage = 'English';

  final List<Map<String, dynamic>> languages = [
    {
      'name': 'English',
      'native': 'English',
      'symbol': 'En',
      'description': 'Book freight & manage enterprise operations.',
    },
    {
      'name': 'Hindi',
      'native': 'हिन्दी',
      'symbol': 'हि',
      'description': 'आसानी से अपने परिवहन का प्रबंधन करें।',
    },
    {
      'name': 'Kannada',
      'native': 'ಕನ್ನಡ',
      'symbol': 'ಕ',
      'description': 'ಸರಳವಾಗಿ ಸಾಗಣೆಯನ್ನು ನಿರ್ವಹಿಸಿ.',
    },
    {
      'name': 'Tamil',
      'native': 'தமிழ்',
      'symbol': 'த',
      'description': 'எளிதாக உங்கள் சரக்குகளை நிர்வகிக்கவும்.',
    },
    {
      'name': 'Telugu',
      'native': 'తెలుగు',
      'symbol': 'తె',
      'description': 'మీ రవాణాను సులభంగా నిర్వహించండి.',
    },
    {
      'name': 'Malayalam',
      'native': 'മലയാളം',
      'symbol': 'മ',
      'description': 'നിങ്ങളുടെ ചരക്കുകൾ എളുപ്പത്തിൽ നിയന്ത്രിക്കൂ.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TOP BAR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: lavender,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.headphones_rounded,
                                size: 15,
                                color: purple,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Listen in English',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: purple,
                                ),
                              ),
                            ],
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Skip selected'),
                              ),
                            );
                          },
                          child: Text(
                            'Skip',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // HERO BANNER
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFEDE5FF),
                            Color(0xFFF9F4FF),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFE3C9),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    'MULTILINGUAL FLEET',
                                    style: GoogleFonts.poppins(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF96501C),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  'Choose Language',
                                  style: GoogleFonts.poppins(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                    color: dark,
                                    height: 1.2,
                                  ),
                                ),

                                const SizedBox(height: 3),

                                Text(
                                  'अपनी पसंदीदा भाषा चुनें',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: dark,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  'You can change this anytime in profile settings.',
                                  style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    color: muted,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 5),

                          Container(
                            height: 95,
                            width: 75,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.language_rounded,
                              size: 54,
                              color: purple,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // LANGUAGE LIST
                    ...languages.map((language) {
                      final bool isSelected =
                          selectedLanguage == language['name'];

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedLanguage = language['name'];
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(bottom: 9),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(
                              color: isSelected
                                  ? purple.withOpacity(0.25)
                                  : const Color(0xFFECEAF1),
                              width: isSelected ? 1.3 : 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.025),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // LANGUAGE SYMBOL
                              Container(
                                height: 39,
                                width: 39,
                                decoration: BoxDecoration(
                                  color: lavender,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  language['symbol'],
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: purple,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // LANGUAGE DETAILS
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          language['native'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: dark,
                                          ),
                                        ),

                                        if (language['name'] !=
                                            language['native']) ...[
                                          const SizedBox(width: 5),
                                          Text(
                                            language['name'],
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: muted,
                                            ),
                                          ),
                                        ],

                                        if (isSelected) ...[
                                          const SizedBox(width: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 7,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE4F5EE),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              'Active',
                                              style: GoogleFonts.poppins(
                                                fontSize: 8,
                                                fontWeight: FontWeight.w700,
                                                color: const Color(0xFF08764C),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),

                                    const SizedBox(height: 2),

                                    Text(
                                      language['description'],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                        fontSize: 9,
                                        color: muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              // SELECTION INDICATOR
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                height: 20,
                                width: 20,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? purple
                                      : const Color(0xFFE4EDFF),
                                  shape: BoxShape.circle,
                                ),
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 13,
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 5),

                    // LANGUAGE SUPPORT NOTE
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: lavender,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.support_agent_rounded,
                            color: purple,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '24/7 dedicated dispatch operator assistance is available in all 6 regional languages.',
                              style: GoogleFonts.poppins(
                                fontSize: 9,
                                color: muted,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOTTOM CONTINUE BUTTON
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SizedBox(
                height: 54,
                child: ElevatedButton(
                 onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ProfileSetupPage(),
    ),
  );
},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'CONTINUE / आगे बढ़ें',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 17,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
