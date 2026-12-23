import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:share_plus/share_plus.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../domain/entities/track_point.dart';
import '../../domain/repositories/touring_repository.dart';
import '../bloc/touring_bloc.dart';
import '../bloc/touring_event.dart';
import '../bloc/touring_state.dart';

class TouringPage extends StatelessWidget {
  const TouringPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TouringBloc>()..add(const TouringResumed()),
      child: const _TouringView(),
    );
  }
}

class _TouringView extends StatefulWidget {
  const _TouringView();

  @override
  State<_TouringView> createState() => _TouringViewState();
}

class _TouringViewState extends State<_TouringView> {
  final MapController _mapController = MapController();
  bool _followPosition = true;

  void _recenter(TrackPoint? point) {
    if (point == null) return;
    setState(() => _followPosition = true);
    _mapController.move(
      LatLng(point.lat, point.lng),
      _mapController.camera.zoom,
    );
  }

  Future<void> _finish() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Akhiri touring?'),
        content: const Text('Rute dan statistik akan disimpan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Akhiri'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<TouringBloc>().add(const TouringFinished());
    }
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TouringBloc, TouringState>(
      listener: (context, state) {
        if (state.latestPoint != null && _followPosition) {
          _mapController.move(
            LatLng(state.latestPoint!.lat, state.latestPoint!.lng),
            _mapController.camera.zoom,
          );
        }

        if (state.exportedPath != null) {
          SharePlus.instance.share(
            ShareParams(
              files: [XFile(state.exportedPath!)],
              text: 'Ekspor touring',
            ),
          );
        }
      },
      builder: (context, state) {
        final point = state.latestPoint;
        final center = point == null
            ? const LatLng(-6.200000, 106.816666)
            : LatLng(point.lat, point.lng);
        final route = state.routePoints
            .map((item) => LatLng(item.lat, item.lng))
            .toList();

        return Scaffold(
          backgroundColor: AppColors.darkBackground,
          appBar: AppBar(
            backgroundColor: AppColors.darkSurface,
            foregroundColor: AppColors.darkTextPrimary,
            title: const Text('Tracking Touring'),
            actions: [
              IconButton(
                tooltip: 'Riwayat',
                icon: const Icon(Icons.history),
                onPressed: () => context.push(AppRouter.touringHistory),
              ),
              IconButton(
                tooltip: 'Ikuti posisi',
                icon: Icon(
                  _followPosition
                      ? Icons.my_location
                      : Icons.location_searching,
                  color: _followPosition
                      ? AppColors.primaryLight
                      : AppColors.darkTextSecondary,
                ),
                onPressed: () => _recenter(point),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Column(
              children: [
                SizedBox(
                  height: 310,
                  child: Stack(
                    children: [
                      FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(
                          initialCenter: center,
                          initialZoom: 16,
                          onPositionChanged: (camera, hasGesture) {
                            if (hasGesture &&
                                _followPosition &&
                                mounted) {
                              setState(() => _followPosition = false);
                            }
                          },
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                                AppConstants.osmUserAgentPackageName,
                          ),
                          PolylineLayer(
                            polylines: [
                              if (route.length > 1)
                                Polyline(
                                  points: route,
                                  strokeWidth: 5,
                                  color: AppColors.primaryLight,
                                ),
                            ],
                          ),
                          MarkerLayer(
                            markers: [
                              if (point != null)
                                Marker(
                                  point: LatLng(point.lat, point.lng),
                                  width: 44,
                                  height: 44,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.white,
                                        width: 3,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.navigation,
                                      color: AppColors.white,
                                      size: 22,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      Positioned(
                        right: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          color: AppColors.white,
                          child: Text(
                            '© OpenStreetMap contributors',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: AppColors.darkBackground,
                    child: SingleChildScrollView(
                      padding: AppSpacing.cardPadding,
                      child: _buildDashboard(context, state),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDashboard(BuildContext context, TouringState state) {
    if (state.status == TouringStatus.error) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.location_off,
            size: 56,
            color: AppColors.error,
          ),
          AppSpacing.verticalBase,
          Text(
            state.errorMessage ?? 'Tracking tidak dapat dimulai',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.darkTextPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          AppSpacing.verticalBase,
          if (state.canOpenSettings)
            AppButton(
              text: 'Buka Pengaturan',
              icon: Icons.settings,
              width: double.infinity,
              onPressed: () async {
                await Geolocator.openLocationSettings();
              },
            ),
          AppSpacing.verticalSm,
          AppButton(
            text: 'Coba Lagi',
            variant: AppButtonVariant.outlined,
            width: double.infinity,
            onPressed: () {
              context.read<TouringBloc>().add(const TouringStarted());
            },
          ),
        ],
      );
    }

    if (state.status == TouringStatus.finished) {
      return Column(
        children: [
          Text(
            'Ringkasan Touring',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.darkTextPrimary,
            ),
          ),
          AppSpacing.verticalLg,
          _buildStats(state),
          AppSpacing.verticalXl,
          AppButton(
            text: 'Export GPX',
            icon: Icons.file_download_outlined,
            width: double.infinity,
            onPressed: () {
              context.read<TouringBloc>().add(
                    const TouringExported(TourExportFormat.gpx),
                  );
            },
          ),
          AppSpacing.verticalSm,
          AppButton(
            text: 'Export CSV',
            icon: Icons.table_chart_outlined,
            variant: AppButtonVariant.outlined,
            width: double.infinity,
            onPressed: () {
              context.read<TouringBloc>().add(
                    const TouringExported(TourExportFormat.csv),
                  );
            },
          ),
        ],
      );
    }

    final isTracking = state.status == TouringStatus.tracking;
    final isRequesting =
        state.status == TouringStatus.requestingPermission;
    final speed = state.latestPoint?.speedKmh ?? 0;

    return Column(
      children: [
        Text(
          speed.toStringAsFixed(0),
          style: AppTextStyles.h1.copyWith(
            color: AppColors.white,
            fontSize: 72,
            height: 1,
          ),
        ),
        Text(
          'km/h',
          style: AppTextStyles.labelLarge.copyWith(
            color: AppColors.primaryLight,
          ),
        ),
        AppSpacing.verticalLg,
        _buildStats(state),
        AppSpacing.verticalXl,
        if (!isTracking)
          AppButton(
            text: isRequesting ? 'Meminta Izin...' : 'Mulai Touring',
            icon: Icons.play_arrow,
            size: AppButtonSize.large,
            isLoading: isRequesting,
            width: double.infinity,
            onPressed: isRequesting
                ? null
                : () {
                    context.read<TouringBloc>().add(
                          const TouringStarted(),
                        );
                  },
          )
        else
          AppButton(
            text: 'Akhiri Touring',
            icon: Icons.stop,
            size: AppButtonSize.large,
            width: double.infinity,
            onPressed: _finish,
          ),
      ],
    );
  }

  Widget _buildStats(TouringState state) {
    final stats = state.stats;
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            label: 'Jarak',
            value: '${stats.distanceKm.toStringAsFixed(2)} km',
          ),
        ),
        Expanded(
          child: _StatTile(
            label: 'Durasi',
            value: _formatDuration(stats.duration),
          ),
        ),
        Expanded(
          child: _StatTile(
            label: 'Rata-rata',
            value: '${stats.averageKmh.toStringAsFixed(1)} km/h',
          ),
        ),
        Expanded(
          child: _StatTile(
            label: 'Maks',
            value: '${stats.maxKmh.toStringAsFixed(1)} km/h',
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.labelLarge.copyWith(
            color: AppColors.darkTextPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        AppSpacing.verticalXs,
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.darkTextSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
