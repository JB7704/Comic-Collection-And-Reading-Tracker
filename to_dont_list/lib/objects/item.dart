// Data class to keep the string and have an abbreviation function

class ComicBook {
  const ComicBook({required this.name, required this.hero, required this.issueNumber, this.publisher = 'Marvel',});

  final String name;
  final String hero;
  final int issueNumber;
  final String publisher;



  String abbrev() {
    return name.substring(0, 1);
  }
}
