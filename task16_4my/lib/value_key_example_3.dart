import 'package:flutter/material.dart';

class ValueKeyExample3 extends StatefulWidget {
  const ValueKeyExample3({super.key});

  @override
  State<ValueKeyExample3> createState() => _ValueKeyExample3State();
}

class _ValueKeyExample3State extends State<ValueKeyExample3> {
  final List<String> _tasks = [
    'Review Flutter notes',
    'Finish the UI layout',
    'Practice Dart basics',
    'Check project structure',
    'Read about ValueKey',
    'Test the app',
    'Clean up the code',
    'Push changes to GitHub',
    'Prepare for the lesson',
    'Update the README',
    'Try a new widget',
    'Take a short break',
  ];

  final Set<String> _completedTasks = {};

  @override
  Widget build(BuildContext context) {
    final completedCount = _completedTasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MY WORKSPACE',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.8,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: const Color(0xFFE5E9E2),
              child: const Icon(
                Icons.person_outline,
                size: 19,
                color: Color(0xFF526B5A),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'A little progress\nevery day.',
                style: TextStyle(
                  color: Color(0xFF252923),
                  fontSize: 31,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your task list. Press and hold a card to move it.',
                style: TextStyle(
                  color: Color(0xFF85877F),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  const Text(
                    'TODAY',
                    style: TextStyle(
                      color: Color(0xFF777C72),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$completedCount of ${_tasks.length} done',
                    style: const TextStyle(
                      color: Color(0xFF526B5A),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: _tasks.isEmpty ? 0 : completedCount / _tasks.length,
                  minHeight: 5,
                  backgroundColor: const Color(0xFFE6E7E1),
                  color: const Color(0xFF78917C),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ReorderableListView.builder(
                  padding: const EdgeInsets.only(bottom: 12),
                  itemCount: _tasks.length,
                  buildDefaultDragHandles: false,
                  onReorder: (oldIndex, newIndex) {
                    setState(() {
                      if (newIndex > oldIndex) {
                        newIndex--;
                      }
                      final task = _tasks.removeAt(oldIndex);
                      _tasks.insert(newIndex, task);
                    });
                  },
                  itemBuilder: (context, index) {
                    final task = _tasks[index];
                    final isDone = _completedTasks.contains(task);

                    return Container(
                      key: ValueKey(task),
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFEFC),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xFFEAE9E2),
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.only(
                          left: 10,
                          right: 8,
                          top: 3,
                          bottom: 3,
                        ),
                        leading: Checkbox(
                          value: isDone,
                          activeColor: const Color(0xFF617B66),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          onChanged: (value) {
                            setState(() {
                              if (value == true) {
                                _completedTasks.add(task);
                              } else {
                                _completedTasks.remove(task);
                              }
                            });
                          },
                        ),
                        title: Text(
                          task,
                          style: TextStyle(
                            color: isDone
                                ? const Color(0xFF9B9D96)
                                : const Color(0xFF30352F),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            decoration: isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        subtitle: Text(
                          'TASK ${index + 1}'.padLeft(7, '0'),
                          style: const TextStyle(
                            color: Color(0xFFA3A49D),
                            fontSize: 9,
                            letterSpacing: 1.2,
                          ),
                        ),
                        trailing: ReorderableDragStartListener(
                          index: index,
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(
                              Icons.drag_indicator,
                              color: Color(0xFFB2B5AC),
                              size: 21,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 8, bottom: 5),
                child: Center(
                  child: Text(
                    'MADE TO KEEP THINGS SIMPLE',
                    style: TextStyle(
                      color: Color(0xFFB0B1AA),
                      fontSize: 9,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w600,
                    ),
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
