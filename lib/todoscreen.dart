import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todocontroller/todocontroller.dart';
import 'package:todocontroller/todomodel.dart';

class Todoscreens extends StatelessWidget {
  final TextEditingController taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();
    return Scaffold(
      body: Column(
        children: [
          Text(
            "Todo App",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: InputDecoration(border: InputBorder.none),
                  ),
                ),
                SizedBox(width: 30),
                IconButton(
                  onPressed: () {
                    if (taskController.text.trim().isNotEmpty) {
                      context.read<TaskProvider>().addTask(
                        taskController.text.trim(),
                      );
                      taskController.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Task add successfully")),
                      );
                    }
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: taskProvider.tasks.length,
              itemBuilder: (context, index) {
                final task = taskProvider.tasks[index];
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                  tileColor: Colors.green,
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isDone
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  leading: Checkbox(
                    checkColor: Colors.white,
                    activeColor: Colors.green,
                    value: task.isDone,
                    onChanged: (clickedone) {
                      context.read<TaskProvider>().toggletask(task);
                    },
                  ),
                  trailing: IconButton(
                    onPressed: () =>
                        context.read<TaskProvider>().deleteTask(task),
                    icon: Icon(Icons.delete, color: Colors.red),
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
