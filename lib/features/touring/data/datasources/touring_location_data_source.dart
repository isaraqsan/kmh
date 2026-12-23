import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/track_point.dart';
import '../utils/touring_tracking_utils.dart';

abstract class TouringLocationDataSource {
  Stream<TrackPoint> watchPositions();
}

class TouringLocationDataSourceImpl implements TouringLocationDataSource {
  StreamSubscription<Position>? _subscription;
  StreamController<TrackPoint>? _controller;
  DateTime? _lastAcceptedAt;

  @override
  Stream<TrackPoint> watchPositions() {
    _controller?.close();
    _controller = StreamController<TrackPoint>.broadcast();

    LocationSettings settings;
    if (!kIsWeb && Platform.isAndroid) {
      settings = AndroidSettings(
        intervalDuration: AppConstants.tourRecordingInterval,
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'Touring aktif',
          notificationText: 'Rute dan kecepatan sedang direkam',
          notificationChannelName: 'Tracking Touring',
          setOngoing: true,
        ),
      );
    } else if (!kIsWeb && Platform.isIOS) {
      settings = AppleSettings(
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
        pauseLocationUpdatesAutomatically: false,
      );
    } else {
      settings = const LocationSettings(
        distanceFilter: 0,
        accuracy: LocationAccuracy.best,
      );
    }

    _subscription = Geolocator.getPositionStream(
      locationSettings: settings,
    ).listen(
      (position) {
        final now = position.timestamp;
        if (!kIsWeb && Platform.isIOS) {
          if (_lastAcceptedAt != null &&
              now.difference(_lastAcceptedAt!) <
                  AppConstants.tourRecordingInterval) {
            return;
          }
          _lastAcceptedAt = now;
        }

        final point = TouringTrackingUtils.filterPosition(position);
        if (TouringTrackingUtils.acceptsPoint(point)) {
          _controller?.add(point);
        }
      },
      onError: _controller?.addError,
    );

    return _controller!.stream;
  }

  void dispose() {
    _subscription?.cancel();
    _controller?.close();
  }
}
