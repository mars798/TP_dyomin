import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MoneyFlowApp());
}

class MoneyFlowApp extends StatelessWidget {
  const MoneyFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MoneyFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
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

enum TransactionType { income, expense }

class SpendCategory {
  final String name;
  final IconData icon;
  final Color color;

  const SpendCategory({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class Transaction {
  final String id;
  final String description;
  final double amount;
  final TransactionType type;
  final SpendCategory category;
  final DateTime date;

  Transaction({
    required this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });
}

// ==============================
// КАТЕГОРИИ
// ==============================

const expenseCategories = [
  SpendCategory(
    name: 'Еда',
    icon: Icons.restaurant,
    color: Colors.orange,
  ),
  SpendCategory(
    name: 'Транспорт',
    icon: Icons.directions_bus,
    color: Colors.blue,
  ),
  SpendCategory(
    name: 'Развлечения',
    icon: Icons.movie,
    color: Colors.purple,
  ),
  SpendCategory(
    name: 'Покупки',
    icon: Icons.shopping_bag,
    color: Colors.teal,
  ),
  SpendCategory(
    name: 'Здоровье',
    icon: Icons.local_hospital,
    color: Colors.red,
  ),
  SpendCategory(
    name: 'Учёба',
    icon: Icons.school,
    color: Colors.indigo,
  ),
];

const incomeCategories = [
  SpendCategory(
    name: 'Зарплата',
    icon: Icons.work,
    color: Colors.green,
  ),
  SpendCategory(
    name: 'Фриланс',
    icon: Icons.laptop,
    color: Colors.cyan,
  ),
  SpendCategory(
    name: 'Подарок',
    icon: Icons.card_giftcard,
    color: Colors.pink,
  ),
];

// ==============================
// НАЧАЛЬНЫЕ ДАННЫЕ
// ==============================

List<Transaction> transactions = [
  Transaction(
    id: 'tx1',
    description: 'Обед в столовой',
    amount: 350,
    type: TransactionType.expense,
    category: expenseCategories[0],
    date: DateTime.now(),
  ),
  Transaction(
    id: 'tx2',
    description: 'Проезд в метро',
    amount: 50,
    type: TransactionType.expense,
    category: expenseCategories[1],
    date: DateTime.now(),
  ),
  Transaction(
    id: 'tx3',
    description: 'Зарплата за месяц',
    amount: 45000,
    type: TransactionType.income,
    category: incomeCategories[0],
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Transaction(
    id: 'tx4',
    description: 'Кино с друзьями',
    amount: 500,
    type: TransactionType.expense,
    category: expenseCategories[2],
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Transaction(
    id: 'tx5',
    description: 'Фриланс-проект',
    amount: 12000,
    type: TransactionType.income,
    category: incomeCategories[1],
    date: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Transaction(
    id: 'tx6',
    description: 'Учебники',
    amount: 1800,
    type: TransactionType.expense,
    category: expenseCategories[5],
    date: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Transaction(
    id: 'tx7',
    description: 'Продукты на неделю',
    amount: 2500,
    type: TransactionType.expense,
    category: expenseCategories[0],
    date: DateTime.now().subtract(const Duration(days: 3)),
  ),
];

// ==============================
// ГЛАВНЫЙ ЭКРАН
// ==============================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TransactionType? _filter; // null = все
  DateTime? _dateFrom;
  DateTime? _dateTo;

  double get _totalIncome => transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (s, t) => s + t.amount);

  double get _totalExpense => transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (s, t) => s + t.amount);

  double get _balance => _totalIncome - _totalExpense;

  List<Transaction> get _filtered {
    var result = transactions;
    if (_filter != null) {
      result = result.where((t) => t.type == _filter!).toList();
    }
    if (_dateFrom != null && _dateTo != null) {
      result = result.where((t) {
        final date = t.date;
        return date.isAfter(_dateFrom!.subtract(const Duration(days: 1))) &&
            date.isBefore(_dateTo!.add(const Duration(days: 1)));
      }).toList();
    }
    return result;
  }

  String _formatMoney(double v) {
    final abs = v.abs().toStringAsFixed(0);
    final buf = StringBuffer();
    for (int i = 0; i < abs.length; i++) {
      if (i > 0 && (abs.length - i) % 3 == 0) {
        buf.write(' ');
      }
      buf.write(abs[i]);
    }
    return '${v < 0 ? "-" : ""}${buf.toString()} ₽';
  }

  void _resetDateFilter() {
    setState(() {
      _dateFrom = null;
      _dateTo = null;
    });
  }

  Future<void> _selectDateRange() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
      initialDateRange: _dateFrom != null && _dateTo != null
          ? DateTimeRange(start: _dateFrom!, end: _dateTo!)
          : null,
    );
    if (range != null) {
      setState(() {
        _dateFrom = range.start;
        _dateTo = range.end;
      });
    }
  }

  void _showExportDialog() {
    final filtered = _filtered;
    final totalInc = filtered
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (s, t) => s + t.amount);
    final totalExp = filtered
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (s, t) => s + t.amount);
    final balance = totalInc - totalExp;
    final sb = StringBuffer();
    sb.writeln('📊 Сводка MoneyFlow');
    sb.writeln(
        'Период: ${_dateFrom != null && _dateTo != null ? "${_dateFrom!.day}.${_dateFrom!.month}.${_dateFrom!.year} – ${_dateTo!.day}.${_dateTo!.month}.${_dateTo!.year}" : "все время"}');
    sb.writeln(
        'Фильтр типа: ${_filter == null ? "все" : _filter == TransactionType.expense ? "расходы" : "доходы"}');
    sb.writeln('Транзакций: ${filtered.length}');
    sb.writeln('💰 Доходы: ${_formatMoney(totalInc)}');
    sb.writeln('💸 Расходы: ${_formatMoney(totalExp)}');
    sb.writeln('⚖️ Баланс: ${_formatMoney(balance)}');
    if (filtered.isNotEmpty) {
      sb.writeln('\n📋 Последние операции:');
      for (var i = 0; i < min(5, filtered.length); i++) {
        final t = filtered[i];
        sb.writeln(
            '  ${t.date.day}.${t.date.month} • ${t.description} • ${t.type == TransactionType.expense ? "-" : "+"}${_formatMoney(t.amount)} (${t.category.name})');
      }
      if (filtered.length > 5) sb.writeln('  ... и ещё ${filtered.length - 5}');
    }
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Экспорт сводки'),
        content: SingleChildScrollView(
          child: SelectableText(sb.toString()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MoneyFlow'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          // Статистика
          Tooltip(
            message: 'Статистика по категориям',
            child: IconButton(
              icon: const Icon(Icons.pie_chart),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StatisticsScreen()),
                );
              },
            ),
          ),
          // Фильтр по дате
          Tooltip(
            message: 'Фильтр по дате',
            child: IconButton(
              icon: const Icon(Icons.date_range),
              onPressed: _selectDateRange,
            ),
          ),
          // Экспорт
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'export') _showExportDialog();
            },
            itemBuilder: (ctx) => [
              const PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    Icon(Icons.copy),
                    SizedBox(width: 8),
                    Text('Скопировать сводку'),
                  ],
                ),
              ),
            ],
          ),
          // О программе (существующая)
          Tooltip(
            message: 'Информация о приложении',
            child: IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'MoneyFlow',
                  applicationVersion: '1.0.0',
                  children: const [
                    Text('Лабораторная работа №5: формы и валидация.'),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Сводные карточки
          SizedBox(
            height: 140,
            child: PageView(
              controller: PageController(viewportFraction: 0.85),
              children: [
                _buildSummaryCard(
                  'Баланс',
                  _balance,
                  Icons.account_balance_wallet,
                  _balance >= 0 ? Colors.indigo : Colors.red,
                ),
                _buildSummaryCard(
                  'Доходы',
                  _totalIncome,
                  Icons.trending_up,
                  Colors.green,
                ),
                _buildSummaryCard(
                  'Расходы',
                  _totalExpense,
                  Icons.trending_down,
                  Colors.red,
                ),
              ],
            ),
          ),
          // Фильтр по типу
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<TransactionType?>(
                segments: const [
                  ButtonSegment(
                    value: null,
                    label: Text('Все'),
                    icon: Icon(Icons.list),
                  ),
                  ButtonSegment(
                    value: TransactionType.expense,
                    label: Text('Расходы'),
                    icon: Icon(Icons.arrow_downward),
                  ),
                  ButtonSegment(
                    value: TransactionType.income,
                    label: Text('Доходы'),
                    icon: Icon(Icons.arrow_upward),
                  ),
                ],
                selected: {_filter},
                onSelectionChanged: (val) {
                  setState(() {
                    _filter = val.first;
                  });
                },
              ),
            ),
          ),
          // Индикатор фильтра по дате и кнопка сброса
          if (_dateFrom != null && _dateTo != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Chip(
                    avatar: const Icon(Icons.date_range, size: 16),
                    label: Text(
                      '${_dateFrom!.day}.${_dateFrom!.month}.${_dateFrom!.year} – '
                      '${_dateTo!.day}.${_dateTo!.month}.${_dateTo!.year}',
                    ),
                    onDeleted: _resetDateFilter,
                  ),
                ],
              ),
            ),
          // Счётчик
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'Транзакций: ${_filtered.length}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
          // Лента транзакций
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.receipt_long,
                            size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 12),
                        Text(
                          'Нет транзакций',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final tx = _filtered[index];
                      return GestureDetector(
                        onTap: () async {
                          final updated = await Navigator.push<Transaction>(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EditTransactionScreen(transaction: tx),
                            ),
                          );
                          if (updated != null) {
                            final idx =
                                transactions.indexWhere((t) => t.id == tx.id);
                            if (idx != -1) {
                              setState(() {
                                transactions[idx] = updated;
                              });
                            }
                          }
                        },
                        child: _buildTxCard(tx),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTransactionScreen(),
            ),
          );
          if (result == true) {
            setState(() {});
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Добавить'),
      ),
    );
  }

  Widget _buildSummaryCard(
      String label, double amount, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      child: Card(
        color: color,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 36),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatMoney(amount),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTxCard(Transaction tx) {
    final isExpense = tx.type == TransactionType.expense;
    return Dismissible(
      key: ValueKey(tx.id),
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
        setState(() {
          transactions.removeWhere((t) => t.id == tx.id);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${tx.description} удалено'),
            action: SnackBarAction(
              label: 'Отменить',
              onPressed: () {
                setState(() {
                  transactions.add(tx);
                });
              },
            ),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 8),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Tooltip(
              message: tx.category.name,
              child: CircleAvatar(
                backgroundColor: tx.category.color.withOpacity(0.15),
                child: Icon(
                  tx.category.icon,
                  color: tx.category.color,
                ),
              ),
            ),
            title: Text(
              tx.description,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              '${tx.date.day}.${tx.date.month}.${tx.date.year} • ${tx.category.name}',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
            trailing: Text(
              '${isExpense ? "-" : "+"}${tx.amount.toStringAsFixed(0)} ₽',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isExpense ? Colors.red : Colors.green,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==============================
// ЭКРАН СТАТИСТИКИ
// ==============================

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  double _getTotalExpense() {
    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (s, t) => s + t.amount);
  }

  double _getTotalIncome() {
    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (s, t) => s + t.amount);
  }

  @override
  Widget build(BuildContext context) {
    final totalExpense = _getTotalExpense();
    final totalIncome = _getTotalIncome();

    // Подсчёт сумм по категориям расходов
    Map<String, double> categorySums = {};
    for (var cat in expenseCategories) {
      categorySums[cat.name] = 0.0;
    }
    for (var tx
        in transactions.where((t) => t.type == TransactionType.expense)) {
      categorySums[tx.category.name] =
          (categorySums[tx.category.name] ?? 0) + tx.amount;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Статистика'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Общие цифры
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatColumn('💰 Доходы', totalIncome, Colors.green),
                    _buildStatColumn('💸 Расходы', totalExpense, Colors.red),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Расходы по категориям',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (totalExpense == 0)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('Нет расходов для отображения'),
                ),
              )
            else
              ...expenseCategories.map((cat) {
                final sum = categorySums[cat.name]!;
                final percentage = totalExpense > 0 ? sum / totalExpense : 0.0;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(cat.icon, color: cat.color, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            cat.name,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          const Spacer(),
                          Text(
                            '${sum.toStringAsFixed(0)} ₽',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(${(percentage * 100).toStringAsFixed(1)}%)',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: percentage,
                        backgroundColor: Colors.grey[200],
                        color: cat.color,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, double amount, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 8),
        Text(
          '${amount.toStringAsFixed(0)} ₽',
          style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}

// ==============================
// ЭКРАН РЕДАКТИРОВАНИЯ ТРАНЗАКЦИИ
// ==============================

class EditTransactionScreen extends StatefulWidget {
  final Transaction transaction;
  const EditTransactionScreen({super.key, required this.transaction});

  @override
  State<EditTransactionScreen> createState() => _EditTransactionScreenState();
}

class _EditTransactionScreenState extends State<EditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  TransactionType _type = TransactionType.expense;
  SpendCategory? _selectedCategory;
  DateTime _selectedDate = DateTime.now();
  bool _autoValidate = false;

  @override
  void initState() {
    super.initState();
    final tx = widget.transaction;
    _type = tx.type;
    _selectedCategory = tx.category;
    _selectedDate = tx.date;
    _amountCtrl.text = tx.amount.toStringAsFixed(0);
    _descCtrl.text = tx.description;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  List<SpendCategory> get _categories =>
      _type == TransactionType.expense ? expenseCategories : incomeCategories;

  void _submit() {
    setState(() => _autoValidate = true);
    if (_formKey.currentState!.validate() && _selectedCategory != null) {
      final updatedTx = Transaction(
        id: widget.transaction.id, // сохраняем тот же ID
        description: _descCtrl.text.trim(),
        amount: double.parse(_amountCtrl.text),
        type: _type,
        category: _selectedCategory!,
        date: _selectedDate,
      );
      Navigator.pop(context, updatedTx);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = _type == TransactionType.expense;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Редактировать транзакцию'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidate
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Тип
              SegmentedButton<TransactionType>(
                segments: const [
                  ButtonSegment(
                    value: TransactionType.expense,
                    label: Text('Расход'),
                    icon: Icon(Icons.arrow_downward),
                  ),
                  ButtonSegment(
                    value: TransactionType.income,
                    label: Text('Доход'),
                    icon: Icon(Icons.arrow_upward),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (val) {
                  setState(() {
                    _type = val.first;
                    _selectedCategory = null;
                  });
                },
              ),
              const SizedBox(height: 24),
              // Сумма
              TextFormField(
                controller: _amountCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Сумма',
                  hintText: 'Например: 500',
                  prefixIcon: const Icon(Icons.currency_ruble),
                  border: const OutlineInputBorder(),
                  suffixText: '₽',
                  filled: true,
                  fillColor: isExpense
                      ? Colors.red.withOpacity(0.05)
                      : Colors.green.withOpacity(0.05),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Введите сумму';
                  final number = double.tryParse(value.trim());
                  if (number == null) return 'Введите корректное число';
                  if (number <= 0) return 'Сумма должна быть больше 0';
                  if (number > 10000000) return 'Слишком большая сумма';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Описание
              TextFormField(
                controller: _descCtrl,
                maxLength: 100,
                decoration: const InputDecoration(
                  labelText: 'Описание',
                  hintText: 'На что потрачено?',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Введите описание';
                  if (value.trim().length < 3) return 'Минимум 3 символа';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Категория
              const Text('Категория:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Tooltip(
                    message: cat.name,
                    child: ChoiceChip(
                      label: Text(cat.name),
                      avatar: Icon(cat.icon, size: 18),
                      selected: isSelected,
                      selectedColor: cat.color.withOpacity(0.3),
                      onSelected: (val) {
                        setState(() => _selectedCategory = val ? cat : null);
                      },
                    ),
                  );
                }).toList(),
              ),
              if (_autoValidate && _selectedCategory == null)
                Padding(
                  padding: const EdgeInsets.only(top: 8, left: 12),
                  child: Text(
                    'Выберите категорию',
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12),
                  ),
                ),
              const SizedBox(height: 16),
              // Дата
              OutlinedButton.icon(
                onPressed: () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate:
                        DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now(),
                  );
                  if (d != null) setState(() => _selectedDate = d);
                },
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  '${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 32),
              // Предпросмотр
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isExpense
                      ? Colors.red.withOpacity(0.08)
                      : Colors.green.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isExpense
                        ? Colors.red.withOpacity(0.3)
                        : Colors.green.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isExpense ? Colors.red : Colors.green,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Предпросмотр',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey[500]),
                          ),
                          Text(
                            _descCtrl.text.isEmpty
                                ? 'Описание...'
                                : _descCtrl.text,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${isExpense ? "-" : "+"}${_amountCtrl.text.isEmpty ? "0" : _amountCtrl.text} ₽',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isExpense ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 54,
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save),
                  label: Text(
                    isExpense ? 'Сохранить расход' : 'Сохранить доход',
                    style: const TextStyle(fontSize: 16),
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
// ЭКРАН ДОБАВЛЕНИЯ ТРАНЗАКЦИИ (с ID)
// ==============================

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  TransactionType _type = TransactionType.expense;
  SpendCategory? _selectedCategory;
  DateTime _selectedDate = DateTime.now();
  bool _autoValidate = false;

  List<SpendCategory> get _categories =>
      _type == TransactionType.expense ? expenseCategories : incomeCategories;

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => _autoValidate = true);
    if (_formKey.currentState!.validate() && _selectedCategory != null) {
      final newId = DateTime.now().millisecondsSinceEpoch.toString() +
          Random().nextInt(10000).toString();
      transactions.insert(
        0,
        Transaction(
          id: newId,
          description: _descCtrl.text.trim(),
          amount: double.parse(_amountCtrl.text),
          type: _type,
          category: _selectedCategory!,
          date: _selectedDate,
        ),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = _type == TransactionType.expense;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Новая транзакция'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidate
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<TransactionType>(
                segments: const [
                  ButtonSegment(
                    value: TransactionType.expense,
                    label: Text('Расход'),
                    icon: Icon(Icons.arrow_downward),
                  ),
                  ButtonSegment(
                    value: TransactionType.income,
                    label: Text('Доход'),
                    icon: Icon(Icons.arrow_upward),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (val) {
                  setState(() {
                    _type = val.first;
                    _selectedCategory = null;
                  });
                },
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _amountCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Сумма',
                  hintText: 'Например: 500',
                  prefixIcon: const Icon(Icons.currency_ruble),
                  border: const OutlineInputBorder(),
                  suffixText: '₽',
                  filled: true,
                  fillColor: isExpense
                      ? Colors.red.withOpacity(0.05)
                      : Colors.green.withOpacity(0.05),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Введите сумму';
                  final number = double.tryParse(value.trim());
                  if (number == null) return 'Введите корректное число';
                  if (number <= 0) return 'Сумма должна быть больше 0';
                  if (number > 10000000) return 'Слишком большая сумма';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                maxLength: 100,
                decoration: const InputDecoration(
                  labelText: 'Описание',
                  hintText: 'На что потрачено?',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Введите описание';
                  if (value.trim().length < 3) return 'Минимум 3 символа';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text('Категория:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Tooltip(
                    message: cat.name,
                    child: ChoiceChip(
                      label: Text(cat.name),
                      avatar: Icon(cat.icon, size: 18),
                      selected: isSelected,
                      selectedColor: cat.color.withOpacity(0.3),
                      onSelected: (val) {
                        setState(() => _selectedCategory = val ? cat : null);
                      },
                    ),
                  );
                }).toList(),
              ),
              if (_autoValidate && _selectedCategory == null)
                Padding(
                  padding: const EdgeInsets.only(top: 8, left: 12),
                  child: Text(
                    'Выберите категорию',
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12),
                  ),
                ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate:
                        DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now(),
                  );
                  if (d != null) setState(() => _selectedDate = d);
                },
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  '${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 32),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isExpense
                      ? Colors.red.withOpacity(0.08)
                      : Colors.green.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isExpense
                        ? Colors.red.withOpacity(0.3)
                        : Colors.green.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isExpense ? Colors.red : Colors.green,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Предпросмотр',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey[500]),
                          ),
                          Text(
                            _descCtrl.text.isEmpty
                                ? 'Описание...'
                                : _descCtrl.text,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${isExpense ? "-" : "+"}${_amountCtrl.text.isEmpty ? "0" : _amountCtrl.text} ₽',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isExpense ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 54,
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.check),
                  label: Text(
                    isExpense ? 'Записать расход' : 'Записать доход',
                    style: const TextStyle(fontSize: 16),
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
