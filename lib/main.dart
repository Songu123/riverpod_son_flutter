import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

// 1. Tạo Provider chứa số đếm
final counterProvider = StateProvider<int>((reft) => 0);

// 2. Tạo Provider đổi màu theo số đếm
final backgroundColorProvider = Provider<Color>((ref) {
  final count = ref.watch(counterProvider);
  if (count >= 30) return const Color.fromARGB(255, 0, 255, 55);
  if (count >= 20) return Colors.purple;
  if (count >= 10) return Colors.orange;
  return Colors.red;
});

void main() {
  runApp(const ProviderScope(child: MyApp())); // QUAN TRỌNG: bọc ProviderScope
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CounterScreen(),
    );
  }
}

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    final bgColor = ref.watch(backgroundColorProvider);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: const Text('Sơn học Riverpod ngày 1')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Số lần bấm:',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'minus',
                  onPressed: () => ref.read(counterProvider.notifier).state--,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 30),

                // Nút reset
                FloatingActionButton.extended(
                  heroTag: 'reset',
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  onPressed: () => ref.read(counterProvider.notifier).state = 0,
                  label: const Text('Reset'),
                  icon: const Icon(Icons.refresh),
                ),
                const SizedBox(width: 30),

                FloatingActionButton(
                  heroTag: 'plus',
                  onPressed: () => ref.read(counterProvider.notifier).state++,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
