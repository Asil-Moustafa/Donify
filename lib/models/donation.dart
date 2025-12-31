//import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

class Donation {
  Donation({
    required this.id,
    required this.title,
    required this.date,
    required this.info,
    required this.category,
    required this.location,
    this.status = DonationStatus.pending,
  });

  final String id; // = Uuid().v4();
  final String title;
  final DateTime date;
  final String info;
  final Category category;
  final Location location;
  final DonationStatus status;

  String get formattedDate {
    return DateFormat.yMd().format(date);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'info': info,
      'date': date.millisecondsSinceEpoch,
      'category': category.name,
      'location': location.name,
      'status': status.name,
    };
  }
}

enum Category { food, cloth, money, furniture, medicine }

enum DonationStatus { pending, used }

enum Location {
  beirut,
  tripoli,
  south,
  baalbek,
  bekaa,
  mount_lebanon,
  nabatieh,
}

final categoryImage = {
  Category.food: 'assets/images/food.png',
  Category.cloth: 'assets/images/cloth.png',
  Category.money: 'assets/images/money.png',
  Category.furniture: 'assets/images/furniture.png',
  Category.medicine: 'assets/images/medicine.png',
};
