// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_members.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedMembers _$PaginatedMembersFromJson(Map<String, dynamic> json) =>
    PaginatedMembers(
      members: (json['members'] as List<dynamic>)
          .map((e) => GymMember.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PaginatedMembersToJson(PaginatedMembers instance) =>
    <String, dynamic>{'members': instance.members, 'count': instance.count};
