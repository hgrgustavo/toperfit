import 'package:flutter/material.dart';
import 'package:cashier/ui/content_layout.dart';
import 'package:cashier/ui/sidebar/sidebar.dart';
import 'package:cashier/ui/sidebar/sidebar_title.dart';
import 'package:cashier/ui/headers.dart';
import 'package:cashier/ui/state/members/table_query.dart';
import 'package:cashier/http/controller/gym_member_controller.dart';

class Members extends State<ContentLayout> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Sidebar(
          title: SidebarTitle(
            imagePath:
                '/home/hgrgustavo/gym/cashier/lib/ui/sidebar/toperfit.jpg',
          ),
          selectedIndex: _selectedIndex,
          callbackWithIndex: (newIndex) {
            setState(() {
              _selectedIndex = newIndex;
            });
          },
        ),
        Expanded(
          child: Container(
            margin: EdgeInsetsGeometry.all(10),
            padding: EdgeInsetsGeometry.all(0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Headers(mainHeaderContent: "Members", subHeaderContent: "A view of all members, ready for management."),
                TableQuery(membersController: GymMemberController(),),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
