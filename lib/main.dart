import 'package:flutter/material.dart';

void main() {
  runApp(const BookLibraryApp());
}

class BookLibraryApp extends StatelessWidget {
  const BookLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Library',
      // Menggunakan tema warna yang lebih modern
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const BookListScreen(),
    );
  }
}

class BookListScreen extends StatelessWidget {
  const BookListScreen({super.key});

  // Data buku (10 buku, tetap sama seperti sebelumnya)
  static final List<Map<String, String>> books = [
    {'title': 'Algorithms to Live By', 'author': 'Brian Christian', 'description': 'How computer algorithms solve human problems.', 'pdfUrl': '...'},
    {'title': 'Beginning Programming', 'author': 'Wallace Wang', 'description': 'The absolute basics for new programmers.', 'pdfUrl': '...'},
    {'title': 'Streamlit for Data Science', 'author': 'Tyler Richards', 'description': 'Build interactive data apps in Python.', 'pdfUrl': '...'},
    {'title': 'Clean Code', 'author': 'Robert C. Martin', 'description': 'A handbook of software craftsmanship.', 'pdfUrl': '...'},
    {'title': 'The Pragmatic Programmer', 'author': 'Andrew Hunt', 'description': 'Mastering software development.', 'pdfUrl': '...'},
    {'title': 'Flutter in Action', 'author': 'Eric Windmill', 'description': 'Building professional-quality mobile apps.', 'pdfUrl': '...'},
    {'title': 'Deep Learning with Python', 'author': 'Francois Chollet', 'description': 'Introduction to deep learning.', 'pdfUrl': '...'},
    {'title': 'Design Patterns', 'author': 'Gamma, et al.', 'description': 'Reusable object-oriented software patterns.', 'pdfUrl': '...'},
    {'title': 'The Lean Startup', 'author': 'Eric Ries', 'description': 'How constant innovation creates success.', 'pdfUrl': '...'},
    {'title': 'Refactoring', 'author': 'Martin Fowler', 'description': 'Improving existing code design.', 'pdfUrl': '...'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Desain AppBar yang lebih bersih
      appBar: AppBar(
        title: const Text('Digital Library', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 4,
        centerTitle: true,
      ),
      // Menggunakan padding di body agar tidak terlalu padat
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.separated(
          itemCount: books.length,
          // Garis pemisah antar item
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              // Menambahkan sedikit animasi saat ListTile ditekan
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(Icons.book, color: Theme.of(context).colorScheme.onPrimaryContainer),
                ),
                title: Text(books[index]['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(books[index]['author']!),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {
                  // Navigasi standar untuk ke halaman detail
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookDetailScreen(
                        book: books[index],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final Map<String, String> book;

  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: SingleChildScrollView( // Agar halaman bisa di-scroll jika deskripsi panjang
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area visual untuk sampul buku (simulasi)
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.menu_book, size: 80, color: Theme.of(context).colorScheme.onSecondaryContainer),
            ),
            const SizedBox(height: 24),
            Text(book['title']!, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('by ${book['author']}', style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.teal)),
            const Divider(height: 40),
            const Text('Description:', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(
              book['description']!,
              style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              // GANTI: Implementasi Animasi Transisi Kustom
              child: ElevatedButton.icon(
                onPressed: () {
                  // MENGGUNAKAN ANIMASI KUSTOM (Slide up + Fade)
                  Navigator.of(context).push(_createPdfRoute(book['title']!));
                },
                icon: const Icon(Icons.remove_red_eye),
                label: const Text('Read the book', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String title;

  const ReadingBookFile({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Membuat latar belakang gelap untuk fokus membaca
      appBar: AppBar(
        title: Text('Reading: $title', style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent, // AppBar transparan
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.picture_as_pdf, size: 120, color: Colors.red),
            SizedBox(height: 30),
            Text(
              'MEMBUKA FILE PDF...',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
            ),
            SizedBox(height: 10),
            CircularProgressIndicator(color: Colors.red), // Animasi loading
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// FUNGSI UNTUK MEMBUAT ROUTE DENGAN ANIMASI KUSTOM (Slide Up + Fade In)
// ---------------------------------------------------------
Route _createPdfRoute(String bookTitle) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => ReadingBookFile(title: bookTitle),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Menentukan koordinat animasi slide up
      const begin = Offset(0.0, 1.0); // Mulai dari bawah layar
      const end = Offset.zero;         // Selesai di posisi normal
      const curve = Curves.easeOutCirc;  // Jenis kurva animasi agar terasa halus

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      var offsetAnimation = animation.drive(tween);

      // Menggabungkan animasi slide up dan fade in (opacity)
      return SlideTransition(
        position: offsetAnimation,
        child: FadeTransition(
          opacity: animation,
          child: child,
        ),
      );
    },
    transitionDuration: const Duration(milliseconds: 600), // Durasi animasi
  );
}