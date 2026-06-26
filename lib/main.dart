import 'package:flutter/material.dart';

void main() {
  runApp(TaskApp());
}

class Task {
  String id;
  String title;
  String description;
  DateTime dueDate;
  String status;
  String? blockedBy;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    this.blockedBy,
  });
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];

  String searchText = "";
  String selectedStatus = "All";

  void addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void updateTask(Task updatedTask) {
    setState(() {
      int index = tasks.indexWhere((t) => t.id == updatedTask.id);
      tasks[index] = updatedTask;
    });
  }

  void deleteTask(Task task) {
    setState(() {
      tasks.remove(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = tasks.where((task) {
      final matchesSearch =
          task.title.toLowerCase().contains(searchText.toLowerCase());

      final matchesStatus =
          selectedStatus == "All" || task.status == selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Task Manager"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Search",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),
          DropdownButton<String>(
            value: selectedStatus,
            items: ["All", "To-Do", "In Progress", "Done"]
                .map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ))
                .toList(),
            onChanged: (val) {
              setState(() {
                selectedStatus = val!;
              });
            },
          ),
          Expanded(
            child: filteredTasks.isEmpty
                ? Center(child: Text("No Tasks Yet"))
                : ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];

                      final isBlocked = task.blockedBy != null &&
                          tasks.any((t) =>
                              t.id == task.blockedBy &&
                              t.status != "Done");

                      return Card(
                        color:
                            isBlocked ? Colors.grey[300] : Colors.white,
                        child: ListTile(
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.status == "Done"
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Text(
                            isBlocked
                                ? "BLOCKED | ${task.status}"
                                : task.status,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit,
                                    color: Colors.blue),
                                onPressed: () async {
                                  final updatedTask =
                                      await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          TaskFormScreen(
                                        key: UniqueKey(),
                                        tasks: tasks,
                                        existingTask: task,
                                      ),
                                    ),
                                  );

                                  if (updatedTask != null) {
                                    updateTask(updatedTask);
                                  }
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.delete,
                                    color: Colors.red),
                                onPressed: () {
                                  deleteTask(task);
                                },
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  TaskFormScreen(tasks: tasks),
            ),
          );

          if (newTask != null) {
            addTask(newTask);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class TaskFormScreen extends StatefulWidget {
  final List<Task> tasks;
  final Task? existingTask;

  const TaskFormScreen({super.key, required this.tasks, this.existingTask});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  // 🔥 Draft storage (static)
  static String draftTitle = "";
  static String draftDesc = "";

  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  String status = "To-Do";
  DateTime? selectedDate;
  String? blockedBy;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    if (widget.existingTask != null) {
      final t = widget.existingTask!;
      titleController.text = t.title;
      descController.text = t.description;
      status = t.status;
      selectedDate = t.dueDate;
      blockedBy = t.blockedBy;
    } else {
      // Load draft
      titleController.text = draftTitle;
      descController.text = draftDesc;
    }
  }

  void pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  void saveTask() async {
    if (titleController.text.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    await Future.delayed(Duration(seconds: 2));

    final task = Task(
      id: widget.existingTask?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text,
      description: descController.text,
      dueDate: selectedDate ?? DateTime.now(),
      status: status,
      blockedBy: blockedBy,
    );

    // Clear draft after save
    draftTitle = "";
    draftDesc = "";

    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingTask != null
            ? "Edit Task"
            : "Create Task"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration:
                    InputDecoration(labelText: "Title"),
                onChanged: (val) => draftTitle = val,
              ),
              SizedBox(height: 10),
              TextField(
                controller: descController,
                decoration:
                    InputDecoration(labelText: "Description"),
                onChanged: (val) => draftDesc = val,
              ),
              SizedBox(height: 10),

              Row(
                children: [
                  Text(selectedDate == null
                      ? "No Date"
                      : selectedDate.toString().split(' ')[0]),
                  Spacer(),
                  ElevatedButton(
                    onPressed: pickDate,
                    child: Text("Pick Date"),
                  ),
                ],
              ),

              SizedBox(height: 10),

              DropdownButton<String>(
                value: status,
                items: ["To-Do", "In Progress", "Done"]
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    status = val!;
                  });
                },
              ),

              SizedBox(height: 10),

              DropdownButton<String>(
                hint: Text("Blocked By (optional)"),
                value: blockedBy,
                items: widget.tasks
                    .map((task) => DropdownMenuItem(
                          value: task.id,
                          child: Text(task.title),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    blockedBy = val;
                  });
                },
              ),

              SizedBox(height: 20),

              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: isLoading ? null : saveTask,
                      child: Text("Save Task"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}