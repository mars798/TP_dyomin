import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const FitDayApp());
}

class FitDayApp extends StatelessWidget {
  const FitDayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitDay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ==============================
// МОДЕЛИ ДАННЫХ
// ==============================

class Exercise {
  final String name;
  final String emoji;
  final int sets;
  final int reps;
  final int calories;
  final bool isDone;

  const Exercise({
    required this.name,
    required this.emoji,
    required this.sets,
    required this.reps,
    required this.calories,
    this.isDone = false,
  });

  Exercise copyWith({bool? isDone}) {
    return Exercise(
      name: name,
      emoji: emoji,
      sets: sets,
      reps: reps,
      calories: calories,
      isDone: isDone ?? this.isDone,
    );
  }
}

class WorkoutHistoryItem {
  final DateTime date;
  final List<Exercise> exercises;
  final int totalCalories;
  final int exercisesCount;

  WorkoutHistoryItem({
    required this.date,
    required this.exercises,
  }) : 
    totalCalories = exercises.fold<int>(0, (sum, e) => sum + e.calories),
    exercisesCount = exercises.length;
}

// ==============================
// ДАННЫЕ ТРЕНИРОВКИ
// ==============================

const List<Exercise> defaultWorkout = [
  Exercise(
    name: 'Отжимания',
    emoji: '💪',
    sets: 3, reps: 15, calories: 50,
  ),
  Exercise(
    name: 'Приседания',
    emoji: '🧎',
    sets: 4, reps: 20, calories: 70,
  ),
  Exercise(
    name: 'Планка',
    emoji: '🧘',
    sets: 3, reps: 1, calories: 40,
  ),
  Exercise(
    name: 'Бёрпи',
    emoji: '🔥',
    sets: 3, reps: 10, calories: 90,
  ),
  Exercise(
    name: 'Скручивания',
    emoji: '🏋',
    sets: 3, reps: 20, calories: 45,
  ),
  Exercise(
    name: 'Выпады',
    emoji: '🏃',
    sets: 3, reps: 12, calories: 60,
  ),
];

List<Exercise> todayWorkout = [
  Exercise(
    name: 'Отжимания',
    emoji: '💪',
    sets: 3, reps: 15, calories: 50,
  ),
  Exercise(
    name: 'Приседания',
    emoji: '🧎',
    sets: 4, reps: 20, calories: 70,
  ),
  Exercise(
    name: 'Планка',
    emoji: '🧘',
    sets: 3, reps: 1, calories: 40,
  ),
  Exercise(
    name: 'Бёрпи',
    emoji: '🔥',
    sets: 3, reps: 10, calories: 90,
  ),
  Exercise(
    name: 'Скручивания',
    emoji: '🏋',
    sets: 3, reps: 20, calories: 45,
  ),
  Exercise(
    name: 'Выпады',
    emoji: '🏃',
    sets: 3, reps: 12, calories: 60,
  ),
];

// История тренировок
List<WorkoutHistoryItem> workoutHistory = [];

// Цель по калориям (изменяется в настройках)
int calorieGoal = 300;

// ==============================
// ГЛАВНЫЙ ЭКРАН С ВКЛАДКАМИ
// ==============================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FitDay'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: const [
            Tab(
              icon: Icon(Icons.fitness_center),
              text: 'Тренировка',
            ),
            Tab(
              icon: Icon(Icons.bar_chart),
              text: 'Прогресс',
            ),
            Tab(
              icon: Icon(Icons.history),
              text: 'История',
            ),
            Tab(
              icon: Icon(Icons.settings),
              text: 'Настройки',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          WorkoutTab(onRefresh: _refresh),
          const ProgressTab(),
          HistoryTab(onRefresh: _refresh),
          SettingsTab(onRefresh: _refresh),
        ],
      ),
    );
  }
}

// ==============================
// ЭКРАН ТАЙМЕРА (НОВЫЙ)
// ==============================

class TimerScreen extends StatefulWidget {
  final Exercise exercise;

