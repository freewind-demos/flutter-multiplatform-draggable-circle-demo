import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Draggable Circle Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const DraggableCirclePage(),
    );
  }
}

class DraggableCirclePage extends StatefulWidget {
  const DraggableCirclePage({super.key});

  @override
  State<DraggableCirclePage> createState() => _DraggableCirclePageState();
}

class _DraggableCirclePageState extends State<DraggableCirclePage> {
  Offset _position = const Offset(150, 200);
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Draggable Circle - Multiplatform'),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 400,
          height: 400,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Stack(
            children: [
              const Positioned(
                top: 10,
                left: 10,
                child: Text(
                  'Drag the circle with your mouse or finger',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              Positioned(
                left: _position.dx,
                top: _position.dy,
                child: GestureDetector(
                  onPanStart: (_) {
                    setState(() {
                      _isDragging = true;
                    });
                  },
                  onPanUpdate: (details) {
                    setState(() {
                      _position = Offset(
                        _position.dx + details.delta.dx,
                        _position.dy + details.delta.dy,
                      );
                    });
                  },
                  onPanEnd: (_) {
                    setState(() {
                      _isDragging = false;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _isDragging
                          ? Colors.deepOrange.shade400
                          : Colors.deepOrange.shade300,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepOrange.withOpacity(_isDragging ? 0.5 : 0.3),
                          blurRadius: _isDragging ? 20 : 10,
                          spreadRadius: _isDragging ? 5 : 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _isDragging ? '...' : 'Drag',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}