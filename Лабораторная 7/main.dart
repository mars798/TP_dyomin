import 'package:flutter/material.dart';

void main() {
  runApp(const BookShelfApp());
}

class BookShelfApp extends StatelessWidget {
  const BookShelfApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookShelf',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ==============================
// МОДЕЛЬ ДАННЫХ
// ==============================

class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final String coverEmoji;
  final Color coverColor;
  final String genre;
  final int pages;
  final int year;
  double rating;
  int myRating; // 0 = не оценена

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.coverEmoji,
    required this.coverColor,
    required this.genre,
    required this.pages,
    required this.year,
    required this.rating,
    this.myRating = 0,
  });
}

// ==============================
// «СЕРВЕРНЫЕ» ДАННЫЕ
// ==============================

final List<Book> _serverBooks = [
  Book(
    id: '1',
    title: 'Мастер и Маргарита',
    author: 'Михаил Булгаков',
    description: 'Философский роман о дьяволе, '
        'посетившем Москву. Переплетение '
        'сатиры, мистики и истории о любви. '
        'Один из главных романов XX века.',
    coverEmoji: '🐈‍⬛',
    coverColor: Colors.deepPurple,
    genre: 'Классика',
    pages: 480,
    year: 1967,
    rating: 4.8,
  ),
  Book(
    id: '2',
    title: 'Flutter в действии',
    author: 'Эрик Виндмилл',
    description: 'Практическое руководство по '
        'разработке мобильных приложений '
        'на Flutter. От основ виджетов '
        'до публикации в сторы.',
    coverEmoji: '📱',
    coverColor: Colors.blue,
    genre: 'Технологии',
    pages: 368,
    year: 2020,
    rating: 4.3,
  ),
  Book(
    id: '3',
    title: '1984',
    author: 'Джордж Оруэлл',
    description: 'Антиутопия о тоталитарном '
        'обществе, где Большой Брат '
        'следит за каждым. Роман-'
        'предупреждение о цене свободы.',
    coverEmoji: '👁',
    coverColor: Colors.red,
    genre: 'Фантастика',
    pages: 320,
    year: 1949,
    rating: 4.7,
  ),
  Book(
    id: '4',
    title: 'Думай медленно, решай быстро',
    author: 'Даниэль Канеман',
    description: 'Нобелевский лауреат объясняет, '
        'как устроено мышление: быстрая '
        'интуиция vs медленная логика. '
        'Книга, меняющая взгляд на решения.',
    coverEmoji: '🧠',
    coverColor: Colors.orange,
    genre: 'Психология',
    pages: 592,
    year: 2011,
    rating: 4.5,
  ),
  Book(
    id: '5',
    title: 'Чистый код',
    author: 'Роберт Мартин',
    description: 'Библия разработчика. Как писать '
        'читаемый, поддерживаемый, '
        'профессиональный код. Обязательна '
        'для каждого программиста.',
    coverEmoji: '💻',
    coverColor: Colors.teal,
    genre: 'Технологии',
    pages: 464,
    year: 2008,
    rating: 4.6,
  ),
  Book(
    id: '6',
    title: 'Гарри Поттер и философский камень',
    author: 'Дж. К. Роулинг',
    description: 'История мальчика-волшебника, '
        'который узнаёт о своём '
        'магическом происхождении и '
        'поступает в школу Хогвартс.',
    coverEmoji: '⚡',
    coverColor: Colors.amber,
    genre: 'Фантастика',
    pages: 332,
    year: 1997,
    rating: 4.9,
  ),
  Book(
    id: '7',
    title: 'Sapiens. Краткая история',
    author: 'Юваль Ной Харари',
    description: 'Увлекательная история '
        'человечества: от первых '
        'Homo sapiens до искусственного '
        'интеллекта и генной инженерии.',
    coverEmoji: '🌍',
    coverColor: Colors.brown,
    genre: 'История',
    pages: 512,
    year: 2011,
    rating: 4.4,
  ),
  Book(
    id: '8',
    title: 'Маленький принц',
    author: 'Антуан де Сент-Экзюпери',
    description: 'Сказка-притча о дружбе, любви '
        'и ответственности. Самое '
        'переводимое произведение '
        'французской литературы.',
    coverEmoji: '⭐',
    coverColor: Colors.indigo,
    genre: 'Классика',
    pages: 96,
    year: 1943,
    rating: 4.8,
  ),
];

// ==============================
// ИМИТАЦИЯ API
// ==============================

