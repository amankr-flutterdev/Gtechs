import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../download_controller/download_controller.dart';

class DownloadScreen extends GetWidget<DownloadController> {
  DownloadScreen({super.key});

  @override
  final DownloadController controller = Get.put(DownloadController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final inSelection = controller.isSelectionMode.value;
      final selectedCount = controller.selectedIds.length;

      return Scaffold(
        backgroundColor: const Color(0xFFE3F2FD),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFFE3F2FD),
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          title: Text(
            inSelection ? "$selectedCount selected" : "Downloads",
            style: GoogleFonts.poppins(
              color: const Color(0xFF111827),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            if (inSelection && selectedCount > 0)
              IconButton(
                onPressed: controller.deleteSelected,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                  size: 22,
                ),
              ),
            const SizedBox(width: 6),
          ],
        ),
        body: Column(
          children: [
            // ── TOGGLE BUTTONS ──
            Container(
              color: const Color(0xFFE3F2FD),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Obx(
                () => _DownloadsToggle(
                  selected: controller.selectedTab.value,
                  onVideoTap: controller.selectVideo,
                  onPdfTap: controller.selectPdf,
                ),
              ),
            ),

            // ── CONTENT ──
            Expanded(
              child: Obx(() {
                final isVideo = controller.selectedTab.value == 0;
                final items = isVideo
                    ? controller.downloadedVideos
                    : controller.downloadedPdfs;

                if (items.isEmpty) {
                  return _EmptyState(
                    icon: isVideo
                        ? Icons.video_library_rounded
                        : Icons.picture_as_pdf_rounded,
                    title: isVideo
                        ? "No videos downloaded"
                        : "No PDFs downloaded",
                    subtitle: isVideo
                        ? "Videos you download will appear\nhere for offline access."
                        : "PDFs you download will appear\nhere for offline access.",
                  );
                }

                return ListView.separated(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final item = items[i];
                    return _DownloadItemCard(
                      item: item,
                      isVideo: isVideo,
                      isSelected: controller.isSelected(item),
                      onTap: () => controller.openItem(item),
                      onLongPress: () => controller.onLongPress(item),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      );
    });
  }
}

// ======================================================================
// TOGGLE — Two separate buttons (bigger size)
// ======================================================================

class _DownloadsToggle extends StatelessWidget {
  final int selected;
  final VoidCallback onVideoTap;
  final VoidCallback onPdfTap;

  const _DownloadsToggle({
    required this.selected,
    required this.onVideoTap,
    required this.onPdfTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _toggleBtn(
          label: "Video",
          icon: Icons.play_circle_outline_rounded,
          isSelected: selected == 0,
          onTap: onVideoTap,
        ),
        const SizedBox(width: 10),
        _toggleBtn(
          label: "PDF",
          icon: Icons.picture_as_pdf_rounded,
          isSelected: selected == 1,
          onTap: onPdfTap,
        ),
      ],
    );
  }

  Widget _toggleBtn({
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue : const Color(0xFFE2E8F0),
            width: 1.3,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : const Color(0xFF64748B),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: isSelected ? Colors.white : const Color(0xFF64748B),
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================================
// DOWNLOAD ITEM CARD
// ======================================================================

class _DownloadItemCard extends StatelessWidget {
  final DownloadItem item;
  final bool isVideo;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _DownloadItemCard({
    required this.item,
    required this.isVideo,
    required this.isSelected,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEFF6FF) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? Colors.blue : const Color(0xFFE2E8F0),
            width: isSelected ? 1.8 : 1.0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── THUMBNAIL ──
              isVideo ? _videoThumb() : _pdfThumb(),
              const SizedBox(width: 12),
              // ── DETAILS ──
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.sd_storage_rounded,
                          size: 12,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item.size,
                          style: GoogleFonts.poppins(
                            fontSize: 10.5,
                            color: const Color(0xFF6B7280),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.access_time_rounded,
                          size: 12,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item.date,
                          style: GoogleFonts.poppins(
                            fontSize: 10.5,
                            color: const Color(0xFF6B7280),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // ── SELECTION CIRCLE ──
              if (isSelected)
                Container(
                  margin: const EdgeInsets.only(left: 6),
                  height: 22,
                  width: 22,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 15,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ── VIDEO THUMB ──
  Widget _videoThumb() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 100,
            height: 68,
            child: item.thumbnail.isNotEmpty
                ? Image.asset(
                    item.thumbnail,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _videoPlaceholder(),
                  )
                : _videoPlaceholder(),
          ),
        ),
        Positioned.fill(
          child: Center(
            child: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _videoPlaceholder() {
    return Container(
      color: const Color(0xFF0F172A),
      child: const Icon(Icons.videocam_rounded, color: Colors.white, size: 30),
    );
  }

  // ── PDF THUMB (real PDF file look) ──
  Widget _pdfThumb() {
    return Container(
      width: 100,
      height: 68,
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Center(
        child: SizedBox(
          width: 42,
          height: 56,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFFD1D5DB)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: ClipPath(
                  clipper: _FoldClipper(),
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      border: Border(
                        left: BorderSide(color: const Color(0xFFD1D5DB)),
                        bottom: BorderSide(color: const Color(0xFFD1D5DB)),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 4,
                top: 22,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDC2626),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    "PDF",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 6,
                right: 6,
                top: 34,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _line(1.0),
                    const SizedBox(height: 2),
                    _line(0.85),
                    const SizedBox(height: 2),
                    _line(0.65),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(double w) {
    return FractionallySizedBox(
      widthFactor: w,
      child: Container(
        height: 2,
        decoration: BoxDecoration(
          color: const Color(0xFFCBD5E1),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}

// ======================================================================
// FOLD CLIPPER (for PDF corner)
// ======================================================================

class _FoldClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// ======================================================================
// EMPTY STATE
// ======================================================================

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.blue, size: 48),
            ),
            const SizedBox(height: 22),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
