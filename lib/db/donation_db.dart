import 'package:donify/db/database.dart';
import 'package:donify/models/donation.dart';

class DonationDb {
  Future<void> insertDonation(Donation donation) async {
    DonifyDatabase database = DonifyDatabase();
    final db = await database.getDatabase();
    db.insert('donations', donation.toMap());
  }

  Future<List<Donation>> loadDonations() async {
    DonifyDatabase database = DonifyDatabase();
    final db = await database.getDatabase();

    // get all donations from the database
    final result = await db.query('donations');

    // map every row into a Donation object
    List<Donation> resultList = result.map((row) {
      return Donation(
        id: row['id'] as String,
        title: row['title'] as String,
        info: row['info'] as String,
        // convert the date int from milliseconds to a DateTime object
        date: DateTime.fromMillisecondsSinceEpoch(row['date'] as int),
        category: Category.values.firstWhere((c) => c.name == row['category']),
        location: Location.values.firstWhere((l) => l.name == row['location']),
        status: DonationStatus.values.firstWhere(
          (s) => s.name == row['status'],
        ),
      );
    }).toList();

    // return the resulting donations list
    return resultList;
  }

  Future<void> updateDonation(Donation donation) async {
    final db = await DonifyDatabase().getDatabase();
    await db.update(
      'donations',
      {'status': donation.status.name},
      where: 'id = ?',
      whereArgs: [donation.id],
    );
  }

  void deleteDonation(Donation donation) async {
    DonifyDatabase database = DonifyDatabase();
    final db = await database.getDatabase();
    db.delete('donations', where: 'id = ?', whereArgs: [donation.id]);
  }
}
