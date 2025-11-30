// "_id": "69219792880cc5d30a30013c",
// "title": "A",
// "description": "v",
// "status": "New",
// "email": "dipto@gmail.com",
// "createdDate": "2025-10-02T06:21:45.327Z"
import 'package:intl/intl.dart';

class Taskmodel {
  final String id;
  final String title;
  final String description;
  final String status;
  final String createDate;

  Taskmodel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createDate,
  });
  factory Taskmodel.fromJson(Map<String, dynamic> jsonBody) {
    return Taskmodel(
      id: jsonBody['_id'],
      title: jsonBody['title'],
      description: jsonBody['description'],
      status: jsonBody['status'],
      createDate: DateFormat().format(DateTime.parse(jsonBody['createdDate'])),
    );
  }
}
