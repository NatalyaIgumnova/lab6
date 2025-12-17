import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../cubit/spacex_cubit.dart';
import '../cubit/spacex_state.dart';
// ВАЖНО: Добавлен импорт модели Launch
import '../models/launch_model.dart'; // <-- ЭТОТ ИМПОРТ БЫЛ ПРОПУЩЕН
import 'launch_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpaceX Запуски'),
        backgroundColor: Colors.blueGrey,
      ),
      body: BlocBuilder<SpaceXCubit, SpaceXState>(
        builder: (context, state) {
          if (state is SpaceXLoading) {
            return _buildLoadingState(context); // Передаем context
          } else if (state is SpaceXLoaded) {
            return _buildLoadedState(context, state.launches);
          } else if (state is SpaceXError) {
            return _buildErrorState(context, state.message);
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.read<SpaceXCubit>().loadLaunches();
            });
            return _buildInitialState(context); // Передаем context
          }
        },
      ),
    );
  }

  // Добавлен параметр BuildContext context
  Widget _buildLoadingState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 20),
          Text(
            'Загрузка запусков...',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          const Text(
            'Подключаемся к SpaceX API',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadedState(BuildContext context, List<Launch> launches) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<SpaceXCubit>().loadLaunches();
      },
      child: ListView.builder(
        itemCount: launches.length,
        itemBuilder: (context, index) {
          final launch = launches[index];
          return _buildLaunchCard(context, launch);
        },
      ),
    );
  }

  Widget _buildLaunchCard(BuildContext context, Launch launch) {
    final dateFormatter = DateFormat('dd.MM.yyyy HH:mm');
    final formattedDate = dateFormatter.format(launch.dateUtc);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: launch.success == true ? Colors.green[100] : Colors.red[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            launch.success == true ? Icons.check : Icons.close,
            color: launch.success == true ? Colors.green : Colors.red,
            size: 30,
          ),
        ),
        title: Text(
          launch.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Полет №${launch.flightNumber}'),
            Text('Дата: $formattedDate UTC'),
            if (launch.details != null)
              Text(
                launch.details!.substring(
                        0,
                        launch.details!.length > 80
                            ? 80
                            : launch.details!.length) +
                    '...',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LaunchDetailScreen(launch: launch),
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, size: 60, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Ошибка загрузки данных',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text('Попробуйте еще раз',
              style: Theme.of(context).textTheme.bodyMedium),
          // Исправлено: textAlign перенесен в виджет Text
          Text(
            message,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
            textAlign: TextAlign.center, // <-- textAlign здесь
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              context.read<SpaceXCubit>().loadLaunches();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueGrey,
            ),
            child: const Text('Повторить'),
          ),
        ],
      ),
    );
  }

  // Добавлен параметр BuildContext context
  Widget _buildInitialState(BuildContext context) {
    return const Center(child: Text('Подготовка данных...'));
  }
}