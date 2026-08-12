import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';

class ApkDownloadBanner extends StatefulWidget {
  const ApkDownloadBanner({super.key});

  @override
  State<ApkDownloadBanner> createState() => _ApkDownloadBannerState();
}

class _ApkDownloadBannerState extends State<ApkDownloadBanner>
    with SingleTickerProviderStateMixin {
  bool _isDismissed = false;
  bool _isMinimized = false;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _downloadApk() async {
    final Uri url = Uri.parse('taqwa_tracker.apk');
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        await launchUrl(Uri.parse('assets/taqwa_tracker.apk'),
            mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      // Fallback relative link
      await launchUrl(Uri.parse('./taqwa_tracker.apk'),
          mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Only show on Web platform
    if (!kIsWeb || _isDismissed) return const SizedBox.shrink();

    final settings = Provider.of<SettingsProvider>(context);
    final isBn = settings.language == 'BN';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_isMinimized) {
      return Positioned(
        bottom: 20,
        right: 20,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: FloatingActionButton.extended(
            onPressed: () {
              setState(() => _isMinimized = false);
              _animController.reset();
              _animController.forward();
            },
            backgroundColor: AppTheme.primaryGreen,
            elevation: 8,
            icon: const Icon(Icons.android_rounded, color: Colors.white, size: 24),
            label: Text(
              isBn ? 'ডাউনলোড APK' : 'Download APK',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ),
      );
    }

    return Positioned(
      bottom: 20,
      right: 20,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            width: 320,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF14241D).withValues(alpha: 0.95)
                  : Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.primaryGreen.withValues(alpha: 0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.25),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.15),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: Badge + Title + Minimize/Close buttons
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppTheme.primaryGreen,
                            AppTheme.primaryGreenLight,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.android_rounded,
                              color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Android APK',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // Minimize button
                    IconButton(
                      icon: const Icon(Icons.remove_rounded, size: 18),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      tooltip: 'Minimize',
                      onPressed: () => setState(() => _isMinimized = true),
                    ),
                    const SizedBox(width: 8),
                    // Close button
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      tooltip: 'Close',
                      onPressed: () => setState(() => _isDismissed = true),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Main Content Row
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.system_update_rounded,
                        color: AppTheme.primaryGreen,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isBn
                                ? 'অ্যান্ড্রয়েড অ্যাপ ডাউনলোড করুন'
                                : 'Get Taqwa Tracker App',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppTheme.darkText
                                  : AppTheme.lightText,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isBn
                                ? 'অফলাইন ব্যবহার ও সেরা অভিজ্ঞতার জন্য APK ইন্সটল করুন'
                                : 'Install official APK for offline access & alerts',
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark
                                  ? AppTheme.darkTextSecondary
                                  : AppTheme.lightTextSecondary,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Action Download Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _downloadApk,
                    icon: const Icon(Icons.download_rounded,
                        color: Colors.white, size: 18),
                    label: Text(
                      isBn ? 'APK ডাউনলোড (v1.0.0)' : 'Download APK (v1.0.0)',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      shadowColor:
                          AppTheme.primaryGreen.withValues(alpha: 0.4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
