// Definisi tingkat prioritas
enum TaskPriority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime deadline;
  final TaskPriority priority; // Tambahan Field baru
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority, // Wajib diisi saat membuat tugas
    this.isCompleted = false,
  });

  // Method untuk mengubah status
  void toggleStatus() {
    isCompleted = !isCompleted;
  }
}