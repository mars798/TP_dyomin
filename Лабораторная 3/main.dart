import 'package:flutter/material.dart';

void main() {
  runApp(const CafeApp());
}

class CafeApp extends StatelessWidget {
  const CafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Кафе "У Flutter"',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
        ),
        useMaterial3: true,
      ),
      home: const CategoriesScreen(),
    );
  }
}

// ==============================
// ГЛОБАЛЬНАЯ КОРЗИНА
// ==============================
List<Map<String, dynamic>> cart = [];

// ==============================
// МОДЕЛЬ ДАННЫХ
// ==============================

class Dish {
  final String name;
  final String description;
  final double price;
  final String emoji;
  final List<String> ingredients;

  const Dish({
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
    required this.ingredients,
  });
}

class Category {
  final String name;
  final String emoji;
  final Color color;
  final List<Dish> dishes;

  const Category({
    required this.name,
    required this.emoji,
    required this.color,
    required this.dishes,
  });
}

// ==============================
// ДАННЫЕ МЕНЮ
// ==============================

final List<Category> menuData = [
  Category(
    name: 'Завтраки',
    emoji: '🍳',
    color: Colors.orange,
    dishes: [
      Dish(
        name: 'Омлет с сыром',
        description:
            'Пышный омлет из трёх яиц '
            'с тёртым сыром и зеленью.',
        price: 250,
        emoji: '🍳',
        ingredients: [
          'Яйца', 'Сыр', 'Молоко', 'Зелень'
        ],
      ),
      Dish(
        name: 'Овсянка с ягодами',
        description:
            'Овсяная каша на молоке '
            'со свежими ягодами и мёдом.',
        price: 200,
        emoji: '🥣',
        ingredients: [
          'Овсянка', 'Молоко', 'Ягоды', 'Мёд'
        ],
      ),
      Dish(
        name: 'Блинчики',
        description:
            'Тонкие блинчики с вареньем '
            'или сметаной на выбор.',
        price: 220,
        emoji: '🥞',
        ingredients: [
          'Мука', 'Яйца', 'Молоко', 'Варенье'
        ],
      ),
    ],
  ),
  Category(
    name: 'Супы',
    emoji: '🍲',
    color: Colors.red,
    dishes: [
      Dish(
        name: 'Борщ',
        description:
            'Наваристый борщ со сметаной '
            'и чесночными пампушками.',
        price: 320,
        emoji: '🍲',
        ingredients: [
          'Свёкла', 'Капуста', 'Картофель',
          'Мясо', 'Сметана'
        ],
      ),
      Dish(
        name: 'Куриный бульон',
        description:
            'Лёгкий куриный бульон '
            'с лапшой и зеленью.',
        price: 280,
        emoji: '🍜',
        ingredients: [
          'Курица', 'Лапша', 'Морковь', 'Зелень'
        ],
      ),
    ],
  ),
  Category(
    name: 'Напитки',
    emoji: '☕',
    color: Colors.brown,
    dishes: [
      Dish(
        name: 'Капучино',
        description:
            'Классический капучино '
            'с молочной пенкой.',
        price: 180,
        emoji: '☕',
        ingredients: [
          'Эспрессо', 'Молоко'
        ],
      ),
      Dish(
        name: 'Чай с лимоном',
        description:
            'Чёрный чай с долькой лимона '
            'и мёдом.',
        price: 120,
        emoji: '🍵',
        ingredients: [
          'Чай', 'Лимон', 'Мёд'
        ],
      ),
      Dish(
        name: 'Морс',
        description:
            'Домашний ягодный морс '
            'из клюквы и брусники.',
        price: 150,
        emoji: '🧃',
        ingredients: [
          'Клюква', 'Брусника', 'Сахар'
        ],
      ),
    ],
  ),
  Category(
    name: 'Десерты',
    emoji: '🍰',
    color: Colors.pink,
    dishes: [
      Dish(
        name: 'Чизкейк',
        description:
            'Нежный чизкейк с ягодным '
            'соусом.',
        price: 350,
        emoji: '🍰',
        ingredients: [
          'Сливочный сыр', 'Печенье',
          'Ягодный соус'
        ],
      ),
      Dish(
        name: 'Тирамису',
        description:
            'Итальянский десерт '
            'с маскарпоне и кофе.',
        price: 380,
        emoji: '🍮',
        ingredients: [
          'Маскарпоне', 'Савоярди', 'Кофе',
          'Какао'
        ],
      ),
    ],
  ),
  // Новая категория "Основные блюда"
  Category(
    name: 'Основные блюда',
    emoji: '🍽️',
    color: Colors.teal,
    dishes: [
      Dish(
        name: 'Курица с рисом',
        description:
            'Нежное куриное филе с ароматным рисом '
            'и овощами.',
        price: 450,
        emoji: '🍗',
        ingredients: [
          'Курица', 'Рис', 'Морковь', 'Лук', 'Специи'
        ],
      ),
      Dish(
        name: 'Паста Карбонара',
        description:
            'Спагетти с беконом в сливочном соусе.',
        price: 520,
        emoji: '🍝',
        ingredients: [
          'Спагетти', 'Бекон', 'Сливки', 'Яйцо', 'Пармезан'
        ],
      ),
      Dish(
        name: 'Рыба с овощами',
        description:
            'Запечённое филе рыбы с сезонными овощами.',
        price: 580,
        emoji: '🐟',
        ingredients: [
          'Филе рыбы', 'Кабачки', 'Перец', 'Помидоры', 'Лимон'
        ],
      ),
    ],
  ),
];

