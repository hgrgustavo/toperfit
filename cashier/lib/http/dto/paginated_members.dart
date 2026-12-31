import "package:json_annotation/json_annotation.dart";
import "package:cashier/http/dto/gym_member.dart";

part "paginated_members.g.dart";

@JsonSerializable()
class PaginatedMembers {
  final List<GymMember> members;
  final int count;

  const PaginatedMembers({required this.members, required this.count});

  factory PaginatedMembers.fromJson(Map<String, dynamic> json) {
    final List<dynamic> members = json['members'];
    final Map<String, dynamic> meta = json['meta'];
    return PaginatedMembers(
      members: List.unmodifiable(
        members.map(
          (member) => GymMember.fromJson(member as Map<String, dynamic>),
        ),
      ),
      count: meta['count'] as int,
    );
  }
}
