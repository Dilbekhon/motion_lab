import 'package:flutter/material.dart';

class AnimatedListDemo extends StatefulWidget {
  const AnimatedListDemo({super.key});

  @override
  State<AnimatedListDemo> createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final _listKey = GlobalKey<AnimatedListState>();
  final _gridKey = GlobalKey<AnimatedGridState>();
  final _input = TextEditingController();

  final _items = <String>['Item 1', 'Item 2', 'Item 3'];

  int _next = 4;
  bool _clearing = false;
  bool _grid = false;

  static const duration = Duration(milliseconds: 300);

  void _add([String? name]) {
    if (_clearing) return;

    final value = name?.trim() ?? '';

    setState(() {
      _items.insert(0, value.isEmpty ? 'Item ${_next++}' : value);
    });

    if (_grid) {
      _gridKey.currentState!.insertItem(0, duration: duration);
    } else {
      _listKey.currentState!.insertItem(0, duration: duration);
    }

    _input.clear();
  }

  void _remove(int index) {
    if (index < 0 || index >= _items.length) return;

    final removed = _items[index];

    setState(() {
      _items.removeAt(index);
    });

    Widget builder(BuildContext context, Animation<double> animation) {
      return _buildItem(removed, animation, removing: true);
    }

    if (_grid) {
      _gridKey.currentState!.removeItem(index, builder, duration: duration);
    } else {
      _listKey.currentState!.removeItem(index, builder, duration: duration);
    }
  }

  Future<void> _clearAll() async {
    setState(() => _clearing = true);

    while (mounted && _items.isNotEmpty) {
      _remove(_items.length - 1);

      await Future<void>.delayed(const Duration(milliseconds: 80));
    }

    if (mounted) {
      setState(() => _clearing = false);
    }
  }

  Widget _buildItem(
    String item,
    Animation<double> animation, {
    bool removing = false,
    int? index,
  }) {
    final row = Card(
      margin: const EdgeInsets.all(6),
      child: ListTile(
        title: Text(item),
        trailing: removing
            ? null
            : IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.close),
                onPressed: _clearing ? null : () => _remove(index!),
              ),
      ),
    );

    if (removing) {
      return SizeTransition(
        sizeFactor: animation,
        child: FadeTransition(opacity: animation, child: row),
      );
    }

    return SlideTransition(
      position: animation.drive(
        Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero),
      ),
      child: row,
    );
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('10 · Animated list'),
        actions: [
          IconButton(
            tooltip: 'Switch list or grid',
            onPressed: _clearing ? null : () => setState(() => _grid = !_grid),
            icon: Icon(_grid ? Icons.list : Icons.grid_view),
          ),
          TextButton(
            onPressed: _clearing || _items.isEmpty ? null : _clearAll,
            child: const Text('Clear all'),
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Shopping list', style: TextStyle(fontSize: 24)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    decoration: const InputDecoration(
                      hintText: 'Add an item...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: _add,
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: _clearing ? null : () => _add(_input.text),
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                if (_grid)
                  AnimatedGrid(
                    key: _gridKey,
                    initialItemCount: _items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 2.5,
                        ),
                    itemBuilder: (context, index, animation) {
                      return _buildItem(_items[index], animation, index: index);
                    },
                  )
                else
                  AnimatedList(
                    key: _listKey,
                    initialItemCount: _items.length,
                    itemBuilder: (context, index, animation) {
                      return _buildItem(_items[index], animation, index: index);
                    },
                  ),
                if (_items.isEmpty)
                  const IgnorePointer(
                    child: Center(child: Text('Your shopping list is empty')),
                  ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('${_items.length} items'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _clearing ? null : () => _add(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
