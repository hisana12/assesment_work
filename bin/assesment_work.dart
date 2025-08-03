
import 'dart:async'; //for using async and future


//===== Person Base Class =====
abstract class person{
  String name;
  int id;

  Person(this.name, this.id);

}


//===== Borrowable interface =====
abstract class Borrowable{
  Future<void>borrowBook(Book Book);
  Future<void>returnBook(Book Book);
}

//===== Book Class =====
class Book {
  static int totalIssued = 0; //Total books borrowed

  String title;
  String author;
  String genre;
  bool isAvailable;

  // Simple Constructor
  Book(this. title,this.author,this.genre, {this.isAvailable});

  //Named constructor (only title)
  Book.onlyTitle(this.title)
      :author = 'Unknown',
      :genre =  'Unknown',
      isAvailable = 'True',


      //Factory constructor
      factory Book.factory(String t, String a,String g){
        return Book(t, a, g);
      }
}

//===== Member Class =====
Class member extends person implements Borrowable {
  List<Book> myBooks = [];

  Member(String name, int id): super(name,id);

  @ovveride
  Future<void> borrowBook(Book Book) async {
    if (book.isAvailable) {
      print('$name is borrowing${book.title}...');
      await Future.delayed(Duration(seconds: 1));
      book.isAvailable = true;
      myBooks.remove(book);
      print('$name returned ${book.title}');
    }else{
      print($'name does not have ${book.title}');
    }
  }
}

//===== Library Class =====
class Library{
  List<Book> books =[];
  List<Member> members = [];
  Map<int, List<Book>>history = {}; //Member ID=>list of books

  void addBook(Book book) {
    books.add(book);
  }

  void addMember(Member member) {
    members.add(member);
    history[member.id] = [];
  }

  void showBooks({String? author, String? genre})  {
    print('/n Available Books:');
   for(var book in books)  {
    if((author == null || book.author == author)&&
    (genre == null || book.genre ==genre)) {
      print (
        'Title: ${book.title},Author: ${book.author},Genre: ${book.genre},' )
    }
   }
  }

   import 'dart:async'; // For using async and Future

// ===== Person Base Class =====
abstract class Person {
  String name;
  int id;

  Person(this.name, this.id);
}

// ===== Borrowable Interface =====
abstract class Borrowable {
  Future<void> borrowBook(Book book);
  Future<void> returnBook(Book book);
}

// ===== Book Class =====
class Book {
  static int totalIssued = 0; // Total books borrowed

  String title;
  String author;
  String genre;
  bool isAvailable;

  // Simple Constructor
  Book(this.title, this.author, this.genre, {this.isAvailable = true});

  // Named Constructor (only title)
  Book.onlyTitle(this.title)
      : author = 'Unknown',
        genre = 'Unknown',
        isAvailable = true;

  // Factory Constructor
  factory Book.factory(String t, String a, String g) {
    return Book(t, a, g);
  }
}

// ===== Member Class =====
class Member extends Person implements Borrowable {
  List<Book> myBooks = [];

  Member(String name, int id) : super(name, id);

  @override
  Future<void> borrowBook(Book book) async {
    if (book.isAvailable) {
      print('$name is borrowing ${book.title}...');
      await Future.delayed(Duration(seconds: 1));
      book.isAvailable = false;
      myBooks.add(book);
      Book.totalIssued++;
      print('$name borrowed ${book.title}');
    } else {
      print('${book.title} is already borrowed by someone.');
    }
  }

  @override
  Future<void> returnBook(Book book) async {
    if (myBooks.contains(book)) {
      print('$name is returning ${book.title}...');
      await Future.delayed(Duration(seconds: 1));
      book.isAvailable = true;
      myBooks.remove(book);
      print('$name returned ${book.title}');
    } else {
      print('$name does not have ${book.title}');
    }
  }
}

// ===== Library Class =====
class Library {
  List<Book> books = [];
  List<Member> members = [];
  Map<int, List<Book>> history = {}; // Member ID => list of books

  void addBook(Book book) {
    books.add(book);
  }

  void addMember(Member member) {
    members.add(member);
    history[member.id] = [];
  }

  void showBooks({String? author, String? genre}) {
    print('\n📚 Available Books:');
    for (var book in books) {
      if ((author == null || book.author == author) &&
          (genre == null || book.genre == genre)) {
        print(
            'Title: ${book.title}, Author: ${book.author}, Genre: ${book.genre}, Available: ${book.isAvailable}');
      }
    }
  }
void ShowHistory(){
  Print('/n Borrowing History:');
  for(var entry in history.entries){
    var member = members. firstWhere((m)=>m.id == entry.key);
    print('${member.name}borrowed:');
    for(var book in entry .value){
      print(' - $(Book.title)');
    }
  }
}

}
// =====Main Function====
Future<void> main() async {
  // Create Library
  Library lib = lib();


  //Add Books
  lib. addBook(Book('1984' ,'George Orwell','dystopia'));
  lib.addBook(Book.factory('The Hobbit','Tolkien',,'Fantasy'));
  lib.addBook(book. onlyTitle('mysteryBook'));

  //Add members
  Member a =Member('Alice',1);
  Member b =Member('Bob'2);
  lib.addMember(a);
  lib.addMember(b);

  //show all books
  lib.showBooks();

  //Alice borrows a book
  await a.borrowBook(lib.books[0]);
  lib.history[a.id]?.add(lib.books[0]);

  //Bob tries same book
  await b.borrowBook(lib.books[0]);
  

  //Alice return it
  await.returnBooks(lib.books[0]);


  //Bob borrows now
  await b.borrowBook(lib.books[0]);
  lib.history[b.id]?add.(lib.books[0]);


  //Show update books
  lib.showBooks();

  //Show borrow history
  lib.showHistory();

  //Show total issued
  print('/n Total Books Borrowed: ${book.totalIssued}');
}
  }
