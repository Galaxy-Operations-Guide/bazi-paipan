import 'package:hive/hive.dart';

part 'bazi_record.g.dart';

@HiveType(typeId: 0)
class BaziRecord extends HiveObject {
  @HiveField(0)
  late String id;
  
  @HiveField(1)
  String? name;
  
  @HiveField(2)
  late String birthDate;
  
  @HiveField(3)
  late String birthTime;
  
  @HiveField(4)
  late String gender;
  
  @HiveField(5)
  late bool isSolarTerm;
  
  @HiveField(6)
  late Map<String, dynamic> result;
  
  @HiveField(7)
  late int createdAt;

  BaziRecord({
    required this.id,
    this.name,
    required this.birthDate,
    required this.birthTime,
    required this.gender,
    required this.isSolarTerm,
    required this.result,
    required this.createdAt,
  });
  
  // 便捷访问
  String get bazi => result['bazi']?['year'] ?? '' + ' ' + 
                              result['bazi']?['month'] ?? '' + ' ' + 
                              result['bazi']?['day'] ?? '' + ' ' + 
                              result['bazi']?['hour'] ?? '';
}
