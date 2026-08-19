import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom TextField Scrollbar Sample',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Custom TextField Scrollbar Sample'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisAlignment: .center,
              children: [
                const Text('Scrollbarウィジェットを使ってTextFieldのスクロールバーを表示するサンプル'),
                const SizedBox(height: 16),
                _CustomTextField1(
                  controller: TextEditingController(),
                  scrollController: ScrollController(),
                ),
                const SizedBox(height: 16),
                const Text('ScrollConfigurationを使ってTextFieldのスクロールバーを表示するサンプル'),
                const SizedBox(height: 16),
                _CustomTextField2(
                  controller: TextEditingController(),
                  scrollController: ScrollController(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomTextField1 extends StatelessWidget {
  const _CustomTextField1({
    required this.controller,
    required this.scrollController,
  });

  final TextEditingController controller;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Scrollbar(
        controller: scrollController,
        thumbVisibility: true,
        interactive: true,
        thickness: 6,
        radius: const Radius.circular(8),
        child: TextField(
          controller: controller,
          scrollController: scrollController,
          keyboardType: TextInputType.multiline,
          maxLines: null,
          expands: true,
          textAlignVertical: TextAlignVertical.top,
          decoration: const InputDecoration(
            hintText: '入力してください',
            contentPadding: EdgeInsets.all(10),
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}

class _CustomTextField2 extends StatelessWidget {
  const _CustomTextField2({
    required this.controller,
    required this.scrollController,
  });

  final TextEditingController controller;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ScrollConfiguration(
        behavior: const _TextareaScrollBehavior(),
        child: TextField(
          controller: controller,
          scrollController: scrollController,
          keyboardType: TextInputType.multiline,
          maxLines: null,
          expands: true,
          textAlignVertical: TextAlignVertical.top,
          decoration: const InputDecoration(
            hintText: '入力してください',
            contentPadding: EdgeInsets.only(
              left: 10,
              top: 10,
              right: 0,
              bottom: 10,
            ),
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}

class _TextareaScrollBehavior extends MaterialScrollBehavior {
  const _TextareaScrollBehavior();

  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    final controller = details.controller;

    if (controller == null ||
        axisDirectionToAxis(details.direction) != Axis.vertical) {
      return child;
    }

    return RawScrollbar(
      controller: controller,
      thumbVisibility: true,
      interactive: true,
      padding: EdgeInsets.zero,

      // カスタムしたことが分かりやすいように青色にする
      thumbColor: Colors.blueAccent,
      thickness: 6,
      radius: const Radius.circular(8),
      crossAxisMargin: 4,

      // スクロールバーとテキストが被らないように余白を設ける
      child: Padding(padding: const EdgeInsets.only(right: 10), child: child),
    );
  }
}
