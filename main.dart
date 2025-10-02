import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/first route': (context) => FirstRoutePage(),
        '/second route': (context) => SecondRoutePage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/first route'),
              child: Text("Go to First Route (TabBar)"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/second route'),
              child: Text("Go to Second Route (Bottom Bar)"),
            ),
          ],
        ),
      ),
    );
  }
}

class FirstRoutePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: Text("First Route - TabBar"),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: "Tab 1"),
              Tab(text: "Tab 2"),
              Tab(text: "Tab 3"),
              Tab(text: "Tab 4"),
              Tab(text: "Tab 5"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("Content of Tab 1")),
            Center(child: Text("Content of Tab 2")),
            Center(child: Text("Content of Tab 3")),
            Center(child: Text("Content of Tab 4")),
            Center(child: Text("Content of Tab 5")),
          ],
        ),
      ),
    );
  }
}

class SecondRoutePage extends StatefulWidget {
  @override
  _SecondRoutePageState createState() => _SecondRoutePageState();
}

class _SecondRoutePageState extends State<SecondRoutePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    Center(child: Text("Bottom Item 1")),
    Center(child: Text("Bottom Item 2")),
    Center(child: Text("Bottom Item 3")),
    Center(child: Text("Bottom Item 4")),
    Center(child: Text("Bottom Item 5")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Route - Bottom Nav")),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "One"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Two"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Three"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Four"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Five"),
        ],
      ),
    );
  }
}
