import "package:json_annotation/json_annotation.dart";

part "gym_member.g.dart";

@JsonSerializable()
class GymMember {
  final String id;
  final String name;
  final String gender;
  final String birthdate;
  final String created_at;
  final String updated_at;

  const GymMember({
    required this.id,
    required this.name,
    required this.gender,
    required this.birthdate,
    required this.created_at,
    required this.updated_at,
  });

	factory GymMember.fromJson(Map<String, dynamic> json) => _$GymMemberFromJson(json);
	
	Map<String, dynamic> toJson() => _$GymMemberToJson(this);
}
