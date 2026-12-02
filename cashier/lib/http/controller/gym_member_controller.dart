import "package:cashier/http/request_observable.dart";
import "package:cashier/http/dto/gym_member.dart";
import "package:http/http.dart";

import "dart:convert";

class GymMemberController {
  late final RequestObservable<List<GymMember>> observer;

  GymMemberController() {
    observer = RequestObservable<List<GymMember>>(() => fetchMembers());
    observer.execute();
  }

  Future<List<GymMember>> fetchMembers() async {
    final response = await get(
      Uri(scheme: "http", host: "0.0.0.0", port: 3000, path: "/members"),
    );
    final Map<String, dynamic> body = json.decode(response.body);
		final List<dynamic> list = body['members'];
    return list
        .map((j) => GymMember.fromJson(j as Map<String, dynamic>))
        .toList();
  }
}
