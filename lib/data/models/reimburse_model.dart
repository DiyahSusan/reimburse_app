class ReimburseModel {
  final String date;
  final String place;
  final int totalCost;
  final bool isSynced;

  ReimburseModel({
    required this.date,
    required this.place,
    required this.totalCost,
    this.isSynced = false,
  });

  Map<String, dynamic> toMap(){
    return {
      'date': date,
      'place': place,
      'totalCost': totalCost,
      'isSynced': isSynced,
    };
  }

  factory ReimburseModel.fromMap(Map<String, dynamic> map){
    return ReimburseModel(
      date: map['date'],
      place: map['place'],
      totalCost: map['totalCost'],
      isSynced: map['isSynced'] ?? false,
    );
  }
}