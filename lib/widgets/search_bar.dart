import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_simple_note_app/providers/note_providers.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: TextField(
        onChanged: (value) {
          context.read<NoteViewmodel>().searchNotes(value);
        },

        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),

        decoration: InputDecoration(
          hintText: "Tìm kiếm ghi chú...",
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 15,
          ),

          prefixIcon: Icon(
            Icons.search_rounded,
            color: Colors.grey.shade600,
            size: 28,
          ),

          suffixIcon: Icon(
            Icons.tune_rounded,
            color: Colors.grey.shade400,
          ),

          border: InputBorder.none,

          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
          ),
        ),
      ),
    );
  }
}