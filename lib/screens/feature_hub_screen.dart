import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../l10n/app_strings.dart';
import 'daily_content_screen.dart';
import 'dua_screen.dart';
import 'hisnul_muslim_screen.dart';
import 'ai_chat_screen.dart';

/// Feature hub — "More" tab, grid of all additional Islamic features.
class FeatureHubScreen extends StatelessWidget {
  const FeatureHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = Provider.of<SettingsProvider>(context);
    final isBn = settings.language == 'BN';

    final features = [
      _Feature(
        icon: Icons.auto_stories_rounded,
        titleKey: 'daily_content',
        titleBn: 'দৈনিক হাদিস ও আয়াত',
        titleEn: 'Daily Hadith & Ayat',
        color: AppTheme.primaryGreen,
        screen: const DailyContentScreen(),
      ),
      _Feature(
        icon: Icons.wb_sunny_rounded,
        titleKey: 'morning_evening_dua',
        titleBn: 'সকাল-সন্ধ্যার দুআ',
        titleEn: 'Morning & Evening Dua',
        color: const Color(0xFFF59E0B),
        screen: const DuaScreen(),
      ),
      _Feature(
        icon: Icons.menu_book_rounded,
        titleKey: 'hisnul_muslim',
        titleBn: 'হিসনুল মুসলিম',
        titleEn: 'Hisnul Muslim',
        color: const Color(0xFF6366F1),
        screen: const HisnulMuslimScreen(),
      ),
      _Feature(
        icon: Icons.auto_awesome_rounded,
        titleKey: 'ai_chat',
        titleBn: 'AI ইসলামিক সহায়ক',
        titleEn: 'AI Islamic Assistant',
        color: const Color(0xFF14B8A6),
        screen: const AiChatScreen(),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isBn ? 'ইসলামিক ফিচার' : 'Islamic Features',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color:
                            isDark ? AppTheme.darkText : AppTheme.lightText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isBn
                          ? 'দৈনন্দিন ইসলামিক জীবনযাপনের জন্য'
                          : 'For your daily Islamic lifestyle',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark
                            ? AppTheme.darkTextSecondary
                            : AppTheme.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Feature Grid ──
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.0,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final feature = features[index];
                    return _buildFeatureCard(
                      context: context,
                      feature: feature,
                      isDark: isDark,
                      isBn: isBn,
                    );
                  },
                  childCount: features.length,
                ),
              ),
            ),

            // ── Inspirational footer ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.primaryGreen.withValues(alpha: 0.15),
                        AppTheme.accentGold.withValues(alpha: 0.08),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppTheme.primaryGreen.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          height: 1.8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isBn
                            ? 'জেনে রাখো, আল্লাহর স্মরণেই অন্তরসমূহ প্রশান্ত হয়।'
                            : 'Verily, in the remembrance of Allah do hearts find rest.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isBn ? '— সূরা আর-রা\'দ ১৩:২৮' : '— Surah Ar-Ra\'d 13:28',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryGreen,
                        ),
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

  Widget _buildFeatureCard({
    required BuildContext context,
    required _Feature feature,
    required bool isDark,
    required bool isBn,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => feature.screen),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: feature.color.withValues(alpha: 0.15),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: feature.color.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: feature.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                feature.icon,
                color: feature.color,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                isBn ? feature.titleBn : feature.titleEn,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppTheme.darkText : AppTheme.lightText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Feature {
  final IconData icon;
  final String titleKey;
  final String titleBn;
  final String titleEn;
  final Color color;
  final Widget screen;

  const _Feature({
    required this.icon,
    required this.titleKey,
    required this.titleBn,
    required this.titleEn,
    required this.color,
    required this.screen,
  });
}
