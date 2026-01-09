// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AchievementHiveModelAdapter extends TypeAdapter<AchievementHiveModel> {
  @override
  final int typeId = 4;

  @override
  AchievementHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AchievementHiveModel(
      id: fields[0] as String,
      code: fields[1] as String,
      title: fields[2] as String,
      unlockedAt: fields[3] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, AchievementHiveModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.unlockedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AchievementHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
