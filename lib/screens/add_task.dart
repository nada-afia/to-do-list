import 'package:flutter/material.dart';

import '../models/category.dart';

class AddTaskSheet extends StatefulWidget {
  final Function(String, DateTime, String) onAdd;
  const AddTaskSheet({super.key, required this.onAdd});
  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final TextEditingController controller = TextEditingController();
  DateTime? selectedDate;
  String selectedCategory = 'Work';

  List<Category> categories = [
    Category(title: 'Work', image: 'assets/icons/work.png'),
    Category(title: 'Study', image: 'assets/icons/book.png'),
    Category(title: 'Personal', image: 'assets/icons/personal.png'),
  ];



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Task title',
            ),
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              Text(
                selectedDate == null
                    ? 'Choose date'
                    : selectedDate!.toString().split(' ')[0],
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setState(() => selectedDate = picked);
                  }
                },
              )
            ],
          ),
          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Category',
            ),
            items: categories.map(
                  (cat) => DropdownMenuItem<String>(
                value: cat.title,
                child: Row(
                  children: [
                    Image.asset(
                      cat.image,
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(cat.title),
                  ],
                ),
              ),
            ).toList(),
            onChanged: (value) {
              setState(() {
                selectedCategory = value!;
              });
            },
          ),


          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              if (controller.text.isEmpty || selectedDate == null) return;
              widget.onAdd(
                controller.text,
                selectedDate!,
                selectedCategory,
              );
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