class BookApi {
  // Имитация сетевого запроса
  static Future<List<Book>> fetchBooks() async {
    // Задержка 1.5 сек = «загрузка с сервера»
    await Future.delayed(const Duration(milliseconds: 1500));

    // Имитация случайной ошибки (10%)
    // Раскомментируйте для тестирования:
    // if (DateTime.now().second % 10 == 0) {
    //   throw Exception('Ошибка сети');
    // }

    return List.from(_serverBooks);
  }

  // Имитация загрузки одной книги
  static Future<Book> fetchBook(String id) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _serverBooks.firstWhere((b) => b.id == id);
  }
}

// Личная полка пользователя
List<Book> myShelf = [];

// Прочитанные книги
List<Book> readBooks = [];

// ==============================
// ГЛАВНЫЙ ЭКРАН
// ==============================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentTab,
        children: [
          CatalogTab(
            onShelfChanged: () => setState(() {}),
          ),
          ShelfTab(
            onChanged: () => setState(() {}),
          ),
          ReadTab(
            onChanged: () => setState(() {}),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab,
        onDestinationSelected: (i) => setState(() => _currentTab = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.book),
            label: 'Каталог',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: myShelf.isNotEmpty,
              label: Text('${myShelf.length}'),
              child: const Icon(Icons.bookmark),
            ),
            label: 'Моя полка',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: readBooks.isNotEmpty,
              label: Text('${readBooks.length}'),
              child: const Icon(Icons.check_circle),
            ),
            label: 'Прочитано',
          ),
        ],
      ),
    );
  }
}

// ==============================
// ВКЛАДКА КАТАЛОГА
// ==============================

class CatalogTab extends StatefulWidget {
  final VoidCallback onShelfChanged;

  const CatalogTab({
    super.key,
    required this.onShelfChanged,
  });

  @override
  State<CatalogTab> createState() => _CatalogTabState();
}

class _CatalogTabState extends State<CatalogTab> {
  // Future для FutureBuilder
  late Future<List<Book>> _booksFuture;
  String _searchQuery = '';
  String _selectedGenre = 'Все';

  @override
  void initState() {
    super.initState();
    _booksFuture = BookApi.fetchBooks();
  }

