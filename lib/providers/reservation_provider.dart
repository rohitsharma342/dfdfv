import 'package:flutter/material.dart';
import '../models/reservation.dart';
import '../data/static_data.dart';

class ReservationProvider with ChangeNotifier {
  List<Reservation> _reservations = [];
  bool _isLoading = false;
  String? _error;

  List<Reservation> get reservations => _reservations;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<String> get availableTimes => StaticData.availableTimes;

  List<Reservation> get upcomingReservations => _reservations
      .where((r) =>
          r.date.isAfter(DateTime.now()) &&
          r.status != ReservationStatus.cancelled)
      .toList();

  List<Reservation> get pastReservations => _reservations
      .where((r) =>
          r.date.isBefore(DateTime.now()) ||
          r.status == ReservationStatus.completed)
      .toList();

  ReservationProvider() {
    loadReservations();
  }

  Future<void> loadReservations() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _reservations = StaticData.getSampleReservations();

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> makeReservation({
    required DateTime date,
    required String time,
    required int numberOfGuests,
    String specialRequests = '',
  }) async {
    _error = null;

    if (date.isBefore(DateTime.now())) {
      _error = 'Please select a future date';
      notifyListeners();
      return false;
    }

    if (numberOfGuests < 1) {
      _error = 'Number of guests must be at least 1';
      notifyListeners();
      return false;
    }

    if (numberOfGuests > 20) {
      _error = 'For parties larger than 20, please call us directly';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final newReservation = Reservation(
      id: 'RES${DateTime.now().millisecondsSinceEpoch}',
      date: date,
      time: time,
      numberOfGuests: numberOfGuests,
      specialRequests: specialRequests,
      status: ReservationStatus.pending,
      createdAt: DateTime.now(),
    );

    _reservations.insert(0, newReservation);

    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> cancelReservation(String reservationId) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    final index = _reservations.indexWhere((r) => r.id == reservationId);

    if (index != -1) {
      _reservations[index] = _reservations[index].copyWith(
        status: ReservationStatus.cancelled,
      );
    }

    _isLoading = false;
    notifyListeners();
    return true;
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}