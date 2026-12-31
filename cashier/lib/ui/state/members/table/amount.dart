import "package:flutter/material.dart";
import 'package:cashier/http/async/async_state.dart';
import 'package:cashier/http/controller/gym_member_controller.dart';
import 'package:cashier/http/dto/paginated_members.dart';

class Amount extends StatelessWidget {
  static const double _TEXT_FONT_SIZE = 20;
  final int amount;
  const Amount({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Text(
          "Members amount",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: _TEXT_FONT_SIZE,
          ),
        ),
        Text(
          "$amount",
          style: TextStyle(color: Colors.grey, fontSize: _TEXT_FONT_SIZE),
        ),
      ],
    );
  }
}
