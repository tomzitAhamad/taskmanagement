import 'dart:ffi';

class Taskmodelitem {
  final String id;
  final int sum;

  Taskmodelitem({required this.id, required this.sum});
  factory Taskmodelitem.fromJson(Map<String, dynamic> jsonBody) {
    return Taskmodelitem(id: jsonBody['_id'], sum: jsonBody['sum']);
  }
}
