import '../../domain/entities/tour_session.dart';
import '../../domain/entities/track_point.dart';

class TourExportGenerator {
  static String gpx(TourSession session, List<TrackPoint> points) {
    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
      ..writeln(
        '<gpx version="1.1" creator="base_flutter" '
        'xmlns="http://www.topografix.com/GPX/1/1">',
      )
      ..writeln('<trk>')
      ..writeln('<name>${_escapeXml(session.id)}</name>')
      ..writeln('<trkseg>');

    for (final point in points) {
      buffer
        ..writeln(
          '<trkpt lat="${_formatNumber(point.lat)}" '
          'lon="${_formatNumber(point.lng)}">',
        )
        ..writeln('<ele>${_formatNumber(point.altitude)}</ele>')
        ..writeln('<time>${point.timestamp.toUtc().toIso8601String()}</time>')
        ..writeln('</trkpt>');
    }

    buffer
      ..writeln('</trkseg>')
      ..writeln('</trk>')
      ..writeln('</gpx>');
    return buffer.toString();
  }

  static String csv(List<TrackPoint> points) {
    final buffer = StringBuffer(
      'timestamp,lat,lng,speed_kmh,accuracy,altitude\n',
    );
    for (final point in points) {
      buffer.writeln(
        '${point.timestamp.toUtc().toIso8601String()},'
        '${_formatNumber(point.lat)},'
        '${_formatNumber(point.lng)},'
        '${_formatNumber(point.speedKmh)},'
        '${_formatNumber(point.accuracy)},'
        '${_formatNumber(point.altitude)}',
      );
    }
    return buffer.toString();
  }

  static String _formatNumber(double value) =>
      value.toStringAsFixed(value % 1 == 0 ? 1 : 6);

  static String _escapeXml(String value) => value
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&apos;');
}
