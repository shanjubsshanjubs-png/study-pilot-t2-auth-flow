import '../models/student_summary.dart';
import '../models/task_item.dart';

/// Temporary hard-coded data. In T3 this moves into state management,
/// and in T4 it comes from a REST API.
const List<TaskItem> sampleTasks = [
  TaskItem(
    id: '1',
    title: 'Data Structures assignment',
    subject: 'Data Structures',
    due: 'Today, 6:00 PM',
    priority: TaskPriority.high,
    notes: 'Implement a stack and a queue using linked lists.',
  ),
  TaskItem(
    id: '2',
    title: 'Internship T1 submission',
    subject: 'Internship',
    due: 'Tomorrow, 10:00 AM',
    priority: TaskPriority.high,
    notes: 'Push code to GitHub, add screenshots to Drive, post on LinkedIn.',
  ),
  TaskItem(
    id: '3',
    title: 'Revise DBMS unit 3',
    subject: 'DBMS',
    due: 'Friday',
    priority: TaskPriority.medium,
    notes: 'Normalization and transaction management.',
  ),
  TaskItem(
    id: '4',
    title: 'Read ML paper summary',
    subject: 'Machine Learning',
    due: 'Next week',
    priority: TaskPriority.low,
  ),
];

/// Sample students shown on the mentor dashboard.
const List<StudentSummary> sampleStudents = [
  StudentSummary(name: 'Arun Kumar', completed: 9, total: 12),
  StudentSummary(name: 'Meena Raj', completed: 6, total: 10),
  StudentSummary(name: 'Karthik S', completed: 3, total: 9),
  StudentSummary(name: 'Divya R', completed: 8, total: 8),
];
