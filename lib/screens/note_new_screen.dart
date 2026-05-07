import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter_simple_note_app/app_colors.dart';
import 'package:flutter_simple_note_app/providers/note_providers.dart';

class NoteNewScreen extends StatefulWidget {
  const NoteNewScreen({super.key});

  @override
  State<NoteNewScreen> createState() =>
      _NoteNewScreenState();
}

class _NoteNewScreenState
    extends State<NoteNewScreen> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _contentCtrl;

  final DateTime _createdDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _titleCtrl = TextEditingController();
    _contentCtrl = TextEditingController();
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

    final success = await vm.createNotes(
      _titleCtrl.text.trim(),
      _contentCtrl.text.trim(),
      _createdDate,
      DateTime.now(),
    );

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
              ? "Đã tạo ghi chú mới"
              : vm.errorMessage ??
                  "Tạo ghi chú thất bại",
        ),
      ),
    );

    if (success) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat(
      "dd MMM yyyy • HH:mm",
      "vi_VN",
    ).format(_createdDate);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      floatingActionButton:
          FloatingActionButton.extended(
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

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),

                      borderRadius:
                          BorderRadius.circular(16),
                    ),

                    child: const Text(
                      "New Note",

                      style: TextStyle(
                        color: Color(0xFF5B67F1),
                        fontWeight: FontWeight.bold,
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
                      "Tạo lúc: $formattedDate",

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

                    expands: true,
                    maxLines: null,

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