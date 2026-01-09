// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'study_session_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StudySessionHiveModelAdapter extends TypeAdapter<StudySessionHiveModel> {
  @override
  final int typeId = 3;

  @override
  StudySessionHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StudySessionHiveModel(
      id: fields[0] as String,
      mode: fields[1] as SessionMode,
      durationMinutes: fields[2] as int,
      startedAt: fields[3] as DateTime,
      endedAt: fields[4] as DateTime?,
      completed: fields[5] as bool,
      expEarned: fields[6] as int,
      coinEarned: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, StudySessionHiveModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.mode)
      ..writeByte(2)
      ..write(obj.durationMinutes)
      ..writeByte(3)
      ..write(obj.startedAt)
      ..writeByte(4)
      ..write(obj.endedAt)
      ..writeByte(5)
      ..write(obj.completed)
      ..writeByte(6)
      ..write(obj.expEarned)
      ..writeByte(7)
      ..write(obj.coinEarned);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StudySessionHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
