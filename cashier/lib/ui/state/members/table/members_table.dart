import 'package:flutter/material.dart';
import 'package:cashier/http/dto/gym_member.dart';

class MembersTable extends StatelessWidget {
  const MembersTable({super.key, required this.members});

  final List<GymMember> members;

  static const _headerStyle = TextStyle(
    fontWeight: FontWeight.bold,
    color: Color(0xFF363636),
  );

  Widget _cell(String text, [TextStyle? style]) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    child: Text(text, style: style),
  );

  @override
  Widget build(BuildContext context) {
    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          decoration: const BoxDecoration(color: Color(0xFFD3D3D3)),
          children: [
            for (final title in ['Name', 'Gender', 'Birthdate', 'Date added'])
              _cell(title, _headerStyle),
          ],
        ),
        for (final m in members)
          TableRow(
            children: [
              _cell(m.name),
              _cell(m.gender),
              _cell(m.birthdate),
              _cell(m.created_at),
            ],
          ),
      ],
    );
  }
}
