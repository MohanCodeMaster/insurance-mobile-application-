import 'dart:async';
import '../models/complaint.dart';

class ApiService {
  // Simulate network delay
  Future<void> _simulateDelay() async {
    await Future.delayed(Duration(seconds: 1));
  }

  // Mock data store
  final List<Complaint> _mockComplaints = [];

  // GET: Fetch complaints
  Future<List<Complaint>> getComplaints() async {
    await _simulateDelay();
    // Return mock data or empty list
    return List.from(_mockComplaints);
  }

  // POST: Create complaint
  Future<Complaint> createComplaint(Complaint complaint) async {
    await _simulateDelay();
    _mockComplaints.add(complaint);
    return complaint;
  }

  // PUT: Update complaint status
  Future<Complaint> updateComplaintStatus(String id, String newStatus) async {
    await _simulateDelay();
    final index = _mockComplaints.indexWhere((c) => c.id == id);
    if (index != -1) {
      final old = _mockComplaints[index];
      final updated = Complaint(
        id: old.id,
        title: old.title,
        description: old.description,
        category: old.category,
        priority: old.priority,
        status: newStatus,
        timestamp: old.timestamp,
      );
      _mockComplaints[index] = updated;
      return updated;
    }
    throw Exception('Complaint not found');
  }

  // DELETE: Delete complaint
  Future<void> deleteComplaint(String id) async {
    await _simulateDelay();
    _mockComplaints.removeWhere((c) => c.id == id);
  }
}
