import 'package:flutter/material.dart';

void deleteItem<T>({
  required BuildContext context,
  required List<T> list,
  required T item,
  required VoidCallback onUndo,
}) {
  int index = list.indexOf(item);
  list.remove(item);
  onUndo();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text("Item Deleted"),
      duration: const Duration(seconds: 3),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () {
          list.insert(index, item);
          onUndo(); // triggers setState in the caller
        },
      ),
    ),
  );
}
