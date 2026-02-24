import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/daily_content_data.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../l10n/app_strings.dart';

class DailyContentScreen extends StatelessWidget {
  const DailyContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = Provider.of<SettingsProvider>(context);
    final isBn = settings.language == 'BN';
    final hadith = DailyContentData.getTodayHadith();
    final ayat = DailyContentData.getTodayAyat();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          t(context, 'daily_content'),
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Today's Hadith ──
          _buildSectionHeader(
            t(context, 'todays_hadith'),
            '📖',
            isDark,
          ),
          const SizedBox(height: 10),
          _buildContentCard(
            arabic: hadith.arabic,
            translation: isBn ? hadith.textBn : hadith.textEn,
            source: isBn ? hadith.sourceBn : hadith.source,
            isDark: isDark,
            accentColor: AppTheme.primaryGreen,
          ),
          const SizedBox(height: 28),

          // ── Today's Quran Ayat ──
          _buildSectionHeader(
            t(context, 'todays_ayat'),
            '📜',
            isDark,
          ),
          const SizedBox(height: 10),
          _buildContentCard(
            arabic: ayat.arabic,
            translation: isBn ? ayat.meaningBn : ayat.meaningEn,
            source:
                '${isBn ? ayat.surahBn : ayat.surahEn} (${ayat.reference})',
            isDark: isDark,
            accentColor: AppTheme.accentGold,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String emoji, bool isDark) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: isDark ? AppTheme.darkText : AppTheme.lightText,
          ),
        ),
      ],
    );
  }

  Widget _buildContentCard({
    required String arabic,
    required String translation,
    required String source,
    required bool isDark,
    required Color accentColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Arabic text
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: isDark ? 0.1 : 0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              arabic,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppTheme.lightText,
                height: 2.0,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Translation
          Text(
            translation,
            style: TextStyle(
              fontSize: 15,
              color: isDark ? AppTheme.darkText : AppTheme.lightText,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),

          // Source reference
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_stories_rounded,
                    size: 14, color: accentColor),
                const SizedBox(width: 6),
                Text(
                  source,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: accentColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
