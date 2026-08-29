import 'package:flutter/material.dart';
import '../../data/models/doctor_model.dart';

class DetailsScreen extends StatelessWidget {
  final DoctorModel doctor;

  const DetailsScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Doctor Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Info Card
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  child: Text(doctor.name[0], style: const TextStyle(fontSize: 32)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(doctor.name,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      Text(doctor.category,
                          style: TextStyle(color: Colors.grey.shade700)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          Text(' ${doctor.rating}  •  ${doctor.experience} exp'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 32),

            // Location & Fee
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.teal),
                    const SizedBox(width: 4),
                    Text(doctor.location),
                  ],
                ),
                Text(
                  '\$${doctor.fee.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // About Section
            const Text('About Doctor',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(doctor.description,
                style: const TextStyle(height: 1.4, color: Colors.black87)),
            const SizedBox(height: 24),

            // Available Days
            const Text('Available Days',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: doctor.availableDays
                  .map((day) => Chip(label: Text(day)))
                  .toList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () {
              // Navigation to appointment booking screen goes here
            },
            child: const Text('Book Appointment'),
          ),
        ),
      ),
    );
  }
}