import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/hisnul_muslim_data.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../l10n/app_strings.dart';

class HisnulMuslimScreen extends StatelessWidget {
  const HisnulMuslimScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          t(context, 'hisnul_muslim'),
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: HisnulMuslimData.categories.length,
        itemBuilder: (context, index) {
          final category = HisnulMuslimData.categories[index];
          final settings =
              Provider.of<SettingsProvider>(context, listen: false);
          final isBn = settings.language == 'BN';

          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.primaryGreen.withValues(alpha: 0.1),
              ),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(category.icon,
                      style: const TextStyle(fontSize: 22)),
                ),
              ),
              title: Text(
                isBn ? category.nameBn : category.nameEn,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: isDark ? AppTheme.darkText : AppTheme.lightText,
                ),
              ),
              subtitle: Text(
                '${category.duas.length} ${isBn ? "টি দুআ" : "duas"}',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark
                      ? AppTheme.darkTextSecondary
                      : AppTheme.lightTextSecondary,
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: isDark
                    ? AppTheme.darkTextSecondary
                    : AppTheme.lightTextSecondary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => _HisnulCategoryDetailScreen(
                      category: category,
                      isBn: isBn,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _HisnulCategoryDetailScreen extends StatelessWidget {
  final HisnulCategory category;
  final bool isBn;

  const _HisnulCategoryDetailScreen({
    required this.category,
    required this.isBn,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isBn ? category.nameBn : category.nameEn,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: category.duas.length,
        itemBuilder: (context, index) {
          final dua = category.duas[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppTheme.accentGold.withValues(alpha: 0.15),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Dua number
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGold.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${isBn ? "দুআ" : "Dua"} #${index + 1}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.accentGold,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Arabic text
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGold
                        .withValues(alpha: isDark ? 0.08 : 0.04),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    dua.arabic,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.lightText,
                      height: 2.0,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Meaning
                Text(
                  isBn ? dua.meaningBn : dua.meaningEn,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? AppTheme.darkText : AppTheme.lightText,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),

                // Reference
                Row(
                  children: [
                    Icon(Icons.menu_book_rounded,
                        size: 13,
                        color: isDark
                            ? AppTheme.darkTextSecondary
                            : AppTheme.lightTextSecondary),
                    const SizedBox(width: 4),
                    Text(
                      dua.reference,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppTheme.darkTextSecondary
                            : AppTheme.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
