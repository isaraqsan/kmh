import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_state_widgets.dart';
import '../bloc/touring_history_bloc.dart';
import '../bloc/touring_history_event.dart';
import '../bloc/touring_history_state.dart';

class TouringHistoryPage extends StatelessWidget {
  const TouringHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<TouringHistoryBloc>()..add(const TouringHistoryLoaded()),
      child: const _TouringHistoryView(),
    );
  }
}

class _TouringHistoryView extends StatelessWidget {
  const _TouringHistoryView();

  Future<void> _confirmDelete(
    BuildContext context,
    String tourId,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus touring?'),
        content: const Text('Riwayat dan semua titik rute akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<TouringHistoryBloc>().add(
            TouringHistoryDeleted(tourId),
          );
    }
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0) return '${hours}j ${minutes}m';
    return '${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Touring'),
      ),
      body: BlocBuilder<TouringHistoryBloc, TouringHistoryState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(
              child: CircularProgressIndicator(),
            ),
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            loaded: (sessions, stats) {
              if (sessions.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada riwayat touring',
                  icon: Icons.route_outlined,
                );
              }

              return ListView.separated(
                padding: AppSpacing.cardPadding,
                itemCount: sessions.length,
                separatorBuilder: (_, __) =>
                    AppSpacing.verticalSm,
                itemBuilder: (context, index) {
                  final session = sessions[index];
                  final sessionStats = stats[session.id];
                  return InkWell(
                    onTap: () =>
                        context.push('/touring/${session.id}'),
                    child: Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: AppSpacing.cardPadding,
                        child: Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    DateFormat(
                                      'dd MMM yyyy, HH:mm',
                                    ).format(
                                      session.startedAt.toLocal(),
                                    ),
                                    style:
                                        AppTextStyles.labelLarge,
                                  ),
                                  AppSpacing.verticalSm,
                                  Wrap(
                                    spacing: 16,
                                    runSpacing: 8,
                                    children: [
                                      Text(
                                        '${sessionStats?.distanceKm.toStringAsFixed(2) ?? '0.00'} km',
                                        style:
                                            AppTextStyles.bodyMedium,
                                      ),
                                      Text(
                                        _formatDuration(
                                          sessionStats?.duration ??
                                              Duration.zero,
                                        ),
                                        style:
                                            AppTextStyles.bodyMedium,
                                      ),
                                      Text(
                                        '${sessionStats?.averageKmh.toStringAsFixed(1) ?? '0.0'} km/h',
                                        style:
                                            AppTextStyles.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: AppColors.error,
                              ),
                              onPressed: () => _confirmDelete(
                                context,
                                session.id,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
            error: (message) => AppErrorState(
              message: message,
              onRetry: () {
                context.read<TouringHistoryBloc>().add(
                      const TouringHistoryLoaded(),
                    );
              },
            ),
          );
        },
      ),
    );
  }
}
