import 'package:flutter/material.dart';
import 'package:cashier/http/dto/gym_member.dart';
import 'package:cashier/http/async/async_state.dart';
import 'package:cashier/http/request_observable.dart';
import 'package:cashier/http/controller/gym_member_controller.dart';

class TableQuery extends StatelessWidget {
  static const double _TEXT_FONT_SIZE = 20;
  static const double _INPUT_SIZED_BOX_HEIGHT = 60;
  static const double _BUTTON_SIZED_BOX_HEIGHT = _INPUT_SIZED_BOX_HEIGHT - 12;

  final GymMemberController membersController;

  const TableQuery({super.key, required this.membersController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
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
                  // query: members amount
                  "_placeholder_",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.normal,
                    fontSize: _TEXT_FONT_SIZE,
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 10,
              children: [
                SizedBox(
                  // query: search by input string
                  width: 350,
                  height: _INPUT_SIZED_BOX_HEIGHT,
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search',
                      border: ShapedInputBorder(
                        shape: ContinuousRectangleBorder(),
                      ),
                    ),
                  ),
                ),
                // feat: add a filter widget
                SizedBox(
                  // query: insert a new memeber
                  width: 130,
                  height: _BUTTON_SIZED_BOX_HEIGHT,
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add),
                    label: Text('Add member'),
                    style: ButtonStyle(
                      fixedSize: WidgetStateProperty.resolveWith(
                        (states) => Size(200, 60),
                      ),
                      backgroundColor: WidgetStateProperty.resolveWith(
                        (states) => Colors.black,
                      ),
                      foregroundColor: WidgetStateProperty.resolveWith(
                        (states) => Colors.white,
                      ),
                      shape: WidgetStateProperty.resolveWith(
                        (states) => ContinuousRectangleBorder(),
                      ),
                      padding: WidgetStateProperty.resolveWith(
                        (states) => EdgeInsets.zero,
                      ),
                      minimumSize: WidgetStateProperty.resolveWith(
                        (states) => Size.zero,
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        Divider(height: 1, color: Colors.grey),
        ValueListenableBuilder<AsyncState<List<GymMember>>>(
          valueListenable: membersController.observer,
          builder: (context, state, _) {
            return switch (state) {
              AsyncIdle() => const Text("Table in idle state"),
              AsyncLoading() => const CircularProgressIndicator(),
              AsyncSuccess(data: final users) => Table(
                children: <TableRow>[
                  const TableRow(
                    decoration: BoxDecoration(color: Color(0xFFD3D3D3)),
                    children: <Widget>[
                      Text(
                        "Name",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF363636),
                        ),
                      ),
                      Text(
                        "Gender",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF363636),
                        ),
                      ),
                      Text(
                        "Birthdate",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF363636),
                        ),
                      ),
                      Text(
                        "Date added",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF363636),
                        ),
                      ),
                    ],
                  ),
                  ...users.map(
                    (e) => TableRow(
                      children: <Widget>[
                        Text(e.name),
                        Text(e.gender),
                        Text(e.birthdate),
                        Text(e.created_at),
                      ],
                    ),
                  ),
                ],
              ),
              AsyncError(error: final err) => Text(
                'Table failed to load: $err',
              ),
            };
          },
        ),
      ],
    );
  }
}
