import 'package:flutter/material.dart';

/// Multi-select generic dropdown
class CustomMultipleDropdown<T> extends StatefulWidget {
  final String label;
  final List<T> items;
  final List<T> selectedItems;
  final ValueChanged<List<T>> onChanged;
  final String Function(T) itemLabel;
  final bool Function(T, T)? compareItems;

  const CustomMultipleDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.selectedItems,
    required this.onChanged,
    required this.itemLabel,
    this.compareItems,
  });

  @override
  State<CustomMultipleDropdown<T>> createState() =>
      _MultiSelectGenericDropdownState<T>();
}

class _MultiSelectGenericDropdownState<T>
    extends State<CustomMultipleDropdown<T>> {
  bool _isSelected(T item) {
    return widget.selectedItems.any(
      (selected) => _compareItems(item, selected),
    );
  }

  bool _compareItems(T a, T b) {
    if (widget.compareItems != null) {
      return widget.compareItems!(a, b);
    }
    return a == b;
  }

  void _showMultiSelectDialog() {
    final tempSelected = List<T>.from(widget.selectedItems);

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(widget.label),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final item = widget.items[index];
                final isSelected = tempSelected.any(
                  (selected) => _compareItems(item, selected),
                );

                return CheckboxListTile(
                  title: Text(widget.itemLabel(item)),
                  value: isSelected,
                  onChanged: (checked) {
                    setDialogState(() {
                      if (checked == true) {
                        tempSelected.add(item);
                      } else {
                        tempSelected.removeWhere(
                          (selected) => _compareItems(item, selected),
                        );
                      }
                    });
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                widget.onChanged(tempSelected);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  String _getDisplayText() {
    if (widget.selectedItems.isEmpty) return 'None selected';
    return widget.selectedItems
        .map((item) => widget.itemLabel(item))
        .join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        InkWell(
          onTap: _showMultiSelectDialog,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(_getDisplayText())),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
