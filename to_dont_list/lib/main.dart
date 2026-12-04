// Started with https://docs.flutter.dev/development/ui/widgets-intro
import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/item.dart';
import 'package:to_dont_list/widgets/to_do_items.dart';
import 'package:to_dont_list/widgets/to_do_dialog.dart';
import 'package:google_fonts/google_fonts.dart';

class ToDoList extends StatefulWidget {
  const ToDoList({super.key});

  @override
  State createState() => _ToDoListState();
}

class _ToDoListState extends State<ToDoList> {
  final List<ComicBook> items = [];
  final _itemSet = <ComicBook>{};
  int comicsForHero(String hero) {
    return items.where((item) => item.hero == hero).length;
  }

  void _handleListChanged(ComicBook item, bool completed) {
    setState(() {
      // When a user changes what's in the list, you need
      // to change _itemSet inside a setState call to
      // trigger a rebuild.
      // The framework then calls build, below,
      // which updates the visual appearance of the app.

      items.remove(item);
      if (!completed) {
        _itemSet.add(item);
        items.add(item);
      } else {
        _itemSet.remove(item);
        items.insert(0, item);
      }
    });
  }

  void _handleDeleteItem(ComicBook item) {
    setState(() {

      items.remove(item);
    });
  }

  void _handleNewItem(String itemText, String hero, int issueNumber, String publisher, TextEditingController textController) {
    setState(() {
      ComicBook item = ComicBook(name: itemText, hero: hero, issueNumber: issueNumber, publisher: publisher,);
      items.insert(0, item);
      textController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Comic Collection',
            style: GoogleFonts.bangers(
              fontSize: 28,
              color: Colors.white,
            ),
          ),
        ),
        body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              'Total Comics: ${items.length}',    
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
           // add comics read item set. unread: items.length - _itemset.length
           Text(
            'Comics Read: ${_itemSet.length}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text(
            'Comics Unread: ${items.length - _itemSet.length}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: items.map((item) {
                return ComicItem(
                  item: item,
                  completed: _itemSet.contains(item),
                  onListChanged: _handleListChanged,
                  onDeleteItem: _handleDeleteItem,
                );
              }).toList(),
            ),
          ),
        ],
      ),
        floatingActionButton: FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (_) {
                    return ComicDialog(onListAdded: _handleNewItem);
                  });
            }));
  }
}

void main() {
  runApp(MaterialApp(
    title: 'Comic Collection',
    theme: ThemeData(
      brightness: Brightness.dark,

      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.red,
        brightness: Brightness.dark,
      ),

      scaffoldBackgroundColor: const Color(0xFF202124),

      fontFamily: GoogleFonts.roboto().fontFamily,

      textTheme: TextTheme(
        headlineSmall: GoogleFonts.roboto(
          fontSize: 20,
        ),
        titleLarge: GoogleFonts.bangers(
          fontSize: 28,
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: GoogleFonts.bangers(
          fontSize: 28,
          color: Colors.white,
        ),
      ),

      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

    
    ),

    home: const ToDoList(),
  ));
}