  const TimerScreen({super.key, required this.exercise});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  static const int defaultSeconds = 30; // 30 секунд
  int _secondsRemaining = defaultSeconds;
  bool _isRunning = false;
  bool _isPaused = false;
  late Timer _timer;

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _isRunning = true;
    _isPaused = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _timer.cancel();
          _isRunning = false;
          _isPaused = false;
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Подход завершён!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }
      });
    });
  }

  void _pauseTimer() {
    _timer.cancel();
    setState(() {
      _isRunning = false;
      _isPaused = true;
    });
  }

  void _resetTimer() {
    _timer.cancel();
    setState(() {
      _secondsRemaining = defaultSeconds;
      _isRunning = false;
      _isPaused = false;
    });
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.exercise.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
              Colors.white,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Эмодзи и название
            Text(
              widget.exercise.emoji,
              style: const TextStyle(fontSize: 80),
            ),
            const SizedBox(height: 20),
            
            // Информация об упражнении
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                '${widget.exercise.sets} подхода × ${widget.exercise.reps} повт.',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Большой таймер
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
                border: Border.all(
                  color: Colors.teal,
                  width: 4,
                ),
              ),
              child: Center(
                child: Text(
                  _formatTime(_secondsRemaining),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Кнопки управления
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Кнопка Старт/Пауза
                ElevatedButton(
                  onPressed: _isRunning ? _pauseTimer : _startTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? Colors.orange : Colors.green,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(120, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                      const SizedBox(width: 8),
                      Text(_isRunning ? 'Пауза' : 'Старт'),
                    ],
                  ),
                ),
                
                const SizedBox(width: 20),
                
                // Кнопка Сброс
                ElevatedButton(
                  onPressed: _resetTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(120, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.refresh),
                      SizedBox(width: 8),
                      Text('Сброс'),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Подсказка
            if (_isPaused)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Таймер на паузе. Нажмите "Старт" чтобы продолжить',
                  style: TextStyle(color: Colors.orange),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ==============================
// ВКЛАДКА 1: ТРЕНИРОВКА
// ==============================

class WorkoutTab extends StatefulWidget {
  final VoidCallback onRefresh;

  const WorkoutTab({super.key, required this.onRefresh});

  @override
  State<WorkoutTab> createState() => _WorkoutTabState();
}

class _WorkoutTabState extends State<WorkoutTab> {
  
  void _addExercise() {
    final nameController = TextEditingController();
    final setsController = TextEditingController(text: '3');
    final repsController = TextEditingController(text: '10');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Новое упражнение'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Название',
                hintText: 'Например: Подтягивания',
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: setsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Подходы',
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: repsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Повторения',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                setState(() {
                  todayWorkout.add(Exercise(
                    name: nameController.text,
                    emoji: '⭐',
                    sets: int.tryParse(setsController.text) ?? 3,
                    reps: int.tryParse(repsController.text) ?? 10,
                    calories: 30,
                  ));
                });
                widget.onRefresh();
                Navigator.pop(context);
              }
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  void _deleteExercise(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Удалить упражнение'),
        content: Text(
          'Вы уверены, что хотите удалить "${todayWorkout[index].name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                todayWorkout.removeAt(index);
              });
              widget.onRefresh();
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
  }

  void _completeDay() {
    final doneCount = todayWorkout.where((e) => e.isDone).length;
    
    if (doneCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Сначала выполните хотя бы одно упражнение!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Завершить день'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Выполнено упражнений: $doneCount'),
            Text('Всего калорий: ${todayWorkout.where((e) => e.isDone).fold(0, (sum, e) => sum + e.calories)}'),
            const SizedBox(height: 16),
            const Text('Сохранить тренировку в историю и начать новый день?'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                final completedExercises = todayWorkout
                    .where((e) => e.isDone)
                    .map((e) => Exercise(
                      name: e.name,
                      emoji: e.emoji,
                      sets: e.sets,
                      reps: e.reps,
                      calories: e.calories,
                      isDone: true,
                    ))
                    .toList();
                
                if (completedExercises.isNotEmpty) {
                  workoutHistory.insert(0, WorkoutHistoryItem(
                    date: DateTime.now(),
                    exercises: completedExercises,
                  ));
                }
                
                todayWorkout.clear();
                for (var exercise in defaultWorkout) {
                  todayWorkout.add(Exercise(
                    name: exercise.name,
                    emoji: exercise.emoji,
                    sets: exercise.sets,
                    reps: exercise.reps,
                    calories: exercise.calories,
                    isDone: false,
                  ));
                }
              });
              widget.onRefresh();
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Тренировка сохранена! Новый день начат.'),
                  backgroundColor: Colors.teal,
                ),
              );
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final doneCount = todayWorkout.where((e) => e.isDone).length;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
            child: Column(
              children: [
                Text(
                  'Сегодня: $doneCount из ${todayWorkout.length}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: todayWorkout.isEmpty ? 0 : doneCount / todayWorkout.length,
                    minHeight: 12,
                    backgroundColor: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: doneCount > 0 ? _completeDay : null,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Завершить день'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: todayWorkout.length,
              itemBuilder: (context, index) {
                final ex = todayWorkout[index];
                return Card(
                  color: ex.isDone ? Colors.teal.withValues(alpha: 0.1) : null,
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Text(
                      ex.emoji,
                      style: const TextStyle(fontSize: 32),
                    ),
                    title: Text(
                      ex.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: ex.isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(
                      '${ex.sets} подходов × ${ex.reps} повт. | ${ex.calories} ккал',
                    ),
                    trailing: Switch(
                      value: ex.isDone,
                      onChanged: (val) {
                        setState(() {
                          todayWorkout[index] = ex.copyWith(isDone: val);
                        });
                        widget.onRefresh();
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TimerScreen(exercise: ex),
                        ),
                      );
                    },
                    onLongPress: () => _deleteExercise(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addExercise,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ==============================
// ВКЛАДКА 2: ПРОГРЕСС
// ==============================

class ProgressTab extends StatelessWidget {
  const ProgressTab({super.key});

  @override
  Widget build(BuildContext context) {
    final doneCount = todayWorkout.where((e) => e.isDone).length;
    final totalCalories = todayWorkout
        .where((e) => e.isDone)
        .fold(0, (sum, e) => sum + e.calories);
    final totalMinutes = doneCount * 5;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Прогресс за сегодня',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          _buildGoalCard(
            context,
            emoji: '🎯',
            title: 'Упражнения',
            current: doneCount,
            goal: todayWorkout.length,
            unit: 'шт.',
            color: Colors.teal,
          ),
          const SizedBox(height: 12),

          _buildGoalCard(
            context,
            emoji: '🔥',
            title: 'Калории',
            current: totalCalories,
            goal: calorieGoal,
            unit: 'ккал',
            color: Colors.orange,
          ),
          const SizedBox(height: 12),

          _buildGoalCard(
            context,
            emoji: '⏱',
            title: 'Время',
            current: totalMinutes,
            goal: 45,
            unit: 'мин',
            color: Colors.blue,
          ),
          const SizedBox(height: 24),

          const Text(
            'Выполнено:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ...todayWorkout.where((e) => e.isDone).map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  Text(e.emoji, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${e.name} — ${e.calories} ккал',
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (doneCount == 0)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Пока ничего. Отметьте упражнения на вкладке "Тренировка"!',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGoalCard(
    BuildContext context, {
    required String emoji,
    required String title,
    required int current,
    required int goal,
    required String unit,
    required Color color,
  }) {
    final progress = goal > 0 ? (current / goal).clamp(0.0, 1.0) : 0.0;
    final percent = (progress * 100).toInt();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withValues(alpha: 0.15),
                  color.withValues(alpha: 0.05),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 28)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      '$percent%',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation(color),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$current / $goal $unit',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==============================
// ВКЛАДКА 3: ИСТОРИЯ
// ==============================

class HistoryTab extends StatefulWidget {
  final VoidCallback onRefresh;

  const HistoryTab({super.key, required this.onRefresh});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final workoutDate = DateTime(date.year, date.month, date.day);

    if (workoutDate == today) {
      return 'Сегодня, ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else if (workoutDate == yesterday) {
      return 'Вчера, ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else {
      return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (workoutHistory.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'История тренировок пуста',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Завершите день на вкладке "Тренировка", чтобы сохранить результат',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: workoutHistory.length,
      itemBuilder: (context, index) {
        final item = workoutHistory[index];
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            key: Key('history_$index'),
            leading: CircleAvatar(
              backgroundColor: Colors.teal.withValues(alpha: 0.2),
              child: Text(
                item.exercisesCount.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
            title: Text(
              _formatDate(item.date),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_fire_department, size: 16, color: Colors.orange),
                  const SizedBox(width: 4),
                  Text(
                    '${item.totalCalories} ккал',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.fitness_center, size: 16, color: Colors.teal),
                  const SizedBox(width: 4),
                  Text(
                    '${item.exercisesCount} упр.',
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            children: [
              const Divider(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Выполненные упражнения:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...item.exercises.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Text(e.emoji, style: const TextStyle(fontSize: 20)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${e.sets}×${e.reps} | ${e.calories} ккал',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==============================
// ВКЛАДКА 4: НАСТРОЙКИ
// ==============================

class SettingsTab extends StatefulWidget {
  final VoidCallback onRefresh;

  const SettingsTab({super.key, required this.onRefresh});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  bool _notifications = true;
  bool _sound = false;
  bool _vibration = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Настройки',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Уведомления'),
                  subtitle: const Text('Напоминания о тренировке'),
                  secondary: const Icon(Icons.notifications),
                  value: _notifications,
                  onChanged: (val) {
                    setState(() {
                      _notifications = val;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Звук'),
                  subtitle: const Text('Звуковые эффекты'),
                  secondary: const Icon(Icons.volume_up),
                  value: _sound,
                  onChanged: (val) {
                    setState(() {
                      _sound = val;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Вибрация'),
                  subtitle: const Text('При выполнении упражнения'),
                  secondary: const Icon(Icons.vibration),
                  value: _vibration,
                  onChanged: (val) {
                    setState(() {
                      _vibration = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.local_fire_department, color: Colors.orange),
                      const SizedBox(width: 8),
                      const Text(
                        'Цель по калориям',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '$calorieGoal ккал',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Slider(
                    value: calorieGoal.toDouble(),
                    min: 100,
                    max: 800,
                    divisions: 14,
                    label: '$calorieGoal ккал',
                    onChanged: (val) {
                      setState(() {
                        calorieGoal = val.toInt();
                      });
                      widget.onRefresh();
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('100 ккал',
                          style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                      Text('800 ккал',
                          style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('О приложении'),
                  subtitle: const Text('FitDay v1.0 — Лабораторная работа №3'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.delete_outline, color: Colors.red),
                  title: const Text(
                    'Сбросить тренировку',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Подтверждение'),
                        content: const Text('Сбросить все отметки выполнения?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Отмена'),
                          ),
                          FilledButton(
                            onPressed: () {
                              setState(() {
                                for (int i = 0; i < todayWorkout.length; i++) {
                                  todayWorkout[i] = todayWorkout[i].copyWith(isDone: false);
                                }
                              });
                              widget.onRefresh();
                              Navigator.pop(context);
                            },
                            child: const Text('Сбросить'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}