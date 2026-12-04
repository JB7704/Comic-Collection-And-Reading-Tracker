import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef ToDoListAddedCallback = Function(
    String name, String hero, int issueNumber,  String publisher, TextEditingController textController);
  

class ComicDialog extends StatefulWidget {
  const ComicDialog({
    super.key,
    required this.onListAdded,
  });

  final ToDoListAddedCallback onListAdded;

  @override
  State<ComicDialog> createState() => _ComicDialogState();
}

class _ComicDialogState extends State<ComicDialog> {
  // Dialog with text from https://www.appsdeveloperblog.com/alert-dialog-with-a-text-field-in-flutter/
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _heroController = TextEditingController();
  final TextEditingController _issueNumber = TextEditingController();
  //final TextEditingController _publisher = TextEditingController();
  String _publisher = 'Marvel';

  final ButtonStyle yesStyle = ElevatedButton.styleFrom(
      textStyle: const TextStyle(fontSize: 20), backgroundColor: Colors.green);
  final ButtonStyle noStyle = ElevatedButton.styleFrom(
      textStyle: const TextStyle(fontSize: 20), backgroundColor: Colors.red);

  String valueText = "";

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Item To Add'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [ 
          
          TextField(
            controller: _inputController,
            decoration: const InputDecoration(
              hintText: "Comic Title"

            ),
          ),
          // make sure this is a string
          TextField(
            controller: _heroController,
            decoration: const InputDecoration(
              hintText: "Hero Name"
            ),
          ),
          // make sure this is an int - No reason to because some comics may be one-shots and not have an issue #
          TextField(
            controller: _issueNumber,
            decoration: const InputDecoration(
              hintText: "Issue Number"          
            ),
          ),
          const SizedBox(height: 10),

          DropdownButton<String>(
            value: _publisher,
            isExpanded: true,
            items: const [
              DropdownMenuItem(
                value: 'Marvel',
                child: Text('Marvel'),
              ),
              DropdownMenuItem(
                value: 'DC',
                child: Text('DC'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _publisher = value!;
              });
            },
          ),
        ],
      ),
      actions: <Widget>[
        ElevatedButton(
          key: const Key("OKButton"),
          style: yesStyle,
          child: const Text('OK'),
          onPressed: () {
            widget.onListAdded(
            _inputController.text,
            _heroController.text,
            int.parse(_issueNumber.text),
            _publisher,
            _inputController,
          );

            Navigator.pop(context);
          },
        ),

        // https://stackoverflow.com/questions/52468987/how-to-turn-disabled-button-into-enabled-button-depending-on-conditions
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
