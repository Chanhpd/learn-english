import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../commons/app_colors.dart';
import '../../../../../commons/app_themes.dart';

class LevelCard extends StatelessWidget {
  final String id; // MongoDB _id for navigation
  final String level;
  final String title;
  final String description;
  final Color color;
  final Color lightColor;

  const LevelCard({
    super.key,
    required this.id,
    required this.level,
    required this.title,
    required this.description,
    required this.color,
    required this.lightColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // Navigate to vocabulary detail list page with level code
          context.push(
            Uri(
              path: '/vocabulary/detail-list',
              queryParameters: {
                'levelCode': level,
                'title': title,
              },
            ).toString(),
            extra: {
              'levelColor': color,
            },
          );
        },
        borderRadius: BorderRadius.circular(AppThemes.radiusLarge),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppThemes.radiusLarge),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side - Level badge with icon
              Container(
                width: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      lightColor,
                      lightColor.withValues(alpha: 0.5),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppThemes.radiusLarge),
                    bottomLeft: Radius.circular(AppThemes.radiusLarge),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: AppThemes.spacing20),
                    // Level badge
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: color.withValues(alpha: 0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _getHskMainText(level),
                              style: AppThemes.heading3.copyWith(
                                color: color,
                                fontWeight: AppThemes.bold,
                                fontSize: 18,
                                height: 1.0,
                              ),
                            ),
                            Text(
                              _getHskSubText(level),
                              style: AppThemes.bodySmall.copyWith(
                                color: color,
                                fontWeight: AppThemes.semiBold,
                                fontSize: 16,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppThemes.spacing12),
                    // Icon
                    Icon(
                      _getLevelIcon(level),
                      color: color.withValues(alpha: 0.4),
                      size: 32,
                    ),
                    const SizedBox(height: AppThemes.spacing20),
                  ],
                ),
              ),

              // Right side - Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppThemes.spacing16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        title,
                        style: AppThemes.bodyLarge.copyWith(
                          fontWeight: AppThemes.bold,
                          color: AppColors.textPrimary,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: AppThemes.spacing12),

                      // Description
                      Text(
                        description,
                        style: AppThemes.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getHskMainText(String level) {
    // Extract "HSK" from "HSK1", "HSK2", etc.
    if (level.startsWith('HSK')) {
      return 'HSK';
    }
    return level;
  }

  String _getHskSubText(String level) {
    // Extract "1" from "HSK1", "2" from "HSK2", etc.
    if (level.startsWith('HSK')) {
      return level.substring(3);
    }
    return '';
  }

  IconData _getLevelIcon(String level) {
    switch (level) {
      case 'HSK1':
        return Icons.star_border_outlined;
      case 'HSK2':
        return Icons.auto_awesome_outlined;
      case 'HSK3':
        return Icons.wb_sunny_outlined;
      case 'HSK4':
        return Icons.local_fire_department_outlined;
      case 'HSK5':
        return Icons.emoji_events_outlined;
      case 'HSK6':
        return Icons.workspace_premium_outlined;
      default:
        return Icons.book_outlined;
    }
  }
}

