class DoctorModel {
  final String id;
  final String name;
  final String category;
  final double rating;
  final String experience;
  final String location;
  final String imageUrl;
  final String description;
  final double fee;
  final List<String> availableDays;
  final List<String> availableSlots;

  DoctorModel({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.experience,
    required this.location,
    required this.imageUrl,
    required this.description,
    required this.fee,
    required this.availableDays,
    required this.availableSlots,
  });
}