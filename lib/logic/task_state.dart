import 'package:equatable/equatable.dart';
import 'package:todo_list_app/data/task_model.dart';
import 'package:todo_list_app/logic/task_event.dart';

enum TaskStatus { initial, loading, success, failure }

class TaskState extends Equatable {
  final TaskStatus status;
  final List<Task> tasks;
  final TaskFilter filter;
  final SortCriteria sortCriteria;
  final String? errorMessage;

  const TaskState({
    this.status = TaskStatus.initial,
    this.tasks = const [],
    this.filter = TaskFilter.all,
    this.sortCriteria = SortCriteria.none,
    this.errorMessage,
  });

  List<Task> get filteredTasks {
    List<Task> filtered;
    switch (filter) {
      case TaskFilter.completed:
        filtered = tasks.where((task) => task.isCompleted).toList();
        break;
      case TaskFilter.pending:
        filtered = tasks.where((task) => !task.isCompleted).toList();
        break;
      case TaskFilter.all:
        filtered = List.from(tasks);
        break;
    }

    switch (sortCriteria) {
      case SortCriteria.priority:
        filtered.sort((a, b) => b.priority.index.compareTo(a.priority.index));
        break;
      case SortCriteria.dateAdded:
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case SortCriteria.timeTaken:
        filtered.sort((a, b) {
          if (a.isCompleted && b.isCompleted) {
            final aDuration = a.completedAt!.difference(a.createdAt);
            final bDuration = b.completedAt!.difference(b.createdAt);
            return aDuration.compareTo(bDuration);
          } else if (a.isCompleted) {
            return -1;
          } else if (b.isCompleted) {
            return 1;
          }
          return 0;
        });
        break;
      case SortCriteria.none:
        break;
    }
    return filtered;
  }

  TaskState copyWith({
    TaskStatus? status,
    List<Task>? tasks,
    TaskFilter? filter,
    SortCriteria? sortCriteria,
    String? errorMessage,
  }) {
    return TaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      sortCriteria: sortCriteria ?? this.sortCriteria,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    tasks,
    filter,
    sortCriteria,
    errorMessage,
  ];
}
