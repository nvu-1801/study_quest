// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingHiveModelAdapter extends TypeAdapter<SettingHiveModel> {
  @override
  final int typeId = 1;

  @override
  SettingHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingHiveModel(
      themeMode: fields[0] as ThemeMode,
      defaultFocusMinutes: fields[1] as int,
      defaultBreakMinutes: fields[2] as int,
      dailyGoalMinutes: fields[3] as int,
      lastDailyRefreshDate: fields[4] as DateTime?,
      soundEnabled: fields[5] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SettingHiveModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.themeMode)
      ..writeByte(1)
      ..write(obj.defaultFocusMinutes)
      ..writeByte(2)
      ..write(obj.defaultBreakMinutes)
      ..writeByte(3)
      ..write(obj.dailyGoalMinutes)
      ..writeByte(4)
      ..write(obj.lastDailyRefreshDate)
      ..writeByte(5)
      ..write(obj.soundEnabled);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
