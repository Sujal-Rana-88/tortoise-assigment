import 'package:flutter/material.dart';

class CatalogSearchField extends StatefulWidget {
  const CatalogSearchField({
    super.key,
    required this.controller,
  });

  final TextEditingController controller;

  @override
  State<CatalogSearchField> createState() => _CatalogSearchFieldState();
}

class _CatalogSearchFieldState extends State<CatalogSearchField> {
  late final FocusNode _focusNode = FocusNode();

  bool get _showChip => widget.controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  void _clear() {
    widget.controller.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black87, width: 1),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 20),
          const SizedBox(width: 10),
          if (_showChip) ...[
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6), // 🔹 small border radius
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              margin: const EdgeInsets.only(right: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.controller.text,
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: _clear,
                    child: const Icon(Icons.close, size: 16),
                  ),
                ],
              ),
            ),
          ] else ...[
            Expanded(
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                decoration: const InputDecoration(
                  isDense: true,
                  hintText: 'Search',
                  border: InputBorder.none,
                ),
                textInputAction: TextInputAction.search,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
