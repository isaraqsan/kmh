import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Base Flutter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(const LogoutRequested());
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSpacing.verticalBase,
            Text(
              'Welcome! 👋',
              style: AppTextStyles.h2.copyWith(color: AppColors.textPrimary),
            ),
            AppSpacing.verticalSm,
            Text(
              'Clean Architecture Template',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            AppSpacing.verticalXl,
            _buildFeatureCard(
              icon: Icons.architecture,
              title: 'Clean Architecture',
              description: 'Data → Domain → Presentation layers',
              color: AppColors.primary,
            ),
            AppSpacing.verticalMd,
            _buildFeatureCard(
              icon: Icons.account_tree_outlined,
              title: 'State Management',
              description: 'flutter_bloc with BlocObserver',
              color: AppColors.secondary,
            ),
            AppSpacing.verticalMd,
            _buildFeatureCard(
              icon: Icons.http,
              title: 'Networking',
              description: 'Dio with auth interceptor & token refresh',
              color: AppColors.success,
            ),
            AppSpacing.verticalMd,
            _buildFeatureCard(
              icon: Icons.route,
              title: 'Routing',
              description: 'GoRouter with named routes',
              color: AppColors.warning,
            ),
            AppSpacing.verticalMd,
            _buildFeatureCard(
              icon: Icons.widgets_outlined,
              title: 'Shared Widgets',
              description: 'AppButton, AppTextField, Loading, States',
              color: AppColors.info,
            ),
            AppSpacing.verticalMd,
            _buildFeatureCard(
              icon: Icons.palette_outlined,
              title: 'Theming',
              description: 'Light & Dark theme with design tokens',
              color: AppColors.error,
            ),
            AppSpacing.verticalXxl,
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          AppSpacing.horizontalBase,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.labelLarge.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: AppColors.textTertiary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
