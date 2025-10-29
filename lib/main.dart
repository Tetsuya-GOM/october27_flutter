import 'package:flutter/material.dart';

void main() {
  runApp(const FunctionPassingApp());
}

class FunctionPassingApp extends StatelessWidget {
  const FunctionPassingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Function as Parameter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListCycleScreen(),
    );
  }
}

class ListCycleScreen extends StatefulWidget {
  const ListCycleScreen({super.key});

  @override
  State<ListCycleScreen> createState() => _ListCycleScreenState();
}

class _ListCycleScreenState extends State<ListCycleScreen> {
  final List<String> fruits = ['Apple', 'Banana', 'Cherry', 'Date'];
  List<String> resultList = [];

  // ✅ Higher-order function: takes another function as parameter
  void cycleList(String Function(String) actionFn) {
    resultList = fruits.map((item) => actionFn(item)).toList();
    setState(() {});
  }

  // ✅ Different behaviors (functions) to pass
  String displayFruit(String fruit) => 'Fruit: $fruit';

  String toUpperCaseFruit(String fruit) => fruit.toUpperCase();

  String markIfStartsWithB(String fruit) =>
      fruit.startsWith('B') ? '⭐ $fruit' : fruit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Cycle - Passing Functions Example'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Choose an action to apply on the fruit list:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // ✅ Buttons that pass different functions
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => cycleList(displayFruit),
                  child: const Text('Display Normal'),
                ),
                ElevatedButton(
                  onPressed: () => cycleList(toUpperCaseFruit),
                  child: const Text('Uppercase'),
                ),
                ElevatedButton(
                  onPressed: () => cycleList(markIfStartsWithB),
                  child: const Text('Highlight "B"'),
                ),
                ElevatedButton(
                  onPressed: () => cycleList((fruit) => fruit + ' 🍎'),
                  child: const Text('Add Emoji'),
                ),
              ],
            ),
            const Divider(height: 30, thickness: 2),
            const Text(
              'Result List:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: resultList.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.deepPurple.shade50,
                    child: ListTile(
                      leading: const Icon(Icons.food_bank, color: Colors.deepPurple),
                      title: Text(resultList[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
