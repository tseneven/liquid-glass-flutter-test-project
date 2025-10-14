// Небольшой эксперемент с бибилиотекой для эффекта жидкого стекла


import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyGlassWidget(),
    );
  }
}

class MyGlassWidget extends StatelessWidget {
  const MyGlassWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/bg.png', fit: BoxFit.cover),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Просто виджет, который покрывает дочерний виджет этим эффектом
                      LiquidGlass(
                        shape: LiquidRoundedSuperellipse(
                          borderRadius: Radius.circular(20),
                        ),
                        child: const SizedBox(
                          height: 100,
                          width: 100,
                          child: Center(child: FlutterLogo(size: 50)),
                        ),
                      ),
                      LiquidGlass(
                        shape: LiquidRoundedSuperellipse(
                          borderRadius: Radius.circular(20),
                        ),
                        child: const SizedBox(
                          height: 100,
                          width: 100,
                          child: Center(child: FlutterLogo(size: 50)),
                        ),
                      ),
                      LiquidGlass(
                        shape: LiquidRoundedSuperellipse(
                          borderRadius: Radius.circular(20),
                        ),
                        child: const SizedBox(
                          height: 100,
                          width: 100,
                          child: Center(child: FlutterLogo(size: 50)),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: LiquidGlassLayer(
                    // Типо слияние этих виджетов, чтобы типо вода))
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LiquidGlass.inLayer(
                          shape: LiquidRoundedSuperellipse(
                            borderRadius: Radius.circular(20),
                          ),
                          child: const SizedBox.square(
                            dimension: 100,
                            child: FlutterLogo(size: 20),
                          ),
                        ),
                        SizedBox(width: 6), // Размер разрыва между виджетами
                        LiquidGlass.inLayer(
                          shape: LiquidRoundedSuperellipse(
                            borderRadius: Radius.circular(20),
                          ),
                          child: const SizedBox.square(
                            dimension: 100,
                            child: FlutterLogo(size: 20),
                          ),
                        ),
                        SizedBox(width: 10),
                        LiquidGlass.inLayer(
                          shape: LiquidRoundedSuperellipse(
                            borderRadius: Radius.circular(20),
                          ),
                          child: const SizedBox.square(
                            dimension: 100,
                            child: FlutterLogo(size: 20),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
