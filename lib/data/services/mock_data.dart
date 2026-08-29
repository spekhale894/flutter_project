import '../models/doctor_model.dart';

final List<DoctorModel> sampleDoctors = [
  DoctorModel(
    id: 'doc_1',
    name: 'Dr. Sarah Jenkins',
    category: 'General',
    rating: 4.9,
    experience: '8 Years',
    location: 'Downtown Medical Center',
    imageUrl: 'https://via.placeholder.com/150',
    description: 'Dr. Sarah is an experienced general physician specializing in preventive care and routine checkups.',
    fee: 50.0,
    availableDays: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
    availableSlots: ['09:00 AM', '10:00 AM', '02:00 PM', '04:00 PM'],
  ),
  DoctorModel(
    id: 'doc_2',
    name: 'Dr. Michael Chang',
    category: 'Specialist',
    rating: 4.8,
    experience: '12 Years',
    location: 'City Cardiology Clinic',
    imageUrl: 'https://via.placeholder.com/150',
    description: 'Board-certified cardiologist focused on cardiovascular health, hypertension, and preventive care.',
    fee: 85.0,
    availableDays: ['Mon', 'Wed', 'Fri'],
    availableSlots: ['11:00 AM', '01:00 PM', '03:00 PM'],
  ),
];