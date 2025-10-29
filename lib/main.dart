import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row/Column Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RowColumnManager(),
    );
  }
}

class RowColumnManager extends StatefulWidget {
  @override
  _RowColumnManagerState createState() => _RowColumnManagerState();
}

class _RowColumnManagerState extends State<RowColumnManager> {
  bool _showRows = true;

  List<Color> _items = [Colors.red, Colors.blue, Colors.green, Colors.orange];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Row/Column Manager'),
        actions: [
          IconButton(icon: Icon(Icons.add), onPressed: _addItem),
        ],
      ),
      body: Column(
        children: [
          LayoutToggleButtons(
            showRows: _showRows,
            onToggle: (bool showRows) {
              setState(() => _showRows = showRows);
            },
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(16.0),
              child: _showRows
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _buildItems(_removeItem),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _buildItems(_removeItem),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildItems(Function(int) onRemove) {
    return List.generate(_items.length, (index) {
      return Flexible(
        child: ItemCard(
          color: _items[index],
          index: index,
          onRemove: onRemove, 
        ),
      );
    });
  }

  // Add item
  void _addItem() {
    setState(() {
      final colors = [
        Colors.red,
        Colors.blue,
        Colors.green,
        Colors.orange,
        Colors.purple,
        Colors.teal,
        Colors.pink,
        Colors.indigo,
      ];
      _items.add(colors[_items.length % colors.length]);
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }
}


class LayoutToggleButtons extends StatelessWidget {
  final bool showRows;
  final Function(bool) onToggle;

  LayoutToggleButtons({required this.showRows, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: () => onToggle(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: showRows ? Colors.blue : Colors.grey,
            ),
            child: Text('Show Rows'),
          ),
          ElevatedButton(
            onPressed: () => onToggle(false),
            style: ElevatedButton.styleFrom(
              backgroundColor: !showRows ? Colors.blue : Colors.grey,
            ),
            child: Text('Show Columns'),
          ),
        ],
      ),
    );
  }
}


class ItemCard extends StatelessWidget {
  final Color color;
  final int index;
  final Function(int) onRemove;

  ItemCard({
    required this.color,
    required this.index,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4.0),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Center(
              child: Text(
                'Item ${index + 1}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.white),
              onPressed: () => onRemove(index), 
            ),
          ),
        ],
      ),
    );
  }
}
