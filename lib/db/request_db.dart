import 'package:donify/db/database.dart';
import 'package:donify/models/donation.dart';
import 'package:donify/models/request.dart';

class RequestDb {
  Future<void> insertRequest(Request request) async {
    DonifyDatabase database = DonifyDatabase();
    final db = await database.getDatabase();
    db.insert('requests', {
      'id': request.id,
      'name': request.name,
      'phoneNumber': request.phoneNumber,
      'date': request.date.millisecondsSinceEpoch,
      'category': request.category.name,
      'location': request.location.name,
      'status': request.status.name,
    });
  }

  Future<List<Request>> loadRequests() async {
    DonifyDatabase database = DonifyDatabase();
    final db = await database.getDatabase();
    final result = await db.query('requests');
    List<Request> resultList = result.map((row) {
      final dynamic phoneRaw = row['phoneNumber'];
      final int phoneNumber = phoneRaw is int
          ? phoneRaw
          : int.tryParse(phoneRaw?.toString() ?? '') ?? 0;
      final dynamic dateRaw = row['date'];
      final int dateMillis = dateRaw is int
          ? dateRaw
          : int.tryParse(dateRaw?.toString() ?? '') ?? 0;

      return Request(
        id: row['id'] as String,
        name: row['name'] as String,
        phoneNumber: phoneNumber,
        date: DateTime.fromMillisecondsSinceEpoch(dateMillis),
        category: Category.values.firstWhere((c) => c.name == row['category']),
        location: Location.values.firstWhere((l) => l.name == row['location']),
        status: Status.values.firstWhere((l) => l.name == row['status']),
      );
    }).toList();
    return resultList;
  }

  Future<void> updateRequest(Request request) async {
    final db = await DonifyDatabase().getDatabase();
    await db.update(
      'requests',
      request.toMap(),
      where: 'id = ?',
      whereArgs: [request.id],
    );
  }

  void deleteRequest(Request request) async {
    DonifyDatabase database = DonifyDatabase();
    final db = await database.getDatabase();
    db.delete('requests', where: 'id = ?', whereArgs: [request.id]);
  }
}