// ==============================
// ЭКРАН 1: КАТЕГОРИИ (С ПОИСКОМ)
// ==============================

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Структура для хранения результатов поиска
  List<Map<String, dynamic>> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
      _performSearch();
    });
  }

  void _performSearch() {
    if (_searchQuery.isEmpty) {
      _searchResults = [];
      return;
    }

    final query = _searchQuery.toLowerCase();
    _searchResults = [];

    for (var category in menuData) {
      for (var dish in category.dishes) {
        // Поиск по названию, описанию и ингредиентам
        final matchesName = dish.name.toLowerCase().contains(query);
        final matchesDescription = dish.description.toLowerCase().contains(query);
        final matchesIngredients = dish.ingredients.any(
          (ingredient) => ingredient.toLowerCase().contains(query)
        );

        if (matchesName || matchesDescription || matchesIngredients) {
          _searchResults.add({
            'dish': dish,
            'category': category,
          });
        }
      }
    }
  }

  void _clearSearch() {
    _searchController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Кафе "У Flutter"'),
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
        actions: [
          // Кнопка корзины
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Поле поиска
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Поиск блюд...',
              leading: const Icon(Icons.search),
              trailing: [
                if (_searchQuery.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: _clearSearch,
                  ),
              ],
              onChanged: (value) {
                // _onSearchChanged уже вызывается через listener
              },
            ),
          ),
          
          // Результаты поиска или список категорий
          Expanded(
            child: _searchQuery.isEmpty
                ? _buildCategoriesList()
                : _buildSearchResults(),
          ),
        ],
      ),
    );
  }

  // Список категорий (обычный вид)
  Widget _buildCategoriesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: menuData.length,
      itemBuilder: (context, index) {
        final category = menuData[index];
        return _buildCategoryCard(context, category);
      },
    );
  }

  // Результаты поиска
  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Ничего не найдено',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Попробуйте изменить запрос',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    // Группируем результаты по категориям для лучшей организации
    final Map<String, List<Map<String, dynamic>>> groupedResults = {};
    for (var result in _searchResults) {
      final categoryName = (result['category'] as Category).name;
      if (!groupedResults.containsKey(categoryName)) {
        groupedResults[categoryName] = [];
      }
      groupedResults[categoryName]!.add(result);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: groupedResults.keys.length,
      itemBuilder: (context, index) {
        final categoryName = groupedResults.keys.elementAt(index);
        final results = groupedResults[categoryName]!;
        final category = results.first['category'] as Category;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Заголовок категории
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 8, bottom: 4),
              child: Row(
                children: [
                  Text(
                    category.emoji,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // Блюда из этой категории, соответствующие поиску
            ...results.map((result) {
              final dish = result['dish'] as Dish;
              return _buildSearchResultCard(context, dish, category);
            }),
          ],
        );
      },
    );
  }

  Widget _buildCategoryCard(
      BuildContext context, Category category) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  DishesScreen(category: category),
            ),
          );
        },
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                category.color.withValues(alpha: 0.7),
                category.color.withValues(alpha: 0.3),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  category.emoji,
                  style: const TextStyle(fontSize: 44),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${category.dishes.length} позиций',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white70,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResultCard(
      BuildContext context, Dish dish, Category category) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8, left: 8, right: 8),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DishDetailScreen(
                dish: dish,
                categoryColor: category.color,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Эмодзи блюда
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    dish.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Название и описание
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dish.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dish.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Цена
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${dish.price.toInt()} ₽',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: category.color,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================
// ЭКРАН 2: СПИСОК БЛЮД
// ==============================

class DishesScreen extends StatelessWidget {
  final Category category;

  const DishesScreen({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${category.emoji} ${category.name}'),
        backgroundColor: category.color.withValues(alpha: 0.3),
        actions: [
          // Кнопка корзины
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: category.dishes.length,
        itemBuilder: (context, index) {
          final dish = category.dishes[index];
          return _buildDishCard(context, dish);
        },
      ),
    );
  }

  Widget _buildDishCard(BuildContext context, Dish dish) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DishDetailScreen(
                dish: dish,
                categoryColor: category.color,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Эмодзи блюда
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    dish.emoji,
                    style: const TextStyle(fontSize: 28),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Название и описание
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dish.name,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dish.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Цена
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${dish.price.toInt()} ₽',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: category.color,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================
// ЭКРАН 3: КАРТОЧКА БЛЮДА
// ==============================

class DishDetailScreen extends StatefulWidget {
  final Dish dish;
  final Color categoryColor;

  const DishDetailScreen({
    super.key,
    required this.dish,
    required this.categoryColor,
  });

  @override
  State<DishDetailScreen> createState() => _DishDetailScreenState();
}

class _DishDetailScreenState extends State<DishDetailScreen> {
  int _quantity = 1;

  void _addToCart() {
    // Проверяем, есть ли уже такое блюдо в корзине
    final existingItemIndex = cart.indexWhere(
      (item) => item['name'] == widget.dish.name,
    );

    if (existingItemIndex >= 0) {
      // Если блюдо уже есть, увеличиваем количество
      setState(() {
        cart[existingItemIndex]['quantity'] += _quantity;
      });
    } else {
      // Если нет, добавляем новую запись
      setState(() {
        cart.add({
          'name': widget.dish.name,
          'price': widget.dish.price,
          'emoji': widget.dish.emoji,
          'quantity': _quantity,
          'categoryColor': widget.categoryColor,
        });
      });
    }

    // Показываем уведомление
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.dish.name} x$_quantity добавлено в корзину!',
        ),
        backgroundColor: widget.categoryColor,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Корзина',
          textColor: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CartScreen(),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dish.name),
        backgroundColor: widget.categoryColor.withValues(alpha: 0.3),
        actions: [
          // Кнопка корзины
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Большой баннер с эмодзи ---
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.categoryColor.withValues(alpha: 0.4),
                    widget.categoryColor.withValues(alpha: 0.1),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Center(
                child: Text(
                  widget.dish.emoji,
                  style: const TextStyle(fontSize: 100),
                ),
              ),
            ),

            // --- Основная информация ---
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Название
                  Text(
                    widget.dish.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Цена
                  Text(
                    '${widget.dish.price.toInt()} ₽',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: widget.categoryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Описание
                  Text(
                    widget.dish.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- Ингредиенты ---
                  const Text(
                    'Состав:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.dish.ingredients
                        .map(
                          (item) => Chip(
                            avatar: Icon(
                              Icons.check_circle,
                              size: 18,
                              color: widget.categoryColor,
                            ),
                            label: Text(item),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 32),

                  // --- Выбор количества ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (_quantity > 1) {
                            setState(() {
                              _quantity--;
                            });
                          }
                        },
                        icon: const Icon(Icons.remove_circle_outline),
                        iconSize: 36,
                        color: widget.categoryColor,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        '$_quantity',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _quantity++;
                          });
                        },
                        icon: const Icon(Icons.add_circle_outline),
                        iconSize: 36,
                        color: widget.categoryColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // --- Кнопка заказа ---
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _addToCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.categoryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'В корзину — '
                        '${(widget.dish.price * _quantity).toInt()} ₽',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==============================
// ЭКРАН 4: КОРЗИНА
// ==============================

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _removeFromCart(int index) {
    setState(() {
      cart.removeAt(index);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Блюдо удалено из корзины'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _updateQuantity(int index, int newQuantity) {
    if (newQuantity <= 0) {
      _removeFromCart(index);
    } else {
      setState(() {
        cart[index]['quantity'] = newQuantity;
      });
    }
  }

  double _getTotalPrice() {
    double total = 0;
    for (var item in cart) {
      total += item['price'] * item['quantity'];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Корзина'),
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
      ),
      body: cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Корзина пуста',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Добавьте блюда из меню',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Вернуться к меню'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              // Эмодзи
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: (item['categoryColor'] as Color)
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    item['emoji'],
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Название и цена
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['name'],
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${item['price']} ₽ × ${item['quantity']}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Количество и удаление
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      _updateQuantity(index, item['quantity'] - 1);
                                    },
                                    icon: const Icon(Icons.remove_circle_outline),
                                    iconSize: 24,
                                    color: item['categoryColor'],
                                  ),
                                  Text(
                                    '${item['quantity']}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      _updateQuantity(index, item['quantity'] + 1);
                                    },
                                    icon: const Icon(Icons.add_circle_outline),
                                    iconSize: 24,
                                    color: item['categoryColor'],
                                  ),
                                  IconButton(
                                    onPressed: () => _removeFromCart(index),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                    iconSize: 24,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Итоговая сумма
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Итого:',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${_getTotalPrice().toInt()} ₽',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: cart.isEmpty
                                ? null
                                : () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Спасибо за заказ! Приятного аппетита!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                    setState(() {
                                      cart.clear();
                                    });
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Оформить заказ',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}