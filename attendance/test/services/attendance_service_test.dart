import 'package:attendance/services/attendance_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AttendanceService without a configured backend', () {
    final service = AttendanceService();

    test('does not return fabricated user history', () async {
      await expectLater(
        service.getUserAttendance('EMP001'),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            contains('backend is not configured'),
          ),
        ),
      );
    });

    test('does not return fabricated admin attendance', () async {
      await expectLater(
        service.getTodayAllAttendance(),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            contains('backend is not configured'),
          ),
        ),
      );
    });

    test('does not report attendance as submitted without a backend', () async {
      await expectLater(
        service.submitAttendance(
          userId: 'EMP001',
          isPresent: true,
          device: 'test-device',
        ),
        throwsA(isA<StateError>()),
      );
    });
  });
}
