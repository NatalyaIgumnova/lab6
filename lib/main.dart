import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/spacex_cubit.dart';
import 'screens/home_screen.dart';
import 'services/spacex_api_service.dart';

void main() {
  runApp(const SpaceXApp());
}

class SpaceXApp extends StatelessWidget {
  const SpaceXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceX Launches',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Основные цвета
        primaryColor: const Color(0xFF0B3D91),
        
        // Используем fromSwatch для создания ColorScheme
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
          accentColor: const Color(0xFF0B3D91),
          backgroundColor: const Color(0xFFF5F7FA),
          cardColor: Colors.white,
          brightness: Brightness.light,
        ).copyWith(
          secondary: const Color(0xFF0B3D91), // Акцентный цвет
        ),
        
        // Фон Scaffold
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        
        // Стиль AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        
        // Стиль кнопок ElevatedButton
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        
        // Текстовая тема
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black,
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Color(0xFF333333),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Color(0xFF666666),
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            color: Color(0xFF888888),
          ),
        ),
        
        // Тема иконок
        iconTheme: const IconThemeData(
          color: Color(0xFF0B3D91),
        ),
        
        // Тема полей ввода
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
      
      // Главный экран с провайдером Cubit
      home: BlocProvider(
        create: (context) => SpaceXCubit(apiService: SpaceXApiService()),
        child: const HomeScreen(),
      ),
    );
  }
}