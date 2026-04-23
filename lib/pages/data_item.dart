
// File: lib/pages/data_item.dart

/*
/// DataItem model for storing a data record in the local database.
/// Contains an optional id (auto-incremented), a title, and a description.
class DataItem {
  final int? id; // Auto-generated ID (nullable when inserting new records)
  final String title;
  final String desc;

  DataItem({this.id, required this.title, required this.desc});

  /// Converts a DataItem into a Map to store in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'desc': desc,
    };
  }

  /// Creates a DataItem from a Map (when reading from the database).
  factory DataItem.fromMap(Map<String, dynamic> map) {
    return DataItem(
      id: map['id'],
      title: map['title'],
      desc: map['desc'],
    );
  }
}
*/


/// Model class for storing a sugar record data item.
class DataItem {
  final int? id; // Auto-incremented ID (nullable when inserting new item)
  final String title;
  final String desc;

  DataItem({this.id, required this.title, required this.desc});

  /// Converts a DataItem into a Map for database storage.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'desc': desc,
    };
  }

  /// Creates a DataItem from a Map retrieved from the database.
  factory DataItem.fromMap(Map<String, dynamic> map) {
    return DataItem(
      id: map['id'],
      title: map['title'],
      desc: map['desc'],
    );
  }
}


