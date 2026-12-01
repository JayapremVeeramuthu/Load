
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileSetupPage extends StatefulWidget {
  const ProfileSetupPage({super.key});

  @override
  State<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends State<ProfileSetupPage> {
  static const Color purple = Color(0xFF6841D9);
  static const Color dark = Color(0xFF201A32);
  static const Color muted = Color(0xFF898496);
  static const Color lavender = Color(0xFFF2EEFF);
  static const Color background = Color(0xFFF8F7FC);

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final businessController = TextEditingController();
  final gstController = TextEditingController();

  String accountType = 'Business';
  bool digitalSignature = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    businessController.dispose();
    gstController.dispose();
    super.dispose();
  }

  TextStyle get labelStyle => GoogleFonts.poppins(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: dark,
      );

  Widget sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: dark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: muted,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget inputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    Widget? suffix,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: labelStyle),
        const SizedBox(height: 8),
        Container(
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFFFAF9FC),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: const Color(0xFFEAE7F0)),
          ),
          child: Row(
            children: [
              const SizedBox(width: 14),
              Icon(icon, size: 18, color: muted),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: dark,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 11,
                      color: const Color(0xFFB7B2C1),
                    ),
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                ),
              ),
              if (suffix != null) suffix,
              const SizedBox(width: 12),
            ],
          ),
        ),
      ],
    );
  }

  Widget accountCard({
    required String title,
    required String description,
    required IconData icon,
    required String value,
    required List<String> tags,
    bool recommended = false,
  }) {
    final selected = accountType == value;

    return GestureDetector(
      onTap: () => setState(() => accountType = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFBF9FF) : Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: selected ? purple : const Color(0xFFEAE7F0),
            width: selected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.025),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (recommended)
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: purple,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'RECOMMENDED',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 43,
                  width: 43,
                  decoration: BoxDecoration(
                    color: selected ? lavender : const Color(0xFFF3F4FA),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: purple,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: selected ? purple : dark,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        description,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: muted,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selected ? purple : const Color(0xFFDAD5E5),
                  size: 21,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? lavender : const Color(0xFFF3F4F8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tag,
                    style: GoogleFonts.poppins(
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      color: selected ? purple : muted,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            color: dark,
                          ),
                        ),
                        Text(
                          'Account Profile Setup',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: dark,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: purple,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.person_outline_rounded,
                            color: Colors.white,
                            size: 19,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // PROGRESS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: lavender,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '● STEP 2 OF 4',
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: purple,
                            ),
                          ),
                        ),
                        Text(
                          'Final Setup',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: muted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: const LinearProgressIndicator(
                        value: 0.5,
                        minHeight: 5,
                        backgroundColor: Color(0xFFE7E3EF),
                        valueColor: AlwaysStoppedAnimation<Color>(purple),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // PAGE TITLE
                    Text(
                      'Setup Your Profile',
                      style: GoogleFonts.poppins(
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Tell us a little about yourself so we can personalize your LoadLink experience.',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: muted,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // PROFILE AVATAR
                    Center(
                      child: Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                height: 94,
                                width: 94,
                                decoration: BoxDecoration(
                                  color: lavender,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'LL',
                                  style: GoogleFonts.poppins(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w700,
                                    color: purple,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -5,
                                right: -5,
                                child: Container(
                                  height: 23,
                                  width: 23,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF27C98A),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: -8,
                                right: -8,
                                child: Container(
                                  height: 36,
                                  width: 36,
                                  decoration: BoxDecoration(
                                    color: purple,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_rounded,
                                    color: Colors.white,
                                    size: 17,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Add a profile picture',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: purple,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // PERSONAL DETAILS
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFEAE7F0),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Personal Information', 
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: dark,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.verified_rounded,
                                    size: 13,
                                    color: Color(0xFF27B87D),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'OTP Verified',
                                    style: GoogleFonts.poppins(
                                      fontSize: 9,
                                      color: const Color(0xFF159768),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          inputField(
                            label: 'Full Legal Name',
                            hint: 'Enter your full name',
                            icon: Icons.person_outline_rounded,
                            controller: nameController,
                          ),
                          const SizedBox(height: 18),
                          inputField(
                            label: 'Official Email',
                            hint: 'name@example.com',
                            icon: Icons.email_outlined,
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ACCOUNT CLASSIFICATION
                    sectionTitle(
                      'Account Classification',
                      'Choose the account type that best describes how you use LoadLink.',
                    ),

                    const SizedBox(height: 15),

                    accountCard(
                      title: 'Individual / Home Shipper',
                      description:
                          'Occasional bookings, personal luggage, single furniture or household moves.',
                      icon: Icons.person_outline_rounded,
                      value: 'Individual',
                      tags: ['Single Bookings', 'UPI / Cash'],
                    ),

                    accountCard(
                      title: 'Business / MSME / Trader',
                      description:
                          'B2B freight, full truckloads and regular business logistics. Suitable for GST invoice requirements.',
                      icon: Icons.business_rounded,
                      value: 'Business',
                      recommended: true,
                      tags: ['Multi-truck Dispatch', 'Monthly Invoicing'],
                    ),

                    // BUSINESS DETAILS
                    if (accountType == 'Business') ...[
                      const SizedBox(height: 14),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: const Color(0xFFEAE7F0),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.apartment_rounded,
                                  color: purple,
                                  size: 20,
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: Text(
                                    'Registered Business Details',
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: dark,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: lavender,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Text(
                                    'GST Profile',
                                    style: GoogleFonts.poppins(
                                      fontSize: 8,
                                      color: purple,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            inputField(
                              label: 'Registered Entity / Trade Name',
                              hint: 'Enter registered business name',
                              icon: Icons.business_outlined,
                              controller: businessController,
                            ),

                            const SizedBox(height: 18),

                            inputField(
                              label: 'GSTIN Identifier',
                              hint: 'Enter 15-digit GSTIN',
                              icon: Icons.receipt_long_outlined,
                              controller: gstController,
                            ),

                            const SizedBox(height: 12),

                            Row(
                              children: [
                                const Icon(
                                  Icons.info_outline_rounded,
                                  size: 15,
                                  color: muted,
                                ),
                                const SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    'GSTIN is optional. You can add it later.',
                                    style: GoogleFonts.poppins(
                                      fontSize: 9,
                                      color: muted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 18),

                    // DIGITAL SIGNATURE
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: lavender,
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(
                          color: const Color(0xFFE5DAFF),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.draw_rounded,
                            size: 23,
                            color: purple,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Digital e-Signature',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: dark,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'Enable digital signing for required documents and agreements.',
                                  style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    height: 1.5,
                                    color: muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: digitalSignature,
                            activeColor: purple,
                            onChanged: (value) {
                              setState(() {
                                digitalSignature = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOTTOM ACTION
            Container(
              padding: const EdgeInsets.fromLTRB(20, 13, 20, 17),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 15,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty ||
                        emailController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please complete your name and email.',
                          ),
                        ),
                      );
                      return;
                    }

                    if (accountType == 'Business' &&
                        businessController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please enter your registered business name.',
                          ),
                        ),
                      );
                      return;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Profile details saved - UI preview'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Save & Continue',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 9),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 19,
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
