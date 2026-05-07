import 'package:flutter/material.dart';
import 'package:flutter_simple_note_app/providers/note_providers.dart';
import 'package:intl/intl.dart';
import 'package:flutter_simple_note_app/widgets/notes_list.dart';
import 'package:flutter_simple_note_app/widgets/search_bar.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NoteViewmodel>().loadNotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NoteViewmodel>();
    final notes = vm.notes;

    final formattedDate =
        DateFormat("EEEE, dd MMMM", "vi_VN").format(DateTime.now());

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      floatingActionButton: FloatingActionButton(
        elevation: 8,
        backgroundColor: const Color(0xFF5B67F1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        onPressed: () async {
          await Navigator.pushNamed(context, "/newNote");
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),

      body: SafeArea(
        child: vm.isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : vm.errorMessage != null
                ? Center(
                    child: Text(
                      "Lỗi: ${vm.errorMessage}",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// HEADER
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF5B67F1),
                                Color(0xFF7C4DFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    "My Notes",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Quản lý ghi chú của bạn",
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),

                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius:
                                      BorderRadius.circular(18),
                                ),
                                child: const Icon(
                                  Icons.sticky_note_2_rounded,
                                  color: Colors.white,
                                  size: 34,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// DATE
                        Text(
                          formattedDate,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// SEARCH
                        const SearchBarWidget(),

                        const SizedBox(height: 24),

                        /// TITLE
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Ghi chú gần đây",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8ECFF),
                                borderRadius:
                                    BorderRadius.circular(14),
                              ),
                              child: Text(
                                "${notes.length} notes",
                                style: const TextStyle(
                                  color: Color(0xFF5B67F1),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// NOTES
                        Expanded(
                          child: notes.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.note_alt_outlined,
                                        size: 90,
                                        color: Colors.grey.shade400,
                                      ),

                                      const SizedBox(height: 20),

                                      const Text(
                                        "Chưa có ghi chú nào",
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      Text(
                                        "Hãy tạo ghi chú đầu tiên của bạn",
                                        style: TextStyle(
                                          color:
                                              Colors.grey.shade600,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : NotesList(notes: notes),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}