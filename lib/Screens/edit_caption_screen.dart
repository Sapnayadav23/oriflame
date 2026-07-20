import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Full-screen caption editor.
///
/// Flow from the Figma annotations:
///  1. Tapping the caption on the feed opens this page (read view).
///  2. Tapping the caption again focuses the field and opens the keyboard.
///  3. The "Save" button only becomes enabled once the text actually changes.
class EditCaptionScreen extends StatefulWidget {
  final String initialCaption;

  const EditCaptionScreen({super.key, required this.initialCaption});

  @override
  State<EditCaptionScreen> createState() => _EditCaptionScreenState();
}

class _EditCaptionScreenState extends State<EditCaptionScreen> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _hasChanged = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCaption);
    _focusNode = FocusNode();
    _controller.addListener(() {
      final changed = _controller.text != widget.initialCaption;
      if (changed != _hasChanged) {
        setState(() => _hasChanged = changed);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _save() {
    Navigator.of(context).pop(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Edit Caption',
            style: TextStyle(color: AppColors.textDark, fontSize: 16, fontWeight: FontWeight.bold, )),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: GestureDetector(
                onTap: _hasChanged ? _save : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: _hasChanged
                        ? AppColors.primaryGreen
                        : AppColors.divider,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      color: _hasChanged ? Colors.white : AppColors.textGrey,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    child: const Text('Save'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      // Tapping anywhere on the caption text focuses the field + shows
      // the keyboard, per "When the user clicks on the caption again,
      // open keyboard to edit the caption".
      body: GestureDetector(
        onTap: () => _focusNode.requestFocus(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            maxLines: null,
            style: const TextStyle(fontSize: 14, height: 1.5),
            decoration: const InputDecoration(border: InputBorder.none),
          ),
        ),
      ),
    );
  }
}
