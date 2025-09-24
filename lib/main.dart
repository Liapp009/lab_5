import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 5',
      routes: {
        TenItemListScreen.route: (_) => const TenItemListScreen(),
        CardsScreen.route: (_) => const CardsScreen(),
      },
      home: const Lab5Home(),
    );
  }
}

class Lab5Home extends StatefulWidget {
  const Lab5Home({super.key});

  @override
  State<Lab5Home> createState() => _Lab5HomeState();
}

class _Lab5HomeState extends State<Lab5Home>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 5'),
        bottom: TabBar(
          controller: _tab,
          tabs: const [
            Tab(text: 'ListView'),
            Tab(text: 'GridView'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Open 10-item List',
            icon: const Icon(Icons.list_alt),
            onPressed: () =>
                Navigator.pushNamed(context, TenItemListScreen.route),
          ),
          IconButton(
            tooltip: 'Open Cards',
            icon: const Icon(Icons.credit_card),
            onPressed: () => Navigator.pushNamed(context, CardsScreen.route),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu',
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            for (final item in ['Home', 'Profile', 'Settings', 'Logout'])
              ListTile(
                title: Text(item),
                onTap: () {
                  Navigator.pop(context);
                  _showSnack('Selected: $item');
                },
              ),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tab,
        children: [
          const _FiveItemList(),
          const _ImageGridSix(),
        ],
      ),

      // Task6: Toast
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.message),
        onPressed: () => Fluttertoast.showToast(msg: 'Hello, Flutter!'),
      ),
    );
  }
}

class _FiveItemList extends StatelessWidget {
  const _FiveItemList();

  @override
  Widget build(BuildContext context) {
    final items = List.generate(5, (i) => i + 1);
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(Icons.check_circle_outline),
        title: Text('Item ${items[i]}'),
        subtitle: const Text('Subtitle'),
      ),
    );
  }
}

class _ImageGridSix extends StatelessWidget {
  const _ImageGridSix();

  @override
  Widget build(BuildContext context) {
    final urls =
        List.generate(6, (i) => 'https://picsum.photos/seed/grid$i/300/300');
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: urls.length,
      itemBuilder: (_, i) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(urls[i], fit: BoxFit.cover),
      ),
    );
  }
}

class TenItemListScreen extends StatelessWidget {
  static const route = '/ten';
  const TenItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(10, (i) => i + 1);
    return Scaffold(
      appBar: AppBar(title: const Text('List (10 items)')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) => ListTile(
          leading: const Icon(Icons.star_border),
          title: Text('Title ${items[i]}'),
          subtitle: const Text('Subtitle'),
        ),
      ),
    );
  }
}

class CardsScreen extends StatelessWidget {
  static const route = '/cards';
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = List.generate(4, (i) => i);
    String url(int i) => 'https://placehold.co/800x300/png?text=Card${i + 1}';

    return Scaffold(
      appBar: AppBar(title: const Text('Cards')),
      body: ListView(
        children: [
          for (final i in cards)
            Card(
              margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(url(i), fit: BoxFit.cover),
                  ListTile(
                    leading: const Icon(Icons.photo),
                    title: Text('Card Title ${i + 1}'),
                    subtitle: const Text('This is a simple description.'),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
