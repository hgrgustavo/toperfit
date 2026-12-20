import "package:flutter/material.dart";

class AddMemberButton extends StatelessWidget {
  static const double _BUTTON_SIZED_BOX_HEIGHT =
      48; // _INPUT_SIZED_BOX_HEIGHT - 12;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // query: insert a new memeber
      width: 130,
      height: _BUTTON_SIZED_BOX_HEIGHT,
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(Icons.add),
        label: Text('Add member'),
        style: ButtonStyle(
          fixedSize: WidgetStateProperty.resolveWith((states) => Size(200, 60)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => Colors.black,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => Colors.white,
          ),
          shape: WidgetStateProperty.resolveWith(
            (states) => ContinuousRectangleBorder(),
          ),
          padding: WidgetStateProperty.resolveWith((states) => EdgeInsets.zero),
          minimumSize: WidgetStateProperty.resolveWith((states) => Size.zero),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }
}
