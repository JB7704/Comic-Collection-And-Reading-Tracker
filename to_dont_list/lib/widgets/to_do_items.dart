import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/item.dart';

typedef ToDoListChangedCallback = Function(ComicBook item, bool completed);
typedef ToDoListRemovedCallback = Function(ComicBook item);

class ComicItem extends StatelessWidget {
  ComicItem(
      {required this.item,
      required this.completed,
      required this.onListChanged,
      required this.onDeleteItem})
      : super(key: ObjectKey(item));

  final ComicBook item;
  final bool completed;

  final ToDoListChangedCallback onListChanged;
  final ToDoListRemovedCallback onDeleteItem;

  Color _getColor(BuildContext context) {
    // The theme depends on the BuildContext because different
    // parts of the tree can have different themes.
    // The BuildContext indicates where the build is
    // taking place and therefore which theme to use.

    return item.publisher == 'Marvel'
      ? Colors.red
      : Colors.blue;
  }

  TextStyle? _getTextStyle(BuildContext context) {
    if (!completed) return null;

    return const TextStyle(
      color: Colors.black54,
      decoration: TextDecoration.lineThrough,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        onListChanged(item, completed);
      },
      onLongPress: completed
          ? () {
              onDeleteItem(item);
            }
          : null,
      leading: CircleAvatar(
        backgroundColor: _getColor(context),
        child: Text(item.hero.substring(0,1)),
      ),
      title: Text(
        item.name,
        style: Theme.of(context).textTheme.headlineSmall , 
      ),
      subtitle: Text(
        '${item.hero} - Issue #${item.issueNumber}',
      //add to check box using trailing checkbox
      ),
      trailing: Checkbox(
      value: completed,
      onChanged: (value) {
        onListChanged(item, completed);
       },
    ),
  );
}}