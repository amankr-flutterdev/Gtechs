import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class DownloadController extends GetxController {
  // 0 = Video, 1 = PDF
  final RxInt selectedTab = 0.obs;

  // ── Selection mode ──
  final RxBool isSelectionMode = false.obs;
  final RxList<String> selectedIds = <String>[].obs;

  // ── Downloaded Videos ──
  final RxList<DownloadItem> downloadedVideos = <DownloadItem>[
    DownloadItem(
      id: 'v1',
      title: 'Introduction & Course Overview',
      subtitle: 'Lecture 1 • Full Stack Development',
      thumbnail: 'assets/video/lecture1.mp4',
      size: '85.4 MB',
      date: '2 days ago',
    ),
    DownloadItem(
      id: 'v2',
      title: 'Getting Started With The Basics',
      subtitle: 'Lecture 2 • Full Stack Development',
      thumbnail: '',
      size: '112.8 MB',
      date: '5 days ago',
    ),
    DownloadItem(
      id: 'v3',
      title: 'Understanding The Fundamentals',
      subtitle: 'Lecture 3 • Full Stack Development',
      thumbnail: '',
      size: '96.2 MB',
      date: '1 week ago',
    ),
  ].obs;

  // ── Downloaded PDFs ──
  final RxList<DownloadItem> downloadedPdfs = <DownloadItem>[
    DownloadItem(
      id: 'p1',
      title: 'Course Notes - Chapter 1.pdf',
      subtitle: 'PDF Document',
      thumbnail: '',
      size: '2.4 MB',
      date: '2 days ago',
    ),
    DownloadItem(
      id: 'p2',
      title: 'Cheatsheet - Variables & Types.pdf',
      subtitle: 'PDF Document',
      thumbnail: '',
      size: '1.1 MB',
      date: '5 days ago',
    ),
    DownloadItem(
      id: 'p3',
      title: 'Project Setup Guide.pdf',
      subtitle: 'PDF Document',
      thumbnail: '',
      size: '3.8 MB',
      date: '1 week ago',
    ),
    DownloadItem(
      id: 'p4',
      title: 'Assignment 1 - Instructions.pdf',
      subtitle: 'PDF Document',
      thumbnail: '',
      size: '540 KB',
      date: '2 weeks ago',
    ),
  ].obs;

  // ── Current items (based on tab) ──
  List<DownloadItem> get currentItems =>
      selectedTab.value == 0 ? downloadedVideos : downloadedPdfs;

  // ── TAB SWITCH ──
  void selectVideo() {
    if (selectedTab.value != 0) {
      selectedTab.value = 0;
      _clearSelection();
    }
  }

  void selectPdf() {
    if (selectedTab.value != 1) {
      selectedTab.value = 1;
      _clearSelection();
    }
  }

  // ══════════════════════════════════════════════════════════════
  // ✅ ADD DOWNLOADED VIDEO — called from VideoPlayController
  // ══════════════════════════════════════════════════════════════
  void addDownloadedVideo({
    required String id,
    required String title,
    required String subtitle,
    required String thumbnail,
    required String size,
  }) {
    // Prevent duplicates
    if (downloadedVideos.any((item) => item.id == id)) return;

    downloadedVideos.add(
      DownloadItem(
        id: id,
        title: title,
        subtitle: subtitle,
        thumbnail: thumbnail,
        size: size,
        date: 'Just now',
      ),
    );
  }

  // ── ADD PDF (for future use) ──
  void addDownloadedPdf({
    required String id,
    required String title,
    required String subtitle,
    required String thumbnail,
    required String size,
  }) {
    if (downloadedPdfs.any((item) => item.id == id)) return;

    downloadedPdfs.add(
      DownloadItem(
        id: id,
        title: title,
        subtitle: subtitle,
        thumbnail: thumbnail,
        size: size,
        date: 'Just now',
      ),
    );
  }

  // ── SELECTION LOGIC ──
  void toggleSelect(DownloadItem item) {
    // Vibrate on select
    HapticFeedback.mediumImpact();

    if (selectedIds.contains(item.id)) {
      selectedIds.remove(item.id);
      if (selectedIds.isEmpty) {
        isSelectionMode.value = false;
      }
    } else {
      selectedIds.add(item.id);
      isSelectionMode.value = true;
    }
  }

  bool isSelected(DownloadItem item) => selectedIds.contains(item.id);

  void _clearSelection() {
    selectedIds.clear();
    isSelectionMode.value = false;
  }

  void clearSelection() => _clearSelection();

  // ── OPEN ITEM ──
  void openItem(DownloadItem item) {
    // If in selection mode, tap toggles selection
    if (isSelectionMode.value) {
      toggleSelect(item);
      return;
    }
    Get.snackbar(
      "Opening",
      "Opening: ${item.title}",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  // ── LONG PRESS (enter selection mode) ──
  void onLongPress(DownloadItem item) {
    HapticFeedback.mediumImpact();
    if (!selectedIds.contains(item.id)) {
      selectedIds.add(item.id);
    }
    isSelectionMode.value = true;
  }

  // ── DELETE SELECTED ──
  void deleteSelected() {
    final count = selectedIds.length;
    if (count == 0) return;

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        title: const Text("Delete downloads?"),
        content: Text(
          "Are you sure you want to delete $count item${count > 1 ? 's' : ''}?",
          style: const TextStyle(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              // Remove from current list
              final idsToDelete = List<String>.from(selectedIds);
              if (selectedTab.value == 0) {
                downloadedVideos.removeWhere(
                        (item) => idsToDelete.contains(item.id));
              } else {
                downloadedPdfs.removeWhere(
                        (item) => idsToDelete.contains(item.id));
              }
              _clearSelection();
              Get.back();
              Get.snackbar(
                "Deleted",
                "$count item${count > 1 ? 's' : ''} removed",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
                duration: const Duration(seconds: 2),
                margin: const EdgeInsets.all(12),
                borderRadius: 8,
              );
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// DOWNLOAD ITEM MODEL
// ======================================================================

class DownloadItem {
  final String id;
  final String title;
  final String subtitle;
  final String thumbnail;
  final String size;
  final String date;

  DownloadItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.thumbnail,
    required this.size,
    required this.date,
  });
}