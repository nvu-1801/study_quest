// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestHiveModelAdapter extends TypeAdapter<QuestHiveModel> {
  @override
  final int typeId = 2;

  @override
  QuestHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestHiveModel(
      id: fields[0] as String,
      type: fields[1] as QuestType,
      title: fields[2] as String,
      description: fields[3] as String,
      targetValue: fields[4] as int,
      currentValue: fields[5] as int,
      rewardExp: fields[6] as int,
      rewardCoin: fields[7] as int,
      status: fields[8] as QuestStatus,
      date: fields[9] as DateTime,
      createdAt: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, QuestHiveModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.type)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.targetValue)
      ..writeByte(5)
      ..write(obj.currentValue)
      ..writeByte(6)
      ..write(obj.rewardExp)
      ..writeByte(7)
      ..write(obj.rewardCoin)
      ..writeByte(8)
      ..write(obj.status)
      ..writeByte(9)
      ..write(obj.date)
      ..writeByte(10)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
