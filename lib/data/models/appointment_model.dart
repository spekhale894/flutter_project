class AppointmentModel {
  final String id;
  final String userId;
  final String providerName;
  final String category;
  final DateTime date;
  final String timeSlot;
  final double fee;
  final String status;

  AppointmentModel({
    required this.id,
    required this.userId,
    required this.providerName,
    required this.category,
    required this.date,
    required this.timeSlot,
    required this.fee,
    this.status = 'Upcoming',
  });
}