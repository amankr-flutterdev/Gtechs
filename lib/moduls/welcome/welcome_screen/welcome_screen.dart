import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/size/gf_size.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gtech_academy/moduls/login/login_screen/login_screen.dart';
import '../welcome_controller/welcome_controller.dart';

class WelcomeScreen extends GetWidget<WelcomeController> {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE3F2FD),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),
        
                Column(
                  children: [
                    Image.asset(
                      "assets/image/welcome.png",
                      height: 400,
                      fit: BoxFit.contain,
                    ),
        
                    const SizedBox(height: 20),
        
                    Text(
                      "Welcome to",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff1F2937),
                      ),
                    ),
        
                    const SizedBox(height: 8),
        
                    Text(
                      "GTechs Academy!",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff2563EB),
                      ),
                    ),
        
                    const SizedBox(height: 18),
        
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        "Your all-in-one platform to learn\nin demand skills from industry\nexperts and build your dream career.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          height: 1.7,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
        
                    const SizedBox(height: 60),
        
                    Obx(
                          () => InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: controller.isLoading.value
                            ? null
                            : controller.onGetStarted,
                        child: Container(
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
                                color: Color(0xFF0F5BFF).withOpacity(0.35),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Center(
                            child: controller.isLoading.value
                                ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation(Colors.white),
                              ),
                            )
                                : const Text(
                              "Continue",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
        
                    const SizedBox(height: 18),
                    const SizedBox(height: 75),
        
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        children: const [
                          TextSpan(
                            text: "Learn Today, ",
                            style: TextStyle(color: Color(0xff1F2937)),
                          ),
                          TextSpan(
                            text: "Lead Tomorrow.",
                            style: TextStyle(color: Color(0xff2563EB)),
                          ),
                        ],
                      ),
                    ),
        
                    const SizedBox(height: 25),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
