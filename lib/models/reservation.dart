enum ReservationStatus { pending, confirmed, cancelled, completed }

class Reservation {
  final String id;
  final DateTime date;
  final String time;
  final int numberOfGuests;
  final String specialRequests;
  final ReservationStatus status;
  final DateTime createdAt;

  Reservation({
    required this.id,
    required this.date,
    required this.time,
    required this.numberOfGuests,
    this.specialRequests = '',
    this.status = ReservationStatus.pending,
    required this.createdAt,
  });

  Reservation copyWith({
    String? id,
    DateTime? date,
    String? time,
    int? numberOfGuests,
    String? specialRequests,
    ReservationStatus? status,
    DateTime? createdAt,
  }) {
    return Reservation(
      id: id ?? this.id,
      date: date ?? this.date,
      time: time ?? this.time,
      numberOfGuests: numberOfGuests ?? this.numberOfGuests,
      specialRequests: specialRequests ?? this.specialRequests,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  String get statusText {
    switch (status) {
      case ReservationStatus.pending:
        return 'Pending';
      case ReservationStatus.confirmed:
        return 'Confirmed';
      case ReservationStatus.cancelled:
        return 'Cancelled';
      case ReservationStatus.completed:
        return 'Completed';
    }
  }
}