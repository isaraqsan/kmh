import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../../domain/entities/tour_session.dart';
import '../../domain/entities/track_point.dart';
import '../models/tour_session_model.dart';

abstract class TouringLocalDataSource {
  Future<TourSessionModel> insertSession(TourSession session);
  Future<TourSessionModel?> getActiveSession();
  Future<void> finishSession(String tourId, DateTime endedAt);
  Future<List<TourSessionModel>> getHistory();
  Future<TourSessionModel?> getSession(String tourId);
  Future<void> insertPoint(String tourId, TrackPoint point);
  Future<List<TrackPoint>> getPoints(String tourId);
  Future<void> deleteTour(String tourId);
}

class TouringLocalDataSourceImpl implements TouringLocalDataSource {
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final directory = await getApplicationDocumentsDirectory();
    final filePath =
        '${directory.path}${Platform.pathSeparator}touring.db';
    _database = await openDatabase(
      filePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE tour_sessions ('
          'id TEXT PRIMARY KEY, '
          'started_at TEXT NOT NULL, '
          'ended_at TEXT, '
          'status TEXT NOT NULL'
          ')',
        );
        await db.execute(
          'CREATE TABLE tour_points ('
          'id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'tour_id TEXT NOT NULL, '
          'lat REAL NOT NULL, '
          'lng REAL NOT NULL, '
          'speed_kmh REAL NOT NULL, '
          'accuracy REAL NOT NULL, '
          'altitude REAL NOT NULL, '
          'heading REAL NOT NULL, '
          'timestamp TEXT NOT NULL, '
          'FOREIGN KEY(tour_id) REFERENCES tour_sessions(id) ON DELETE CASCADE'
          ')',
        );
        await db.execute(
          'CREATE INDEX idx_tour_points_tour_id ON tour_points(tour_id)',
        );
      },
    );
    return _database!;
  }

  @override
  Future<TourSessionModel> insertSession(TourSession session) async {
    final db = await database;
    await db.insert(
      'tour_sessions',
      {
        'id': session.id,
        'started_at': session.startedAt.toUtc().toIso8601String(),
        'ended_at': session.endedAt?.toUtc().toIso8601String(),
        'status': session.status.name,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return TourSessionModel.fromEntity(session);
  }

  TourSessionModel _sessionFromMap(Map<String, Object?> map) =>
      TourSessionModel(
        id: map['id'] as String,
        startedAt: DateTime.parse(map['started_at'] as String),
        endedAt: map['ended_at'] == null
            ? null
            : DateTime.parse(map['ended_at'] as String),
        status: map['status'] as String,
      );

  @override
  Future<TourSessionModel?> getActiveSession() async {
    final db = await database;
    final rows = await db.query(
      'tour_sessions',
      where: 'status = ?',
      whereArgs: ['active'],
      orderBy: 'started_at DESC',
      limit: 1,
    );
    return rows.isEmpty ? null : _sessionFromMap(rows.first);
  }

  @override
  Future<void> finishSession(String tourId, DateTime endedAt) async {
    final db = await database;
    await db.update(
      'tour_sessions',
      {
        'ended_at': endedAt.toUtc().toIso8601String(),
        'status': 'finished',
      },
      where: 'id = ?',
      whereArgs: [tourId],
    );
  }

  @override
  Future<List<TourSessionModel>> getHistory() async {
    final db = await database;
    final rows = await db.query(
      'tour_sessions',
      orderBy: 'started_at DESC',
    );
    return rows.map(_sessionFromMap).toList();
  }

  @override
  Future<TourSessionModel?> getSession(String tourId) async {
    final db = await database;
    final rows = await db.query(
      'tour_sessions',
      where: 'id = ?',
      whereArgs: [tourId],
      limit: 1,
    );
    return rows.isEmpty ? null : _sessionFromMap(rows.first);
  }

  @override
  Future<void> insertPoint(String tourId, TrackPoint point) async {
    final db = await database;
    await db.insert('tour_points', {
      'tour_id': tourId,
      'lat': point.lat,
      'lng': point.lng,
      'speed_kmh': point.speedKmh,
      'accuracy': point.accuracy,
      'altitude': point.altitude,
      'heading': point.heading,
      'timestamp': point.timestamp.toUtc().toIso8601String(),
    });
  }

  @override
  Future<List<TrackPoint>> getPoints(String tourId) async {
    final db = await database;
    final rows = await db.query(
      'tour_points',
      where: 'tour_id = ?',
      whereArgs: [tourId],
      orderBy: 'timestamp ASC',
    );
    return rows
        .map(
          (row) => TrackPoint(
            lat: row['lat'] as double,
            lng: row['lng'] as double,
            speedKmh: row['speed_kmh'] as double,
            accuracy: row['accuracy'] as double,
            altitude: row['altitude'] as double,
            heading: row['heading'] as double,
            timestamp: DateTime.parse(row['timestamp'] as String),
          ),
        )
        .toList();
  }

  @override
  Future<void> deleteTour(String tourId) async {
    final db = await database;
    await db.delete(
      'tour_points',
      where: 'tour_id = ?',
      whereArgs: [tourId],
    );
    await db.delete(
      'tour_sessions',
      where: 'id = ?',
      whereArgs: [tourId],
    );
  }
}
