import 'package:flutter/material.dart';

typedef ToDoListAddedCallback = Function(
  String name,
  String hero,
  int issueNumber,
  Color color,
  TextEditingController textController,
);

class ToDoDialog extends StatefulWidget {
  const ToDoDialog({
    super.key,
    required this.onListAdded,
  });

  final ToDoListAddedCallback onListAdded;

  @override
  State<ToDoDialog> createState() => _ToDoDialogState();
}

class _ToDoDialogState extends State<ToDoDialog> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _heroController = TextEditingController();
  final TextEditingController _issueNumber = TextEditingController();

  Color _selectedColor = Colors.blue;

  final ButtonStyle yesStyle = ElevatedButton.styleFrom(
    textStyle: const TextStyle(fontSize: 20),
    backgroundColor: Colors.green,
  );

  final ButtonStyle noStyle = ElevatedButton.styleFrom(
    textStyle: const TextStyle(fontSize: 20),
    backgroundColor: Colors.red,
  );

  final List<Color> _colors = [
    Colors.red,
    Colors.orange,
    Colors.amber,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.brown,
    Colors.grey,
  ];

  @override
  void dispose() {
    _inputController.dispose();
    _heroController.dispose();
    _issueNumber.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    widget.onListAdded(
      _inputController.text.trim(),
      _heroController.text.trim(),
      int.parse(_issueNumber.text.trim()),
      _selectedColor,
      _inputController,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Item To Add'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _inputController,
              decoration: const InputDecoration(
                hintText: "Comic Title",
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a comic title';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _heroController,
              decoration: const InputDecoration(
                hintText: "Hero Name",
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a hero name';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _issueNumber,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Issue Number",
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter an issue number';
                }

                final issue = int.tryParse(value.trim());

                if (issue == null || issue <= 0) {
                  return 'Enter a valid positive issue number';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Choose Color",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _colors.map((color) {
                final selected = _selectedColor == color;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedColor = color;
                    });
                  },
                  child: CircleAvatar(
                    backgroundColor: color,
                    radius: 20,
                    child: selected
                        ? const Icon(
                            Icons.check,
                            color: Colors.white,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          key: const Key("OKButton"),
          style: yesStyle,
          onPressed: _submit,
          child: const Text('OK'),
        ),
        ElevatedButton(
          key: const Key("CancelButton"),
          style: noStyle,
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
