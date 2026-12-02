import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../signup_controller/signup_controller.dart';

class SignupScreen extends GetWidget<SignupController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: const Color(0xFFE3F2FD),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
      ),

      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },

        child: SingleChildScrollView(
          keyboardDismissBehavior:
          ScrollViewKeyboardDismissBehavior.onDrag,

          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              // ========================================================
              // HEADER
              // ========================================================

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Create Your",
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight:
                          FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),

                      Text(
                        "Profile",
                        style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight:
                          FontWeight.w700,
                          color:
                          const Color(0xff2563EB),
                        ),
                      ),
                    ],
                  ),

                  // ====================================================
                  // PROFILE IMAGE
                  // ====================================================

                  GestureDetector(
                    onTap:
                    controller.pickAndCropImage,

                    child: Stack(
                      clipBehavior: Clip.none,

                      children: [
                        Obx(
                              () => CircleAvatar(
                            radius: 55,

                            backgroundColor:
                            Colors.grey.shade200,

                            backgroundImage: controller
                                .selectedImagePath
                                .value
                                .isNotEmpty
                                ? FileImage(
                              File(
                                controller
                                    .selectedImagePath
                                    .value,
                              ),
                            )
                                : null,

                            child: controller
                                .selectedImagePath
                                .value
                                .isEmpty
                                ? const Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.grey,
                            )
                                : null,
                          ),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,

                          child: Container(
                            padding:
                            const EdgeInsets.all(7),

                            decoration:
                            const BoxDecoration(
                              color:
                              Color(0xff2563EB),
                              shape:
                              BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ========================================================
              // NAME
              // ========================================================

              _buildTextField(
                controller:
                controller.nameController,
                label: "Full Name",
                icon:
                Icons.person_outline,
              ),

              // ========================================================
              // EMAIL
              // ========================================================

              _buildTextField(
                controller:
                controller.emailController,
                label: "Email Address",
                icon:
                Icons.mail_outline,
                keyboardType:
                TextInputType.emailAddress,
              ),

              // ========================================================
              // COLLEGE
              // ========================================================

              Obx(
                    () => _buildDropdownField(
                  label:
                  "College / University",
                  value: controller
                      .selectedCollege
                      .value,
                  icon:
                  Icons.domain_outlined,

                  onTap: () {
                    controller.showSearchableList(
                      title:
                      "Select College",
                      items:
                      controller.colleges,
                      targetVariable:
                      controller
                          .selectedCollege,
                    );
                  },
                ),
              ),

              // ========================================================
              // COURSE
              // ========================================================

              Obx(
                    () => _buildDropdownField(
                  label:
                  "Select Your Course Interest",
                  value: controller
                      .selectedCourse
                      .value,
                  icon:
                  Icons.school_outlined,

                  onTap: () {
                    controller.showSearchableList(
                      title:
                      "Select Course",
                      items:
                      controller.courses,
                      targetVariable:
                      controller
                          .selectedCourse,
                    );
                  },
                ),
              ),

              // ========================================================
              // CITY
              // ========================================================

              Obx(
                    () => _buildDropdownField(
                  label: "City",
                  value: controller
                      .selectedCity
                      .value,
                  icon:
                  Icons.location_on_outlined,

                  onTap: () {
                    controller.showSearchableList(
                      title:
                      "Select City",
                      items:
                      controller.cities,
                      targetVariable:
                      controller
                          .selectedCity,
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              // ========================================================
              // CONTINUE BUTTON
              // ========================================================

              Obx(
                    () {
                  final active =
                      controller.isFormValid.value;

                  final loading =
                      controller.isLoading.value;

                  return InkWell(
                    borderRadius:
                    BorderRadius.circular(14),

                    onTap: active && !loading
                        ? controller
                        .startLoadingAndNavigate
                        : null,

                    child: AnimatedOpacity(
                      duration:
                      const Duration(
                        milliseconds: 200,
                      ),

                      opacity:
                      active ? 1.0 : 0.5,

                      child: Container(
                        height: 56,
                        width: double.infinity,

                        decoration:
                        BoxDecoration(
                          gradient: active
                              ? const LinearGradient(
                            begin:
                            Alignment
                                .topCenter,
                            end:
                            Alignment
                                .bottomCenter,
                            colors: [
                              Color(
                                0xFF2A6CFF,
                              ),
                              Color(
                                0xFF0F5BFF,
                              ),
                            ],
                          )
                              : const LinearGradient(
                            colors: [
                              Color(
                                0xff2563EB,
                              ),
                              Color(
                                0xff2563EB,
                              ),
                            ],
                          ),

                          borderRadius:
                          BorderRadius.circular(
                            14,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color:
                              (active
                                  ? const Color(
                                0xFF0F5BFF,
                              )
                                  : Colors.grey)
                                  .withOpacity(
                                .35,
                              ),
                              blurRadius: 12,
                              offset:
                              const Offset(
                                0,
                                6,
                              ),
                            ),
                          ],
                        ),

                        child: Center(
                          child: loading
                              ? const SizedBox(
                            width: 23,
                            height: 23,
                            child:
                            CircularProgressIndicator(
                              strokeWidth:
                              2.5,
                              valueColor:
                              AlwaysStoppedAnimation<
                                  Color>(
                                Colors.white,
                              ),
                            ),
                          )
                              : Text(
                            "Continue",
                            style:
                            GoogleFonts
                                .poppins(
                              fontSize: 18,
                              fontWeight:
                              FontWeight
                                  .w600,
                              color:
                              Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  // ==============================================================
  // TEXT FIELD
  // ==============================================================

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Container(
      margin:
      const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: TextField(
        controller: controller,

        keyboardType: keyboardType,

        cursorColor:
        const Color(0xff2563EB),

        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight:
          FontWeight.w600,
          color: Colors.black,
        ),

        decoration: InputDecoration(
          labelText: label,

          labelStyle:
          GoogleFonts.poppins(
            fontSize: 14,
            fontWeight:
            FontWeight.w500,
            color:
            const Color(0xff2563EB),
          ),

          floatingLabelStyle:
          GoogleFonts.poppins(
            fontSize: 14,
            fontWeight:
            FontWeight.w600,
            color:
            const Color(0xff2563EB),
          ),

          prefixIcon: Icon(
            icon,
            color:
            const Color(0xff2563EB),
          ),

          border:
          InputBorder.none,

          contentPadding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  // ==============================================================
  // DROPDOWN FIELD
  // ==============================================================

  Widget _buildDropdownField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin:
        const EdgeInsets.only(bottom: 15),

        padding:
        const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
          BorderRadius.circular(12),

          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),

        child: Row(
          children: [
            Icon(
              icon,
              color:
              const Color(0xff2563EB),
              size: 22,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  Text(
                    label,
                    style:
                    GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight:
                      FontWeight.w500,
                      color:
                      const Color(
                        0xff2563EB,
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    value.isEmpty
                        ? "Select $label"
                        : value,

                    style:
                    GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight:
                      FontWeight.w600,
                      color: value.isEmpty
                          ? Colors.grey.shade500
                          : Colors.black,
                    ),

                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            const Icon(
              Icons
                  .keyboard_arrow_down_rounded,
              color:
              Color(0xff2563EB),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}