import 'package:donify/models/donation.dart';
//import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

class Request {
  Request({
    required this.id,
    required this.name,
    required this.date,
    required this.location,
    required this.category,
    required this.phoneNumber,
    required this.status,
  });

  final String id; // = Uuid().v4();
  final String name;
  final DateTime date;
  final int phoneNumber;
  final Location location;
  final Category category;
  final Status status;

  String get formattedDate {
    return DateFormat.yMd().format(date);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'category': category.name,
      'location': location.name,
      'date': date.millisecondsSinceEpoch,
      'status': status.name,
    };
  }
}

enum Status { pending, done }
