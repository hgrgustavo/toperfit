// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gym_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GymMember _$GymMemberFromJson(Map<String, dynamic> json) => GymMember(
  id: json['id'] as String,
  name: json['name'] as String,
  gender: json['gender'] as String,
  birthdate: json['birthdate'] as String,
  created_at: json['created_at'] as String,
  updated_at: json['updated_at'] as String,
);

Map<String, dynamic> _$GymMemberToJson(GymMember instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'gender': instance.gender,
  'birthdate': instance.birthdate,
  'created_at': instance.created_at,
  'updated_at': instance.updated_at,
};
