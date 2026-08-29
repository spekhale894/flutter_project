import 'package:flutter/material.dart';
import '../../data/models/appointment_model.dart';
import '../../data/repositories/appointment_repository.dart';


class MyAppointmentsScreen extends StatefulWidget {
  final AppointmentRepository repository;
  final String userId;

  const MyAppointmentsScreen({
    super.key,
    required this.repository,
    this.userId = 'user_123',
  });

  @override
  State<MyAppointmentsScreen> createState() => _MyAppointmentsScreenState();
}

class _MyAppointmentsScreenState extends State<MyAppointmentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<AppointmentModel> _appointments = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadAppointments();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadAppointments() async {
    setState(() => _isLoading = true);
    final data = await widget.repository.fetchUserAppointments(widget.userId);
    setState(() {
      _appointments = data;
      _isLoading = false;
    });
  }

  Future<void> _confirmAndCancel(AppointmentModel appointment) async {
    final shouldCancel = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Appointment'),
        content: Text(
          'Are you sure you want to cancel your appointment with ${appointment.providerName} on ${appointment.date.year}-${appointment.date.month}-${appointment.date.day} at ${appointment.timeSlot}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('No, Keep It'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Yes, Cancel', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (shouldCancel == true) {
      await widget.repository.cancelAppointment(appointment.id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appointment cancelled successfully.')),
      );
      _loadAppointments(); // Refresh UI
    }
  }

  Widget _buildAppointmentList(List<AppointmentModel> list, {bool allowCancel = false}) {
    if (list.isEmpty) {
      return const Center(
        child: Text('No appointments found in this section.',
            style: TextStyle(color: Colors.grey)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.providerName,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Chip(
                      label: Text(
                        item.status,
                        style: const TextStyle(fontSize: 12),
                      ),
                      backgroundColor: item.status == 'Upcoming'
                          ? Colors.teal.shade100
                          : item.status == 'Completed'
                              ? Colors.blue.shade100
                              : Colors.red.shade100,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Category: ${item.category}'),
                Text('Date: ${item.date.year}-${item.date.month}-${item.date.day}'),
                Text('Time: ${item.timeSlot}'),
                Text('Fee: \$${item.fee.toStringAsFixed(0)}'),
                if (allowCancel) ...[
                  const Divider(height: 24),
                  Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                      ),
                      onPressed: () => _confirmAndCancel(item),
                      child: const Text('Cancel Appointment'),
                    ),
                  ),
                ]
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final upcoming =
        _appointments.where((a) => a.status == 'Upcoming').toList();
    final completed =
        _appointments.where((a) => a.status == 'Completed').toList();
    final cancelled =
        _appointments.where((a) => a.status == 'Cancelled').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildAppointmentList(upcoming, allowCancel: true),
                _buildAppointmentList(completed),
                _buildAppointmentList(cancelled),
              ],
            ),
    );
  }
}