
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loadlink/features/customer/presentation/pages/language_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  static const Color purple = Color(0xFF6841D9);
  static const Color dark = Color(0xFF201A32);
  static const Color muted = Color(0xFF898496);
  static const Color lavender = Color(0xFFF2EEFF);

  String selectedRole = 'Customer';
  bool otpSent = false;

  final List<Map<String, dynamic>> roles = [
    {
      'name': 'Customer',
      'icon': Icons.person_outline_rounded,
      'description': 'Book loads',
    },
    {
      'name': 'Driver',
      'icon': Icons.local_shipping_outlined,
      'description': 'Manage trips',
    },
  ];

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  void sendOtp() {
    FocusScope.of(context).unfocus();

    final phone = phoneController.text.trim();

    if (phone.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 10-digit mobile number'),
        ),
      );
      return;
    }

    setState(() {
      otpSent = true;
      otpController.clear();
    });
  }

  void changeNumber() {
    setState(() {
      otpSent = false;
      otpController.clear();
    });
  }

  void verifyOtp() {
    FocusScope.of(context).unfocus();

    if (otpController.text.trim().length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the 6-digit OTP'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LanguagePage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BRAND HEADER
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 20, 25, 20),
                child: Row(
                  children: [
                    Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        color: purple,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.local_shipping_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Text(
                      'LoadLink',
                      style: GoogleFonts.poppins(
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: dark,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: lavender,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.shield_outlined,
                            color: purple,
                            size: 15,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Secure',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: purple,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // HERO IMAGE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: SizedBox(
                    height: 210,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?auto=format&fit=crop&w=1200&q=85',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: lavender,
                              child: const Icon(
                                Icons.local_shipping_rounded,
                                size: 90,
                                color: purple,
                              ),
                            );
                          },
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 20,
                          bottom: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'MOVE SMARTER.',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Every load, connected.',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // LOGIN CONTENT
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 28, 25, 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome aboard!',
                      style: GoogleFonts.poppins(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: dark,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      otpSent
                          ? 'Verify your mobile number to continue.'
                          : 'Choose your account type to continue.',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: muted,
                      ),
                    ),

                    const SizedBox(height: 23),

                    // ROLE SELECTION
                    Text(
                      'CONTINUE AS',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                        color: dark,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: roles.map((role) {
                        final bool isSelected =
                            selectedRole == role['name'];

                        return Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedRole = role['name'];
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                                horizontal: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? purple : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected
                                      ? purple
                                      : const Color(0xFFE9E5F0),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    role['icon'],
                                    size: 25,
                                    color: isSelected ? Colors.white : purple,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    role['name'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected ? Colors.white : dark,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    role['description'],
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      fontSize: 8,
                                      color: isSelected
                                          ? Colors.white70
                                          : muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 25),

                    // MOBILE NUMBER
                    Text(
                      'MOBILE NUMBER',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                        color: dark,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      height: 62,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF9FC),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFE9E5F0),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.phone_iphone_rounded,
                            color: purple,
                            size: 21,
                          ),
                          const SizedBox(width: 13),
                          Text(
                            '+91',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: dark,
                            ),
                          ),
                          const SizedBox(width: 13),
                          Container(
                            height: 25,
                            width: 1,
                            color: const Color(0xFFE0DCE8),
                          ),
                          const SizedBox(width: 13),
                          Expanded(
                            child: TextField(
                              controller: phoneController,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              readOnly: otpSent,
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                color: dark,
                              ),
                              decoration: InputDecoration(
                                hintText: '00000 00000',
                                counterText: '',
                                border: InputBorder.none,
                                hintStyle: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: const Color(0xFFB9B5C2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // OTP PANEL
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: otpSent
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 25),

                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFAF9FC),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: const Color(0xFFE9E5F0),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            height: 42,
                                            width: 42,
                                            decoration: BoxDecoration(
                                              color: lavender,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: const Icon(
                                              Icons.mark_email_read_outlined,
                                              color: purple,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'OTP Verification',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w700,
                                                    color: dark,
                                                  ),
                                                ),
                                                Text(
                                                  'Enter your 6-digit code',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 11,
                                                    color: muted,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 20),

                                      Text(
                                        'Enter verification code',
                                        style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: dark,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      TextField(
                                        controller: otpController,
                                        keyboardType: TextInputType.number,
                                        maxLength: 6,
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.poppins(
                                          fontSize: 23,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 12,
                                          color: purple,
                                        ),
                                        decoration: InputDecoration(
                                          counterText: '',
                                          hintText: '------',
                                          hintStyle: GoogleFonts.poppins(
                                            fontSize: 22,
                                            letterSpacing: 8,
                                            color: const Color(0xFFC9C3D3),
                                          ),
                                          filled: true,
                                          fillColor: Colors.white,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            vertical: 15,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            borderSide: const BorderSide(
                                              color: Color(0xFFE9E5F0),
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            borderSide: const BorderSide(
                                              color: purple,
                                              width: 1.5,
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 12),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Demo: OTP resend requested',
                                                  ),
                                                ),
                                              );
                                            },
                                            child: Text(
                                              'Resend OTP',
                                              style: GoogleFonts.poppins(
                                                color: purple,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: changeNumber,
                                            child: Text(
                                              'Change number',
                                              style: GoogleFonts.poppins(
                                                color: muted,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),

                    const SizedBox(height: 22),

                    // ACTION BUTTON
                    SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: otpSent ? verifyOtp : sendOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: purple,
                          foregroundColor: Colors.white,
                          elevation: 4,
                          shadowColor: purple.withOpacity(0.25),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              otpSent ? 'Verify & Continue' : 'Send OTP',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              otpSent
                                  ? Icons.verified_rounded
                                  : Icons.arrow_forward_rounded,
                              size: 19,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Center(
                      child: Text(
                        'SIMPLE. SMART. CONNECTED.',
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          letterSpacing: 1.3,
                          color: muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Center(
                      child: Text(
                        'By continuing, you agree to our\nTerms of Service and Privacy Policy.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          height: 1.8,
                          color: muted,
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
    );
  }
}
