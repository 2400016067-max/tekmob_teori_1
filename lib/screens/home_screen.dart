import 'package:flutter/material.dart';
import '../models/task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _activeFilter = 'Semua';
  
  // Controller untuk fitur Search
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Tugas Basis Data',
      description: 'Mengerjakan ERD untuk sistem perpustakaan',
      deadline: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.high,
    ),
    Task(
      id: '2',
      title: 'Proyek Flutter',
      description: 'Menyelesaikan UI Home Screen',
      deadline: DateTime.now().add(const Duration(hours: 5)),
      isCompleted: true,
      priority: TaskPriority.medium,
    ),
  ];

  // --- LOGIKA UTAMA: PIPA PENYARINGAN & PENGURUTAN ---
  List<Task> get _filteredTasks {
    // 1. Salin data dan Urutkan (Sorting) berdasarkan deadline terdekat
    List<Task> sortedList = List.from(_tasks);
    sortedList.sort((a, b) => a.deadline.compareTo(b.deadline));

    // 2. Filter berdasarkan Status (Chip)
    if (_activeFilter == 'Sudah Selesai') {
      sortedList = sortedList.where((task) => task.isCompleted).toList();
    } else if (_activeFilter == 'Belum Selesai') {
      sortedList = sortedList.where((task) => !task.isCompleted).toList();
    }

    // 3. Filter berdasarkan Pencarian (Search)
    if (_searchQuery.isNotEmpty) {
      sortedList = sortedList.where((task) {
        final titleMatch = task.title.toLowerCase().contains(_searchQuery.toLowerCase());
        final descMatch = task.description.toLowerCase().contains(_searchQuery.toLowerCase());
        return titleMatch || descMatch;
      }).toList();
    }

    return sortedList;
  }

  @override
  void dispose() {
    _searchController.dispose(); // Best practice SI: cegah memory leak
    super.dispose();
  }

  void _navigateToAddTask() async {
    final result = await Navigator.pushNamed(context, '/add-task');
    if (result != null && result is Task) {
      setState(() {
        _tasks.add(result);
      });
    }
  }

  void _navigateToDetail(Task task) async {
    final result = await Navigator.pushNamed(context, '/detail-task', arguments: task);
    if (result == 'delete') {
      setState(() {
        _tasks.removeWhere((element) => element.id == task.id);
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(), // KOMPONEN BARU
            _buildFilterBar(),
            Expanded(
              child: _filteredTasks.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredTasks.length,
                      itemBuilder: (context, index) {
                        return _buildTaskCard(_filteredTasks[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddTask,
        label: const Text('Tambah Tugas'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  // --- WIDGET UPGRADE ---

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: 'Cari tugas kuliah Imam...',
          prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
          suffixIcon: _searchQuery.isNotEmpty 
              ? IconButton(
                  icon: const Icon(Icons.clear), 
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = "");
                  }) 
              : null,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.1),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Imam Faqih Masduqi',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                  ),
                  Text(
                    'NIM: 2400016067',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700], letterSpacing: 1.2),
                  ),
                ],
              ),
              const CircleAvatar(backgroundColor: Colors.blueAccent, child: Icon(Icons.person, color: Colors.white))
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            'Halo Imam,\njangan lupa mengerjakan tugasnya yaa.',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: ['Semua', 'Belum Selesai', 'Sudah Selesai'].map((filter) {
          bool isSelected = _activeFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(filter),
              selected: isSelected,
              selectedColor: Colors.blueAccent,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.blueAccent),
              onSelected: (bool selected) {
                setState(() => _activeFilter = filter);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    Color priorityColor;
    String priorityText;
    switch (task.priority) {
      case TaskPriority.high: priorityColor = Colors.red; priorityText = 'PENTING'; break;
      case TaskPriority.medium: priorityColor = Colors.orange; priorityText = 'NORMAL'; break;
      case TaskPriority.low: priorityColor = Colors.green; priorityText = 'SANTAI'; break;
    }

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: priorityColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
              child: Text(priorityText, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: priorityColor)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                task.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                  color: task.isCompleted ? Colors.grey : Colors.black87,
                ),
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(task.description, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 14, color: _isOverdue(task.deadline) ? Colors.red : Colors.blueGrey),
                const SizedBox(width: 4),
                Text(
                  '${task.deadline.day}/${task.deadline.month} - ${task.deadline.hour}:${task.deadline.minute.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    fontSize: 11, 
                    fontWeight: FontWeight.bold,
                    color: _isOverdue(task.deadline) ? Colors.red : Colors.black54
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Icon(task.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked, color: task.isCompleted ? Colors.green : Colors.grey),
        onTap: () => _navigateToDetail(task),
      ),
    );
  }

  bool _isOverdue(DateTime date) => date.isBefore(DateTime.now()) && !_activeFilter.contains('Selesai');

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 60, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(_searchQuery.isEmpty ? 'Kategori Kosong' : 'Tugas "$_searchQuery" tidak ditemukan', style: TextStyle(color: Colors.grey[500])),
        ],
      ),
    );
  }
}