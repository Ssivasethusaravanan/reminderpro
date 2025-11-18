import 'package:firebase_database/firebase_database.dart';

abstract class HomeRemoteDataSource {
  Future<Map<String, dynamic>> getHomeStats(String userId);
  Stream<Map<String, dynamic>> watchHomeStats(String userId);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final FirebaseDatabase database;

  HomeRemoteDataSourceImpl({required this.database});

  DatabaseReference _remindersRef(String userId) {
    return database.ref('users/$userId/reminders');
  }

  @override
  Future<Map<String, dynamic>> getHomeStats(String userId) async {
    try {
      final snapshot = await _remindersRef(userId).get();

      if (!snapshot.exists) {
        return {
          'activeCount': 0,
          'completedCount': 0,
          'pendingCount': 0,
          'overdueCount': 0,
        };
      }

      final data = snapshot.value as Map<dynamic, dynamic>;
      return _calculateStats(data);
    } catch (e) {
      throw Exception('Failed to get home stats: $e');
    }
  }

  @override
  Stream<Map<String, dynamic>> watchHomeStats(String userId) {
    return _remindersRef(userId).onValue.map((event) {
      if (!event.snapshot.exists) {
        return {
          'activeCount': 0,
          'completedCount': 0,
          'pendingCount': 0,
          'overdueCount': 0,
        };
      }

      final data = event.snapshot.value as Map<dynamic, dynamic>;
      return _calculateStats(data);
    }).handleError((error) {
      throw Exception('Failed to watch home stats: $error');
    });
  }

  Map<String, dynamic> _calculateStats(Map<dynamic, dynamic> remindersData) {
    int activeCount = 0;
    int completedCount = 0;
    int pendingCount = 0;
    int overdueCount = 0;

    final now = DateTime.now();

    remindersData.forEach((key, value) {
      if (value is Map) {
        final reminderMap = Map<String, dynamic>.from(value as Map);
        final isCompleted = reminderMap['isCompleted'] as bool? ?? false;
        final dateTimeStr = reminderMap['dateTime'] as String?;

        if (dateTimeStr != null) {
          try {
            final reminderDateTime = DateTime.parse(dateTimeStr);

            if (isCompleted) {
              completedCount++;
            } else if (reminderDateTime.isBefore(now)) {
              overdueCount++;
            } else if (reminderDateTime.difference(now).inHours <= 24) {
              activeCount++;
            } else {
              pendingCount++;
            }
          } catch (e) {
            // Invalid date format, skip
          }
        }
      }
    });

    return {
      'activeCount': activeCount,
      'completedCount': completedCount,
      'pendingCount': pendingCount,
      'overdueCount': overdueCount,
    };
  }
}
