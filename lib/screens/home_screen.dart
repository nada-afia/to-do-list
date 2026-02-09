import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/task.dart';
import 'add_task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  List<String> categories = [
    'Work',
    'Study',
    'Personal',
  ];
  Map<String, String> categoryImages = {
    'Work': 'assets/icons/work.png',
    'Study': 'assets/icons/book.png',
    'Personal': 'assets/icons/personal.png',
  };

  @override
  Widget build(BuildContext context) {
    double todayProgress = calculateTodayProgress(tasks);

    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (_) => AddTaskSheet(
                onAdd: addTask,
              ),
            );
          },
          backgroundColor: Colors.purple,
          child:  Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: SizedBox(
            height: 65,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(icon: const Icon(Icons.home), onPressed: () {}),
                IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {
        },),
                const SizedBox(width: 40),
                IconButton(icon: const Icon(Icons.insert_drive_file), onPressed: () {}),
                IconButton(icon: const Icon(Icons.person), onPressed: () {}),
              ],
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text( tasks.isEmpty
                            ? "No tasks for today!"
                            :tasks.every((t) => t.isDone)
                            ? "🎉 All tasks completed!"
                            : "Your today's task\nalmost done!",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text(
                            "View Task",
                            style: TextStyle(color: Colors.purple),
                          ),
                        ),
                      ],
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 60.w,
                          height: 60.h,
                          child: CircularProgressIndicator(
                            value: todayProgress,
                            color: Colors.white,
                            backgroundColor: Colors.white.withOpacity(0.3),
                            strokeWidth: 6,
                          ),
                        ),
                        Text("${(todayProgress * 100).toStringAsFixed(0)}%",
                            style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h,),
              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: Image.asset(
                          categoryImages[task.category] ?? 'assets/icons/work.png',
                          width: 32,
                          height: 32,
                        ),
                        title: Text(task.title),
                        subtitle: Text(
                          task.date.toString().split(' ')[0],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: task.isDone,
                              onChanged: (value) {
                                toggleTask(task);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteTask(task),
                            ),
                          ],
                        ),
                      ),
                    );

                  },
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  void addTask(String title, DateTime date, String category) {
    setState(() {
      tasks.add(
        Task(
          title: title,
          date: date,
          category: category,
          description: '',
          isDone: false,
        ),
      );
    });
  }
  void deleteTask(Task task) {
    setState(() {
      tasks.remove(task);
    });
  }

  double calculateTodayProgress(List<Task> tasks) {
    if (tasks.isEmpty) return 0;
    int doneCount = tasks.where((t) => t.isDone == true).length;
    return doneCount / tasks.length;
  }
  void toggleTask(Task task) {
    setState(() {
      task.isDone = !task.isDone;
    });
  }
  }


