import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:flutter_simple_note_app/models/note.dart';
import 'package:flutter_simple_note_app/providers/note_providers.dart';
import 'package:flutter_simple_note_app/screens/note_editor_screen.dart';
import 'package:flutter_simple_note_app/widgets/note_card.dart';

class NotesList extends StatelessWidget {
  final List<NoteModel> notes;

  const NotesList({
    super.key,
    required this.notes,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NoteViewmodel>();

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 120),
      itemCount: notes.length,

      itemBuilder: (context, index) {
        final note = notes[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 18),

          child: Dismissible(
            key: ValueKey(note.id),

            direction: DismissDirection.endToStart,

            background: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFF6B6B),
                    Color(0xFFFF3B3B),
                  ],
                ),

                borderRadius: BorderRadius.circular(24),
              ),

              alignment: Alignment.centerRight,

              padding: const EdgeInsets.only(right: 28),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.delete_rounded,
                    color: Colors.white,
                    size: 32,
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Delete",

                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            confirmDismiss: (direction) async {
              final confirm = await showDialog<bool>(
                context: context,

                builder: (context) {
                  return Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Container(
                            padding: const EdgeInsets.all(18),

                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.delete_outline_rounded,
                              color: Colors.red,
                              size: 40,
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            "Xóa ghi chú?",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            "Bạn có chắc muốn xóa ghi chú này không?",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 28),

                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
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
                    ),
                  );
                },
              );

              if (confirm != true) return false;

              final success = await vm.deleteNote(note.id);

              if (!context.mounted) return false;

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
                        ? "Đã xóa ghi chú"
                        : "Xóa thất bại",
                  ),
                ),
              );

              return success;
            },

            child: Material(
              color: Colors.transparent,

              child: InkWell(
                borderRadius: BorderRadius.circular(24),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NoteEditorScreen(
                        note: note,
                      ),
                    ),
                  );
                },

                child: Hero(
                  tag: "note_${note.id}",

                  child: NoteItem(
                    title: note.title,
                    content: note.content,
                    date: DateFormat(
                      "dd MMM yyyy",
                      "vi_VN",
                    ).format(note.createdAt),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}