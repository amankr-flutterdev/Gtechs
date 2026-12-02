import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../login_controller/login_controller.dart';

class LoginScreen extends GetWidget<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Agar LoginBinding use kar rahe ho to Get.put() ki zarurat nahi.
    // Agar Binding nahi hai, tab ise uncomment kar sakte ho.
    // Get.put(LoginController());

    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFE3F2FD),

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        elevation: 0,
        scrolledUnderElevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              padding: const EdgeInsets.symmetric(horizontal: 24),

              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),

                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const SizedBox(height: 10),

                      // ==================================================
                      // TITLE
                      // ==================================================
                      Text(
                        "Enter Your",
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      Text(
                        "Mobile number",
                        style: GoogleFonts.poppins(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF2563EB),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Please enter your mobile number\nto continue learning.",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      const SizedBox(height: 40),

                      // ==================================================
                      // MOBILE NUMBER
                      // ==================================================
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          // ==============================================
                          // +91
                          // ==============================================
                          Container(
                            height: 52,

                            padding: const EdgeInsets.symmetric(horizontal: 16),

                            alignment: Alignment.center,

                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: Text(
                              "+91",
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          // ==============================================
                          // MOBILE INPUT
                          // ==============================================
                          Expanded(
                            child: Container(
                              height: 52,

                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: TextField(
                                controller: controller.mobileController,

                                keyboardType: TextInputType.phone,

                                textInputAction: TextInputAction.done,

                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,

                                  LengthLimitingTextInputFormatter(10),
                                ],

                                maxLength: 10,

                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),

                                decoration: InputDecoration(
                                  counterText: "",

                                  hintText: "Enter mobile number",

                                  hintStyle: GoogleFonts.poppins(
                                    color: Colors.grey.shade400,
                                    fontSize: 14,
                                  ),

                                  border: InputBorder.none,

                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // ==================================================
                      // GET OTP
                      // ==================================================
                      Obx(() {
                        final bool isButtonActive =
                            controller.isNumberEntered.value;

                        final bool isLoading = controller.isLoading.value;

                        return InkWell(
                          borderRadius: BorderRadius.circular(14),

                          onTap: (isButtonActive && !isLoading)
                              ? () async {
                                  controller.isLoading.value = true;

                                  try {
                                    await Future.delayed(
                                      const Duration(milliseconds: 500),
                                    );

                                    controller.onContinue();
                                  } finally {
                                    controller.isLoading.value = false;
                                  }
                                }
                              : null,

                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),

                            opacity: isButtonActive ? 1.0 : 0.5,

                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),

                              height: 56,
                              width: double.infinity,

                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0xFF2A6CFF),
                                    Color(0xFF0F5BFF),
                                  ],
                                ),

                                borderRadius: BorderRadius.circular(14),

                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF0F5BFF,
                                    ).withOpacity(0.35),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),

                              child: Center(
                                child: isLoading
                                    ? const SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                        ),
                                      )
                                    : Text(
                                        isButtonActive ? "Get OTP" : "Continue",
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 24),

                      // ==================================================
                      // OR CONTINUE WITH
                      // ==================================================
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade600)),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              "or continue with",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ),

                          Expanded(child: Divider(color: Colors.grey.shade600)),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // ==================================================
                      // GOOGLE SIGN IN
                      // ==================================================
                      GestureDetector(
                        onTap: controller.signInWithGoogle,

                        child: Container(
                          width: double.infinity,
                          height: 50,

                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade600),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Image.asset(
                                'assets/image/google.png',
                                height: 25,
                              ),

                              const SizedBox(width: 10),

                              Flexible(
                                child: Text(
                                  "Continue with Google",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // ==================================================
                      // RESPONSIVE SPACE
                      // ==================================================
                      const Spacer(),

                      // ==================================================
                      // BOTTOM MESSAGE
                      // ==================================================
                      Padding(
                        padding: const EdgeInsets.only(top: 25),
                        child: Center(
                          child: Text(
                            "We will send you an OTP to verify\n"
                            "your account.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
