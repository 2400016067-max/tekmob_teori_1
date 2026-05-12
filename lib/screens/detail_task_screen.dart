import 'package:flutter/material.dart';
import '../models/task_model.dart';

class DetailTaskScreen extends StatefulWidget {
  const DetailTaskScreen({super.key});

  @override
  State<DetailTaskScreen> createState() => _DetailTaskScreenState();
}

class _DetailTaskScreenState extends State<DetailTaskScreen> {
  @override
  Widget build(BuildContext context) {
    // Menangkap data task yang dikirim via Navigator
    final task = ModalRoute.of(context)!.settings.arguments as Task;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detail Tugas', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row untuk Badge Status dan Badge Prioritas
            Row(
              children: [
                _buildStatusBadge(task.isCompleted),
                const SizedBox(width: 10),
                _buildPriorityBadge(task.priority), // Fitur baru: Badge Prioritas
              ],
            ),
            const SizedBox(height: 24),
            
            // Judul Tugas
            Text(
              task.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            
            // Info Deadline dengan Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today_rounded, size: 20, color: Colors.blueAccent),
                  const SizedBox(width: 12),
                  Text(
                    'Batas Waktu: ${task.deadline.day}/${task.deadline.month}/${task.deadline.year}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Section Deskripsi
            const Text(
              'Deskripsi Tugas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              task.description.isEmpty ? 'Tidak ada deskripsi tambahan untuk tugas ini.' : task.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 40),
            
            // Watermark Mahasiswa (Optional, untuk personalisasi)
            Center(
              child: Text(
                'Tugas milik: Imam Faqih Masduqi (2400016067)',
                style: TextStyle(fontSize: 12, color: Colors.grey[400], fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))
          ],
        ),
        child: ElevatedButton.icon(
          onPressed: () {
            setState(() {
              task.toggleStatus();
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(task.isCompleted ? 'Selamat! Tugas selesai.' : 'Status tugas dikembalikan ke Pending.'),
                backgroundColor: task.isCompleted ? Colors.green : Colors.orange,
              ),
            );
          },
          icon: Icon(task.isCompleted ? Icons.undo : Icons.check_circle_outline),
          label: Text(
            task.isCompleted ? 'Batalkan Status Selesai' : 'Tandai Sudah Selesai',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: task.isCompleted ? Colors.orange : Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
        ),
      ),
    );
  }

  // Helper untuk Badge Status (Selesai/Pending)
  Widget _buildStatusBadge(bool isCompleted) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isCompleted ? 'SELESAI' : 'PENDING',
        style: TextStyle(
          color: isCompleted ? Colors.green : Colors.red,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // Helper untuk Badge Prioritas (Read-Only)
  Widget _buildPriorityBadge(TaskPriority priority) {
    Color color;
    String label;

    switch (priority) {
      case TaskPriority.high:
        color = Colors.purple;
        label = 'PENTING';
        break;
      case TaskPriority.medium:
        color = Colors.blue;
        label = 'NORMAL';
        break;
      case TaskPriority.low:
        color = Colors.teal;
        label = 'SANTAI';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Hapus Tugas?'),
        content: const Text('Apakah kamu yakin? Data Imam Faqih Masduqi akan berkurang satu jika ini dihapus.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context, 'delete');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
            child: const Text('Ya, Hapus'),
          ),
        ],
      ),
    );
  }
}