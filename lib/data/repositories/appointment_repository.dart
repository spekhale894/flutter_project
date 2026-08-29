import '../models/appointment_model.dart';

class AppointmentRepository {
  final List<AppointmentModel> _mockDatabase = [];

  Future<List<AppointmentModel>> fetchUserAppointments(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockDatabase.where((item) => item.userId == userId).toList();
  }

  Future<bool> bookAppointment(AppointmentModel appointment) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockDatabase.add(appointment);
    return true;
  }

  Future<void> cancelAppointment(String appointmentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _mockDatabase.indexWhere((item) => item.id == appointmentId);
    if (index != -1) {
      final old = _mockDatabase[index];
      _mockDatabase[index] = AppointmentModel(
        id: old.id,
        userId: old.userId,
        providerName: old.providerName,
        category: old.category,
        date: old.date,
        timeSlot: old.timeSlot,
        fee: old.fee,
        status: 'Cancelled',
      );
    }
  }
}