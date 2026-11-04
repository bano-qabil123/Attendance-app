// ─────────────────────────────────────────────────────────────
//  SECTION 2 — SERVICES
//  Services talk to Firebase, REST APIs, device GPS, etc.
//  They have NO idea about Flutter or UI.
//  They just fetch, post, and return data.
// ─────────────────────────────────────────────────────────────

// ── 2A. AttendanceService
//    Responsible for: fetching attendance records
import 'package:attendance/models/attendance_record_model.dart';

class AttendanceService {
  static const _backendNotConfiguredMessage =
      'Attendance backend is not configured in this public build.';

  // Get attendance history for one user (for History screen).
  // Do not return fabricated attendance records when there is no backend.
  Future<List<AttendanceRecord>> getUserAttendance(String userId) async {
    throw StateError(_backendNotConfiguredMessage);
  }

  // Get today's attendance for all employees (for the Admin screen).
  Future<List<AttendanceRecord>> getTodayAllAttendance() async {
    throw StateError(_backendNotConfiguredMessage);
  }

  // Submit attendance only when a real backend is configured. A delay alone
  // must not be treated as a successful attendance submission.
  Future<void> submitAttendance({
    required String userId,
    required bool isPresent,
    required String device,
  }) async {
    throw StateError(_backendNotConfiguredMessage);
  }
}
