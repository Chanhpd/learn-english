import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../blocs/language/language_cubit.dart';
import '../../../l10n/localization_manager.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../di/service_locator.dart';
import '../../../service/exam_score_service.dart';
import '../../../service/learning_history_service.dart';
import '../../../service/storage_service.dart';
import '../../../shared/extensions/build_context_ext.dart';
import '../../../shared/utils/url_launcher_helper.dart';
import '../../widgets/background/decoration_background.dart';
import 'bloc/profile_cubit.dart';
import 'bloc/profile_state.dart';
import 'change_password_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _streakDays = 0;
  int _wordsLearned = 0;
  double _averageExamScore = 0.0;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final storageService = getIt<StorageService>();
    final learningHistoryService = getIt<LearningHistoryService>();
    final examScoreService = getIt<ExamScoreService>();

    final streakData = storageService.getStreakData();
    final wordsCount = learningHistoryService.getTotalLearnedWords();
    final avgScore = await examScoreService.getAverageScore();

    if (mounted) {
      setState(() {
        _streakDays = streakData.streakCount;
        _wordsLearned = wordsCount;
        _averageExamScore = avgScore;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileCubit>()..loadProfile(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: AppColors.error,
                  action: SnackBarAction(
                    label: context.l10n.retry,
                    textColor: AppColors.textOnPrimary,
                    onPressed: () {
                      context.read<ProfileCubit>().refreshProfile();
                    },
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.isLoading && state.user == null) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              );
            }

            if (state.user == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: AppThemes.spacing16),
                    Text(
                      state.errorMessage ?? context.l10n.cannotLoadUser,
                      style: AppThemes.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppThemes.spacing24),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ProfileCubit>().loadProfile();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                      child: Text(context.l10n.tryAgain),
                    ),
                  ],
                ),
              );
            }

            return Stack(
              children: [
                // Top decoration background similar to home page
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: DecorationBackground(),
                ),
                // Content
                RefreshIndicator(
                  onRefresh: () async {
                    await context.read<ProfileCubit>().refreshProfile();
                  },
                  color: AppColors.primary,
                  child: SafeArea(
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(AppThemes.spacing16),
                      child: Column(
                        children: [
                          _buildProfileHeader(context, state.user!),
                          const SizedBox(height: AppThemes.spacing20),
                          _buildProfileStats(context),
                          const SizedBox(height: AppThemes.spacing20),
                          _buildSettingsList(context),
                          const SizedBox(height: AppThemes.spacing20),
                          _buildLogoutButton(context),
                          const SizedBox(height: AppThemes.spacing20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, dynamic user) {
    return Container(
      padding: const EdgeInsets.all(AppThemes.spacing24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar with border
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 3),
                ),
                child: Center(
                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(Icons.edit, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppThemes.spacing16),
          // Username
          Text(
            user.name,
            style: AppThemes.heading2.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppThemes.spacing8),
          // Email
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.email_outlined,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                user.email,
                style: AppThemes.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppThemes.spacing12),
          // Member since badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today, size: 14, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  context.l10n.memberSince(_formatDate(user.createdAt)),
                  style: AppThemes.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStats(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.local_fire_department,
            label: context.l10n.streak,
            value: '$_streakDays',
            color: const Color(0xFFFF6B9D),
          ),
        ),
        const SizedBox(width: AppThemes.spacing12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.book_outlined,
            label: context.l10n.wordsLearned,
            value: '$_wordsLearned',
            color: const Color(0xFF6B8CFF),
          ),
        ),
        const SizedBox(width: AppThemes.spacing12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.workspace_premium,
            label: context.l10n.averageExamScore,
            value: '${_averageExamScore.toInt()}%',
            color: _getScoreColor(_averageExamScore.toInt()),
          ),
        ),
      ],
    );
  }

  Color _getScoreColor(int percentage) {
    if (percentage >= 80) return const Color(0xFF66BB6A); // Green
    if (percentage >= 60) return const Color(0xFFFFB74D); // Orange
    return const Color(0xFFFF6B6B); // Red
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 32, // Fixed height to ensure all labels have same space
            child: Center(
              child: Text(
                label,
                style: AppThemes.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsList(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, languageState) {
              final currentLanguage = languageState.languageCode;
              final currentConfig = LocalizationManager().findByCode(
                currentLanguage,
              );
              final languageName = currentConfig?.nativeName ?? 'English';

              return _buildSettingItem(
                icon: Icons.language,
                title: context.l10n.language,
                subtitle: languageName,
                color: const Color(0xFF7B1FA2),
                onTap: () {
                  _showLanguageModal(context);
                },
              );
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.lock_outline,
            title: context.l10n.security,
            subtitle: context.l10n.changePasswordAndSecurity,
            color: const Color(0xFF388E3C),
            onTap: () {
              // Navigate to change password page
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChangePasswordPage(),
                ),
              );
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            subtitle: 'Read our terms and conditions',
            color: const Color(0xFF6B8CFF),
            onTap: () {
              _launchUrl('http://34.87.90.240/client/terms-of-service');
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Learn how we protect your data',
            color: const Color(0xFF00796B),
            onTap: () {
              _launchUrl('http://34.87.90.240/client/privacy-policy');
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.info_outline,
            title: context.l10n.aboutApp,
            subtitle: context.l10n.version,
            color: const Color(0xFFFF9800),
            onTap: () {
              // Show about dialog
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(AppThemes.spacing16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 24, color: color),
              ),
              const SizedBox(width: AppThemes.spacing16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppThemes.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppThemes.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppThemes.spacing16),
      child: Divider(
        height: 1,
        color: AppColors.textSecondary.withValues(alpha: 0.1),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF5252), Color(0xFFE53935)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withValues(alpha: 0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            _showLogoutDialog(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.logout, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                context.l10n.logout,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.logout, color: AppColors.error),
            const SizedBox(width: 12),
            Text(context.l10n.logout),
          ],
        ),
        content: Text(context.l10n.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
            ),
            child: Text(context.l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await context.read<ProfileCubit>().logout();
              if (context.mounted) {
                context.go('/main');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(context.l10n.logout),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String urlString) async {
    final success = await UrlLauncherHelper.launchURL(urlString);
    
    if (!success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.cannotOpenLink),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  String _formatDate(DateTime date) {
    // Use localized month names based on current language
    final currentLang = context.read<LanguageCubit>().state.languageCode;

    final Map<String, List<String>> monthNames = {
      'vi': [
        'Tháng 1',
        'Tháng 2',
        'Tháng 3',
        'Tháng 4',
        'Tháng 5',
        'Tháng 6',
        'Tháng 7',
        'Tháng 8',
        'Tháng 9',
        'Tháng 10',
        'Tháng 11',
        'Tháng 12',
      ],
      'zh': [
        '1月',
        '2月',
        '3月',
        '4月',
        '5月',
        '6月',
        '7月',
        '8月',
        '9月',
        '10月',
        '11月',
        '12月',
      ],
      'ja': [
        '1月',
        '2月',
        '3月',
        '4月',
        '5月',
        '6月',
        '7月',
        '8月',
        '9月',
        '10月',
        '11月',
        '12月',
      ],
      'en': [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ],
    };

    final months = monthNames[currentLang] ?? monthNames['en']!;
    return '${months[date.month - 1]} ${date.year}';
  }

  void _showLanguageModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Icon(Icons.language, color: AppColors.primary, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      context.l10n.language,
                      style: AppThemes.heading3.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Language options (generated from LocalizationManager)
              Expanded(
                child: BlocBuilder<LanguageCubit, LanguageState>(
                  builder: (context, state) {
                    final currentLanguage = state.languageCode;
                    final languages = LocalizationManager().activeLanguages;

                    return ListView.separated(
                      controller: scrollController,
                      itemCount: languages.length,
                      separatorBuilder: (context, index) => Divider(
                        height: 1,
                        color: AppColors.border,
                        indent: 20,
                        endIndent: 20,
                      ),
                      itemBuilder: (context, index) {
                        final lang = languages[index];
                        final isSelected = currentLanguage == lang.code;
                        return _buildLanguageOption(
                          context: context,
                          modalContext: modalContext,
                          languageCode: lang.code,
                          languageName: lang.nativeName,
                          languageNameEn: lang.name,
                          flag: lang.flag,
                          isSelected: isSelected,
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required BuildContext modalContext,
    required String languageCode,
    required String languageName,
    required String languageNameEn,
    required String flag,
    required bool isSelected,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          context.read<LanguageCubit>().setLanguage(languageCode);
          Navigator.pop(modalContext);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              // Flag
              Text(flag, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 16),
              // Language name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageName,
                      style: AppThemes.bodyMedium.copyWith(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textPrimary,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 16,
                      ),
                    ),
                    if (languageName != languageNameEn)
                      Text(
                        languageNameEn,
                        style: AppThemes.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
              // Check icon
              if (isSelected)
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: AppColors.primary, size: 20),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
