import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_state_widgets.dart';
import '../../domain/entities/track_point.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/repositories/touring_repository.dart';
import '../bloc/touring_detail_bloc.dart';
import '../bloc/touring_detail_event.dart';
import '../bloc/touring_detail_state.dart';

class TouringDetailPage extends StatelessWidget {
  const TouringDetailPage({
    super.key,
    required this.tourId,
  });

  final String tourId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<TouringDetailBloc>()..add(TouringDetailLoaded(tourId)),
      child: _TouringDetailView(tourId: tourId),
    );
  }
}

class _TouringDetailView extends StatefulWidget {
  const _TouringDetailView({required this.tourId});

  final String tourId;

  @override
  State<_TouringDetailView> createState() =>
      _TouringDetailViewState();
}

class _TouringDetailViewState extends State<_TouringDetailView> {
  final MapController _mapController = MapController();
  bool _fitted = false;

  void _fitRoute(List<TrackPoint> points) {
    if (_fitted || points.length < 2) return;
    final coordinates =
        points.map((point) => LatLng(point.lat, point.lng)).toList();
    _mapController.fitCamera(
      CameraFit.coordinates(
        coordinates: coordinates,
        padding: const EdgeInsets.all(32),
      ),
    );
    _fitted = true;
  }

  void _export(TourExportFormat format) {
    context.read<TouringDetailBloc>().add(
          TouringDetailExported(widget.tourId, format),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Touring'),
      ),
      body: BlocConsumer<TouringDetailBloc, TouringDetailState>(
        listener: (context, state) {
          state.maybeWhen(
            loaded: (session, points, stats, exportedPath) {
              if (exportedPath != null) {
                SharePlus.instance.share(
                  ShareParams(
                    files: [XFile(exportedPath)],
                    text: 'Ekspor detail touring',
                  ),
                );
              }
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () =>
                const Center(child: CircularProgressIndicator()),
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            loaded: (session, points, stats, exportedPath) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) _fitRoute(points);
              });

              final route =
                  points.map((point) => LatLng(point.lat, point.lng)).toList();
              return SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 320,
                      child: FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(
                          initialCenter: route.isEmpty
                              ? const LatLng(-6.200000, 106.816666)
                              : route.first,
                          initialZoom: 14,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                                AppConstants.osmUserAgentPackageName,
                          ),
                          if (route.length > 1)
                            PolylineLayer(
                              polylines: [
                                Polyline(
                                  points: route,
                                  strokeWidth: 5,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          MarkerLayer(
                            markers: [
                              if (route.isNotEmpty)
                                Marker(
                                  point: route.first,
                                  width: 38,
                                  height: 38,
                                  child: const Icon(
                                    Icons.trip_origin,
                                    size: 38,
                                    color: AppColors.success,
                                  ),
                                ),
                              if (route.length > 1)
                                Marker(
                                  point: route.last,
                                  width: 38,
                                  height: 38,
                                  child: const Icon(
                                    Icons.flag,
                                    size: 38,
                                    color: AppColors.error,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: AppSpacing.cardPadding,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            DateFormat(
                              'dd MMM yyyy, HH:mm',
                            ).format(session.startedAt.toLocal()),
                            style: AppTextStyles.h4,
                          ),
                          AppSpacing.verticalLg,
                          _StatsGrid(stats: stats),
                          AppSpacing.verticalLg,
                          Text(
                            'Kecepatan',
                            style: AppTextStyles.labelLarge,
                          ),
                          AppSpacing.verticalSm,
                          Container(
                            height: 180,
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius:
                                  BorderRadius.circular(12),
                              border:
                                  Border.all(color: AppColors.border),
                            ),
                            child: points.isEmpty
                                ? const Center(
                                    child: Text(
                                      'Tidak ada data kecepatan',
                                    ),
                                  )
                                : CustomPaint(
                                    painter: _SpeedChartPainter(points),
                                    child:
                                        const SizedBox.expand(),
                                  ),
                          ),
                          AppSpacing.verticalXl,
                          AppButton(
                            text: 'Export GPX',
                            icon: Icons.file_download_outlined,
                            width: double.infinity,
                            onPressed: () =>
                                _export(TourExportFormat.gpx),
                          ),
                          AppSpacing.verticalSm,
                          AppButton(
                            text: 'Export CSV',
                            icon: Icons.table_chart_outlined,
                            variant: AppButtonVariant.outlined,
                            width: double.infinity,
                            onPressed: () =>
                                _export(TourExportFormat.csv),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
            error: (message) => AppErrorState(
              message: message,
              onRetry: () {
                context.read<TouringDetailBloc>().add(
                      TouringDetailLoaded(widget.tourId),
                    );
              },
            ),
          );
        },
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.stats});

  final TourStats stats;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _StatCard(
          label: 'Jarak',
          value: '${stats.distanceKm.toStringAsFixed(2)} km',
        ),
        _StatCard(
          label: 'Durasi',
          value: _durationText(stats.duration),
        ),
        _StatCard(
          label: 'Rata-rata',
          value: '${stats.averageKmh.toStringAsFixed(1)} km/h',
        ),
        _StatCard(
          label: 'Maks',
          value: '${stats.maxKmh.toStringAsFixed(1)} km/h',
        ),
      ],
    );
  }

  String _durationText(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 150),
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: AppTextStyles.labelLarge,
          ),
          AppSpacing.verticalXs,
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SpeedChartPainter extends CustomPainter {
  const _SpeedChartPainter(this.points);

  final List<TrackPoint> points;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    const padding = 18.0;
    final chartWidth = size.width - padding * 2;
    final chartHeight = size.height - padding * 2;
    final maxSpeed = points
        .map((point) => point.speedKmh)
        .fold<double>(0, math.max);
    final safeMax = maxSpeed < 1 ? 1 : maxSpeed;

    final firstTime = points.first.timestamp;
    final lastTime = points.last.timestamp;
    final durationMilliseconds =
        math.max(1, lastTime.difference(firstTime).inMilliseconds);

    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = padding + chartHeight * i / 4;
      canvas.drawLine(
        Offset(padding, y),
        Offset(size.width - padding, y),
        gridPaint,
      );
    }

    final linePaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = ui.Path();
    for (var i = 0; i < points.length; i++) {
      final elapsed =
          points[i].timestamp.difference(firstTime).inMilliseconds;
      final x = padding +
          chartWidth * elapsed / durationMilliseconds;
      final y =
          padding + chartHeight * (1 - points[i].speedKmh / safeMax);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _SpeedChartPainter oldDelegate) =>
      oldDelegate.points != points;
}
