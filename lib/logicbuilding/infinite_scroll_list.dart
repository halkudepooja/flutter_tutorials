import 'package:flutter/material.dart';

class InfiniteScrollList extends StatefulWidget {
  @override
  _InfiniteScrollListState createState() => _InfiniteScrollListState();
}

class _InfiniteScrollListState extends State<InfiniteScrollList> {
  List<int> _items = List.generate(20, (index) => index);
  final ScrollController _controller = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      if (_controller.position.pixels == _controller.position.maxScrollExtent) {
        _fetchMoreData();
      }
    });
  }

  Future<void> _fetchMoreData() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    await Future.delayed(Duration(seconds: 2)); // Simulate API delay
    List<int> newItems = List.generate(10, (index) => _items.length + index);

    setState(() {
      _items.addAll(newItems);
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: _controller,
      itemCount: _items.length + (_isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _items.length) {
          return Center(child: CircularProgressIndicator());
        }
        return ListTile(title: Text("Item ${_items[index]}"));
      },
    );
  }
}

// Usage in main
