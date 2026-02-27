// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bazi_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BaziRecordAdapter extends TypeAdapter<BaziRecord> {
  @override
  final int typeId = 0;

  @override
  BaziRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BaziRecord(
      id: fields[0] as String,
      name: fields[1] as String?,
      birthDate: fields[2] as String,
      birthTime: fields[3] as String,
      gender: fields[4] as String,
      isSolarTerm: fields[5] as bool,
      result: (fields[6] as Map).cast<String, dynamic>(),
      createdAt: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, BaziRecord obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.birthDate)
      ..writeByte(3)
      ..write(obj.birthTime)
      ..writeByte(4)
      ..write(obj.gender)
      ..writeByte(5)
      ..write(obj.isSolarTerm)
      ..writeByte(6)
      ..write(obj.result)
      ..writeByte(7)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BaziRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
