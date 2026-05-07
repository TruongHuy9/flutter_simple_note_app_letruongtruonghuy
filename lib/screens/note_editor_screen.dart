import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter_simple_note_app/app_colors.dart';
import 'package:flutter_simple_note_app/models/note.dart';
import 'package:flutter_simple_note_app/providers/note_providers.dart';

class NoteEditorScreen extends StatefulWidget {
  final NoteModel note;

  const NoteEditorScreen({
    super.key,
    required this.note,
  });

  @override
  State<NoteEditorScreen> createState() =>
      _NoteEditorScreenState();
}

class _NoteEditorScreenState
    extends State<NoteEditorScreen> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _contentCtrl;

  @override
  void initState() {
    super.initState();

    _titleCtrl =
        TextEditingController(text: widget.note.title);

    _contentCtrl =
        TextEditingController(text: widget.note.content);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    final vm = context.read<NoteViewmodel>();

    FocusScope.of(context).unfocus();

    final updatedNote = NoteModel(
      id: widget.note.id,
      title: _titleCtrl.text.trim(),
      content: _contentCtrl.text.trim(),
      createdAt: widget.note.createdAt,
      updatedAt: DateTime.now(),
    );

    final success = await vm.updateNote(updatedNote);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        backgroundColor:
            success ? Colors.green : Colors.red,

        content: Text(
          success
              ? "Đã cập nhật ghi chú"
              : "Cập nhật thất bại",
        ),
      ),
    );

    if (success) Navigator.pop(context, true);
  }

  Future<void> _deleteNote() async {
    final vm = context.read<NoteViewmodel>();

    final confirm = await showModalBottomSheet<bool>(
      context: context,

      backgroundColor: Colors.transparent,

      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),

          decoration: const BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.vertical(
              top: Radius.circular(30),
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Container(
                width: 60,
                height: 6,

                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: AppColors.danger.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.danger,
                  size: 40,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Xóa ghi chú?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                "Hành động này không thể hoàn tác.",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 16,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                        ),
                      ),

                      onPressed: () {
                        Navigator.pop(context, false);
                      },

                      child: const Text("Hủy"),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,

                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 16,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                        ),
                      ),

                      onPressed: () {
                        Navigator.pop(context, true);
                      },

                      child: const Text(
                        "Xóa",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );

    if (confirm != true) return;

    final success =
        await vm.deleteNote(widget.note.id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,

        margin: const EdgeInsets.all(20),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        backgroundColor:
            success ? AppColors.success : AppColors.danger,

        content: Text(
          success
              ? "Đã xóa ghi chú"
              : "Xóa thất bại",
        ),
      ),
    );

    if (success) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final formattedCreated =
        DateFormat(
      "dd MMM yyyy • HH:mm",
      "vi_VN",
    ).format(widget.note.createdAt);

    final formattedUpdated =
        DateFormat(
      "dd MMM yyyy • HH:mm",
      "vi_VN",
    ).format(widget.note.updatedAt);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      floatingActionButton: FloatingActionButton.extended(
        elevation: 8,

        backgroundColor: const Color(0xFF5B67F1),

        onPressed: _saveNote,

        icon: const Icon(
          Icons.save_rounded,
          color: Colors.white,
        ),

        label: const Text(
          "Lưu",

          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              /// TOP BAR
              Row(
                children: [
                  InkWell(
                    borderRadius:
                        BorderRadius.circular(16),

                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(16),

                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadow,

                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 20,
                      ),
                    ),
                  ),

                  const Spacer(),

                  InkWell(
                    borderRadius:
                        BorderRadius.circular(16),

                    onTap: _deleteNote,

                    child: Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: AppColors.danger.withOpacity(0.08),

                        borderRadius:
                            BorderRadius.circular(16),
                      ),

                      child: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.danger,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// TITLE
              TextField(
                controller: _titleCtrl,

                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),

                decoration: const InputDecoration(
                  hintText: "Tiêu đề ghi chú",
                  border: InputBorder.none,
                ),
              ),

              const SizedBox(height: 8),

              /// DATE
              Row(
                children: [
                  Icon(
                    Icons.schedule_rounded,
                    size: 16,
                    color: Colors.grey.shade500,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      "Tạo: $formattedCreated\nCập nhật: $formattedUpdated",

                      style: TextStyle(
                        color: Colors.grey.shade600,
                        height: 1.5,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// CONTENT
              Expanded(
                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(28),

                    boxShadow: [
                      BoxShadow(
                        color:
                            AppColors.shadow,

                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: TextField(
                    controller: _contentCtrl,

                    maxLines: null,
                    expands: true,

                    textAlignVertical:
                        TextAlignVertical.top,

                    style: TextStyle(
                      fontSize: 17,
                      height: 1.8,
                      color: Colors.grey.shade800,
                    ),

                    decoration: InputDecoration(
                      hintText:
                          "Bắt đầu viết ghi chú của bạn...",

                      hintStyle: TextStyle(
                        color: Colors.grey.shade400,
                      ),

                      border: InputBorder.none,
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