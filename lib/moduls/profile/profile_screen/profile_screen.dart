import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../auth/login/login_screen/login_screen.dart';
import '../profile_controller/profile_controller.dart';

class ProfileScreen extends GetWidget<ProfileController> {
  const ProfileScreen({super.key});

  static const Color pageColor = Color(0xFFE3F2FD);
  static const Color primaryBlue = Color(0xff2563EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageColor,

      // ==========================================================
      // APP BAR
      // ==========================================================
      appBar: AppBar(
        backgroundColor: pageColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        shadowColor: Colors.transparent,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black, size: 28),
          onPressed: () {},
        ),

        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  letterSpacing: -0.5,
                ),
                children: [
                  TextSpan(
                    text: 'G',
                    style: GoogleFonts.poppins(
                      color: primaryBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: 'Techs',
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              'ACADEMY',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 9,
                color: const Color(0xFF0046BF),
                letterSpacing: 4,
              ),
            ),
          ],
        ),

        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.notifications_none_outlined,
                  color: Colors.black,
                  size: 28,
                ),
                onPressed: () {},
              ),

              Positioned(
                top: 12,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF3B30),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '1',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),
        ],
      ),

      // ==========================================================
      // BODY
      // ==========================================================
      body: SafeArea(
        child: Obx(
          () => SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                // ========================================================
                // PROFILE HEADER
                // ========================================================
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(left: 8, right: 8, top: 4),
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
                  decoration: BoxDecoration(
                    color: pageColor,

                    // VERY LIGHT BLACK BORDER
                    border: Border.all(
                      color: Colors.black.withOpacity(0.10),
                      width: 0.8,
                    ),

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    children: [
                      // ==================================================
                      // PROFILE ROW
                      // ==================================================
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // ==================================================
                          // PROFILE IMAGE
                          // ==================================================
                          GestureDetector(
                            onTap: controller.isEditing.value
                                ? controller.pickAndCropImage
                                : null,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 92,
                                  height: 92,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xffEEF4FF),

                                    border: Border.all(
                                      color: Colors.black.withOpacity(0.10),
                                      width: 0.8,
                                    ),

                                    image: controller.profileImage != null
                                        ? DecorationImage(
                                            image: controller.profileImage!,
                                            fit: BoxFit.cover,
                                          )
                                        : null,
                                  ),
                                  child: controller.profileImage == null
                                      ? const Icon(
                                          Icons.person,
                                          size: 54,
                                          color: Color(0xff9CA3AF),
                                        )
                                      : null,
                                ),

                                if (controller.isEditing.value)
                                  Positioned(
                                    right: -2,
                                    bottom: 0,
                                    child: Container(
                                      width: 31,
                                      height: 31,
                                      decoration: const BoxDecoration(
                                        color: primaryBlue,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.camera_alt,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 17),

                          // ==================================================
                          // NAME / COURSE / CITY
                          // ==================================================
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.nameController.text.isEmpty
                                      ? "Your Name"
                                      : controller.nameController.text,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  controller.courseController.text.isEmpty
                                      ? "Course"
                                      : controller.courseController.text,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black.withOpacity(0.65),
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      size: 15,
                                      color: Colors.black.withOpacity(0.55),
                                    ),

                                    const SizedBox(width: 3),

                                    Flexible(
                                      child: Text(
                                        controller.cityController.text.isEmpty
                                            ? "Location"
                                            : controller.cityController.text,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.poppins(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black.withOpacity(0.55),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          // ==================================================
                          // EDIT BUTTON
                          // ==================================================
                          if (!controller.isEditing.value)
                            OutlinedButton(
                              onPressed: controller.startEditing,
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                  color: primaryBlue,
                                  width: 1,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 9,
                                ),
                              ),
                              child: Text(
                                "Edit Profile",
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: primaryBlue,
                                ),
                              ),
                            ),
                        ],
                      ),

                      // ======================================================
                      // EDIT MODE
                      // ======================================================
                      if (controller.isEditing.value) ...[
                        const SizedBox(height: 22),

                        TextField(
                          controller: controller.nameController,
                          style: GoogleFonts.poppins(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: controller.inputDecoration(
                            label: "Full Name",
                            icon: Icons.person_outline,
                          ),
                        ),

                        const SizedBox(height: 14),

                        TextField(
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: GoogleFonts.poppins(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: controller.inputDecoration(
                            label: "Email Address",
                            icon: Icons.email_outlined,
                          ),
                        ),

                        const SizedBox(height: 14),

                        _editSelectionField(
                          label: "College / University",
                          value: controller.collegeController.text,
                          icon: Icons.domain_outlined,
                          onTap: controller.selectCollege,
                        ),

                        const SizedBox(height: 14),

                        _editSelectionField(
                          label: "Course",
                          value: controller.courseController.text,
                          icon: Icons.school_outlined,
                          onTap: controller.selectCourse,
                        ),

                        const SizedBox(height: 14),

                        _editSelectionField(
                          label: "City",
                          value: controller.cityController.text,
                          icon: Icons.location_on_outlined,
                          onTap: controller.selectCity,
                        ),

                        const SizedBox(height: 7),

                        // ====================================================
                        // SAVE / CANCEL
                        // ====================================================
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: controller.cancelEditing,
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(50),

                                  side: BorderSide(
                                    color: Colors.black.withOpacity(0.15),
                                    width: 0.8,
                                  ),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),
                                child: Text(
                                  "Cancel",
                                  style: GoogleFonts.poppins(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black.withOpacity(0.65),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: ElevatedButton(
                                onPressed: controller.isSaving.value
                                    ? null
                                    : controller.saveProfile,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryBlue,
                                  disabledBackgroundColor: primaryBlue
                                      .withOpacity(0.6),
                                  minimumSize: const Size.fromHeight(50),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),
                                child: controller.isSaving.value
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text(
                                        "Save Changes",
                                        style: GoogleFonts.poppins(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ==========================================================
                // MENU
                // ==========================================================
                _profileMenuItem(
                  icon: Icons.menu_book_outlined,
                  title: "My Courses",
                  onTap: () {},
                ),

                _profileMenuItem(
                  icon: Icons.workspace_premium_outlined,
                  title: "My Certificates",
                  onTap: () {},
                ),

                _profileMenuItem(
                  icon: Icons.download_outlined,
                  title: "Downloads",
                  onTap: () {},
                ),

                _profileMenuItem(
                  icon: Icons.credit_card_outlined,
                  title: "Orders & Payments",
                  onTap: () {},
                ),

                _profileMenuItem(
                  icon: Icons.person_outline,
                  title: "Edit Profile",
                  onTap: controller.startEditing,
                ),

                _profileMenuItem(
                  icon: Icons.headset_mic_outlined,
                  title: "Help & Support",
                  onTap: () {},
                ),

                _profileMenuItem(
                  icon: Icons.info_outline,
                  title: "About GTechs Academy",
                  onTap: () {},
                ),

                const SizedBox(height: 16),

                // ==========================================================
                // LOGOUT
                // ==========================================================
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Colors.black.withOpacity(0.10),
                        width: 0.8,
                      ),
                      bottom: BorderSide(
                        color: Colors.black.withOpacity(0.10),
                        width: 0.8,
                      ),
                    ),
                  ),
                  child:
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 4,
                    ),
                    leading: const Icon(
                      Icons.logout,
                      color: Colors.red,
                      size: 22,
                    ),
                    title: Text(
                      "Logout",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.red,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: Colors.grey,
                    ),
                    onTap: _showLogoutDialog,
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================================================================
  // EDIT SELECTION FIELD
  // ================================================================

  Widget _editSelectionField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2FD),
          borderRadius: BorderRadius.circular(14),

          // LIGHT BLACK BORDER
          border: Border.all(color: Colors.black.withOpacity(0.12), width: 0.8),
        ),
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: const Color(0xffE8F0FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: primaryBlue, size: 21),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.poppins(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.black.withOpacity(0.55),
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    value.isEmpty ? "Not Added" : value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w600,
                      color: value.isEmpty
                          ? Colors.black.withOpacity(0.35)
                          : Colors.black.withOpacity(0.85),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: const Color(0xffE8F0FF),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.edit_outlined,
                color: primaryBlue,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // MENU ITEM
  // ================================================================

  Widget _profileMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        // VERY LIGHT BLACK DIVIDER
        border: Border(
          bottom: BorderSide(color: Colors.black.withOpacity(0.10), width: 0.8),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),

        // More vertical gap
        minVerticalPadding: 12,

        leading: Icon(icon, color: primaryBlue, size: 23),

        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black.withOpacity(0.82),
          ),
        ),

        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: Colors.black.withOpacity(0.38),
        ),

        onTap: onTap,
      ),
    );
  }

  // ================================================================
  // LOGOUT BOTTOM SHEET
  // ================================================================

  // ================================================================
  // LOGOUT CONFIRMATION
  // ================================================================

  void _showLogoutDialog() {
    Get.bottomSheet(
      Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
        decoration: const BoxDecoration(
          color: Color(0xFFE3F2FD),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag Handle
            Container(
              width: 45,
              height: 5,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            // Logout Icon
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: Colors.red,
                size: 32,
              ),
            ),

            const SizedBox(height: 15),

            // Title
            Text(
              "Logout",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 8),

            // Message
            Text(
              "Are you sure you want to logout?",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 25),

            // Buttons
            Row(
              children: [
                // =========================
                // CANCEL BUTTON
                // =========================
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Get.back();
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      side: BorderSide(color: Colors.grey.shade400),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // =========================
                // LOGOUT BUTTON
                // =========================
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Bottom sheet close
                      Get.back();

                      // 2 sec loading
                      _showLogoutLoading();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      "Logout",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  // ================================================================
  // FULL SCREEN LOGOUT LOADING
  // ================================================================

  void _showLogoutLoading() {
    Get.dialog(
      PopScope(
        canPop: false,
        child: Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              // ==========================================
              // PROFILE SCREEN BACKGROUND VISIBLE RAHEGA
              // ==========================================
              Positioned.fill(
                child: Container(color: Colors.black.withOpacity(0.15)),
              ),

              // ==========================================
              // CENTER LOADING
              // ==========================================
              Center(
                child: Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xff2563EB),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: Colors.transparent,
    );

    // ==========================================
    // 2 SECOND LOADING
    // ==========================================

    Future.delayed(const Duration(seconds: 2), () {
      // Loading close
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      // ========================================
      // LOGIN SCREEN
      // ========================================
      Get.offAllNamed('/login');
    });
  }
}