  // Pull-to-refresh
  Future<void> _refresh() async {
    setState(() {
      _booksFuture = BookApi.fetchBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BookShelf'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              final result = await showSearch(
                context: context,
                delegate: BookSearchDelegate(
                  onShelfChanged: widget.onShelfChanged,
                ),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Book>>(
        future: _booksFuture,
        builder: (context, snapshot) {
          // === Состояние 1: ЗАГРУЗКА ===
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Загружаем каталог...'),
                ],
              ),
            );
          }

          // === Состояние 2: ОШИБКА ===
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.cloud_off, size: 72, color: Colors.grey[400]),
                    const SizedBox(height: 16),
                    Text(
                      'Не удалось загрузить',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[400],
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _refresh,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Повторить'),
                    ),
                  ],
                ),
              ),
            );
          }

          // === Состояние 3: ДАННЫЕ ===
          final books = snapshot.data!;
          final genres = [
            'Все',
            ...({...books.map((b) => b.genre)}.toList()..sort()),
          ];
          final filtered = _selectedGenre == 'Все'
              ? books
              : books.where((b) => b.genre == _selectedGenre).toList();

          return RefreshIndicator(
            onRefresh: _refresh,
            child: Column(
              children: [
                // === Жанровые фильтры ===
                SizedBox(
                  height: 52,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    itemCount: genres.length,
                    itemBuilder: (context, i) {
                      final genre = genres[i];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(genre),
                          selected: _selectedGenre == genre,
                          onSelected: (_) =>
                              setState(() => _selectedGenre = genre),
                        ),
                      );
                    },
                  ),
                ),
                // === Список книг ===
                Expanded(
                  child: ListView.builder(
                    padding:
                        const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final book = filtered[index];
                      return _buildBookCard(context, book);
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBookCard(BuildContext context, Book book) {
    final isOnShelf = myShelf.any((b) => b.id == book.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BookDetailScreen(
                book: book,
                onShelfChanged: widget.onShelfChanged,
              ),
            ),
          );
          setState(() {});
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // === Обложка с Hero ===
              Hero(
                tag: 'cover_${book.id}',
                child: Container(
                  width: 70,
                  height: 100,
                  decoration: BoxDecoration(
                    color: book.coverColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: book.coverColor.withOpacity(0.4),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      book.coverEmoji,
                      style: const TextStyle(fontSize: 36),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              // === Информация ===
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      book.author,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Рейтинг
                    Row(
                      children: [
                        ...List.generate(
                            5,
                            (i) => Icon(
                                  i < book.rating.round()
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 16,
                                  color: Colors.amber,
                                )),
                        const SizedBox(width: 4),
                        Text(
                          book.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Жанр и год
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: book.coverColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            book.genre,
                            style: TextStyle(
                              fontSize: 11,
                              color: book.coverColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${book.year} • '
                          '${book.pages} стр.',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // === Кнопка «на полку» ===
              IconButton(
                icon: Icon(
                  isOnShelf ? Icons.bookmark : Icons.bookmark_border,
                  color: isOnShelf ? Colors.amber : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    if (isOnShelf) {
                      myShelf.removeWhere((b) => b.id == book.id);
                    } else {
                      myShelf.add(book);
                    }
                  });
                  widget.onShelfChanged();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================
// ЭКРАН ДЕТАЛЕЙ КНИГИ
// ==============================

class BookDetailScreen extends StatefulWidget {
  final Book book;
  final VoidCallback onShelfChanged;

  const BookDetailScreen({
    super.key,
    required this.book,
    required this.onShelfChanged,
  });

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final isOnShelf = myShelf.any((b) => b.id == book.id);
    final isRead = readBooks.any((b) => b.id == book.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // === AppBar с обложкой ===
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: book.coverColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      book.coverColor.withOpacity(0.8),
                      book.coverColor.withOpacity(0.3),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Center(
                  child: Hero(
                    tag: 'cover_${book.id}',
                    child: Container(
                      width: 120,
                      height: 170,
                      decoration: BoxDecoration(
                        color: book.coverColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white38,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          book.coverEmoji,
                          style: const TextStyle(fontSize: 64),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // === Контент ===
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Название
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.author,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Метаданные
                  Row(
                    children: [
                      _chip(Icons.category, book.genre),
                      const SizedBox(width: 8),
                      _chip(Icons.calendar_today, '${book.year}'),
                      const SizedBox(width: 8),
                      _chip(Icons.menu_book, '${book.pages} стр.'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // === Рейтинг сообщества ===
                  Row(
                    children: [
                      ...List.generate(
                          5,
                          (i) => Icon(
                                i < book.rating.round()
                                    ? Icons.star
                                    : Icons.star_border,
                                color: Colors.amber,
                                size: 24,
                              )),
                      const SizedBox(width: 8),
                      Text(
                        '${book.rating.toStringAsFixed(1)} / 5.0',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // === Моя оценка ===
                  const Text(
                    'Моя оценка:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: List.generate(5, (i) {
                      final starNum = i + 1;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            book.myRating = starNum;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            starNum <= book.myRating
                                ? Icons.star
                                : Icons.star_border,
                            color: starNum <= book.myRating
                                ? Colors.amber
                                : Colors.grey[400],
                            size: 36,
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),

                  // === Описание ===
                  const Text(
                    'Описание',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.description,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // === Кнопка «На полку» ===
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      onPressed: () {
                        setState(() {
                          if (isOnShelf) {
                            myShelf.removeWhere((b) => b.id == book.id);
                          } else {
                            myShelf.add(book);
                          }
                        });
                        widget.onShelfChanged();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isOnShelf
                                  ? 'Убрано с полки'
                                  : 'Добавлено на полку!',
                            ),
                          ),
                        );
                      },
                      icon: Icon(isOnShelf
                          ? Icons.bookmark_remove
                          : Icons.bookmark_add),
                      label: Text(
                        isOnShelf ? 'Убрать с полки' : 'На мою полку',
                        style: const TextStyle(fontSize: 16),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor:
                            isOnShelf ? Colors.grey : book.coverColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // === Кнопка «Прочитано» ===
                  if (isOnShelf || isRead) ...[
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            if (isRead) {
                              // Вернуть обратно на полку
                              readBooks.removeWhere((b) => b.id == book.id);
                              myShelf.add(book);
                            } else {
                              // Переместить с полки в прочитанные
                              myShelf.removeWhere((b) => b.id == book.id);
                              readBooks.add(book);
                            }
                          });
                          widget.onShelfChanged();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isRead
                                    ? 'Возвращено на полку'
                                    : 'Отмечено как прочитанное!',
                              ),
                            ),
                          );
                        },
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            isRead ? Icons.check_circle : Icons.bookmark,
                            key: ValueKey(isRead),
                            color: isRead ? Colors.green : Colors.amber,
                          ),
                        ),
                        label: Text(
                          isRead ? 'Прочитано ✓' : 'Отметить прочитанным',
                          style: const TextStyle(fontSize: 16),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor:
                              isRead ? Colors.green : Colors.amber[800],
                          side: BorderSide(
                            color: isRead ? Colors.green : Colors.amber,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }
}

// ==============================
// ВКЛАДКА «МОЯ ПОЛКА»
// ==============================

class ShelfTab extends StatefulWidget {
  final VoidCallback onChanged;

  const ShelfTab({
    super.key,
    required this.onChanged,
  });

  @override
  State<ShelfTab> createState() => _ShelfTabState();
}

class _ShelfTabState extends State<ShelfTab> {
  final _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моя полка'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: myShelf.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bookmark_border,
                      size: 72, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Полка пуста',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[400],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Добавьте книги '
                    'из каталога!',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: myShelf.length,
              itemBuilder: (context, index) {
                final book = myShelf[index];
                return Dismissible(
                  key: ValueKey(book.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: Colors.red[400],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    final removed = book;
                    setState(() {
                      myShelf.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${removed.title} '
                            'убрано с полки'),
                        action: SnackBarAction(
                          label: 'Отменить',
                          onPressed: () {
                            setState(() {
                              myShelf.insert(index, removed);
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Container(
                        width: 44,
                        height: 62,
                        decoration: BoxDecoration(
                          color: book.coverColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            book.coverEmoji,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                      ),
                      title: Text(
                        book.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(book.author),
                      trailing: book.myRating > 0
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star,
                                    size: 16, color: Colors.amber),
                                Text(' ${book.myRating}/5'),
                              ],
                            )
                          : null,
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// ==============================
// ВКЛАДКА «ПРОЧИТАНО»
// ==============================

class ReadTab extends StatefulWidget {
  final VoidCallback onChanged;

  const ReadTab({
    super.key,
    required this.onChanged,
  });

  @override
  State<ReadTab> createState() => _ReadTabState();
}

class _ReadTabState extends State<ReadTab> {
  @override
  Widget build(BuildContext context) {
    final total = myShelf.length + readBooks.length;
    final progress = total == 0 ? 0.0 : readBooks.length / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Прочитано'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          // === Прогресс-бар ===
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Прочитано книг',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${readBooks.length} / $total',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[200],
                    color: Colors.green,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  total == 0
                      ? 'Добавьте книги на полку'
                      : '${(progress * 100).round()}% от добавленных на полку',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // === Список прочитанных ===
          Expanded(
            child: readBooks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_outline,
                            size: 72, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          'Нет прочитанных книг',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey[400],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Откройте книгу с полки\nи нажмите «Прочитано»',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: readBooks.length,
                    itemBuilder: (context, index) {
                      final book = readBooks[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Container(
                            width: 44,
                            height: 62,
                            decoration: BoxDecoration(
                              color: book.coverColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                book.coverEmoji,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                          title: Text(
                            book.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(book.author),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (book.myRating > 0) ...[
                                const Icon(Icons.star,
                                    size: 16, color: Colors.amber),
                                Text(
                                  ' ${book.myRating}/5',
                                  style: const TextStyle(fontSize: 13),
                                ),
                                const SizedBox(width: 8),
                              ],
                              const Icon(Icons.check_circle,
                                  color: Colors.green, size: 20),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ==============================
// ПОИСК (SearchDelegate)
// ==============================

class BookSearchDelegate extends SearchDelegate<String?> {
  final VoidCallback onShelfChanged;

  BookSearchDelegate({
    required this.onShelfChanged,
  }) : super(
          searchFieldLabel: 'Поиск по названию или автору',
        );

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchList(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchList(context);
  }

  Widget _buildSearchList(BuildContext context) {
    final results = _serverBooks
        .where((b) =>
            b.title.toLowerCase().contains(query.toLowerCase()) ||
            b.author.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (query.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 12),
            Text(
              'Введите название или автора',
              style: TextStyle(
                color: Colors.grey[400],
              ),
            ),
          ],
        ),
      );
    }

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 12),
            Text(
              'Ничего не найдено',
              style: TextStyle(
                color: Colors.grey[400],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final book = results[index];
        return ListTile(
          leading: Container(
            width: 40,
            height: 56,
            decoration: BoxDecoration(
              color: book.coverColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child:
                  Text(book.coverEmoji, style: const TextStyle(fontSize: 20)),
            ),
          ),
          title: Text(book.title),
          subtitle: Text(book.author),
          trailing: Text(
            book.rating.toStringAsFixed(1),
            style: const TextStyle(color: Colors.amber),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookDetailScreen(
                  book: book,
                  onShelfChanged: onShelfChanged,
                ),
              ),
            );
          },
        );
      },
    );
  }
}