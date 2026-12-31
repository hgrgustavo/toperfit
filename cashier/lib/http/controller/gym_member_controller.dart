import "package:http/http.dart";
import "package:cashier/http/dto/paginated_members.dart";
import 'package:flutter/material.dart';

import "dart:convert";

class GymMemberController {
  Future<PaginatedMembers> fetchMembers() async {
    final response = await get(
      Uri(scheme: "http", host: "0.0.0.0", port: 3000, path: "/members"),
    );

    final Map<String, dynamic> body = json.decode(response.body);
    return PaginatedMembers.fromJson(body);
  }

  Future<PaginatedMembers> fetchMembersByQuery({required dynamic query}) async {
    final response = await get(
      Uri(
        scheme: "http",
        host: "0.0.0.0",
        port: 3000,
        path: "/members",
        queryParameters: {"q": query},
      ),
    );
    final Map<String, dynamic> body = json.decode(response.body);
    return PaginatedMembers.fromJson(body);
  }
}
