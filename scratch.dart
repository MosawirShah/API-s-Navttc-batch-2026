void main() {
  perfromTasks();
}

perfromTasks() async {
  task1();
  String task2Result = await task2();
  task3(task2Result);
}

task1() {
  String result = 'task-1 data';
  print("Task-1 completed");
}

Future<String> task2() async {
  Duration fourSeconds = Duration(seconds: 4);

  // sleep(fourSeconds);
  String? result;
  await Future.delayed(fourSeconds, () {
    result = 'task-2 data';
    print("Task-2 completed");
  });
  return result!;
}

task3(String task2Result) {
  String result = 'task-3 data';
  print("Task-3 completed with $task2Result");
}
