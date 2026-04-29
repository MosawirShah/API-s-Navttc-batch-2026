import 'dart:io';

void main() {
  perfromTasks();
}

perfromTasks() {
  task1();
  task2();
  task3();
}

task1() {
  String result = 'task-1 data';
  print("Task-1 completed");
}

task2() {
  Duration fourSeconds = Duration(seconds: 4);

  sleep(fourSeconds);
  String result = 'task-2 data';
  print("Task-2 completed");
}

task3() {
  String result = 'task-3 data';
  print("Task-3 completed");
}
