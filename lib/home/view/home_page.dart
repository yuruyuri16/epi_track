import 'package:epi_track/add_case/add_case.dart';
import 'package:epi_track/app/app.dart';
import 'package:epi_track/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  factory HomePage.pageBuilder(_, _) => const HomePage();

  static const String path = '/';
  static const String name = 'home';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc(),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select((AppBloc bloc) => bloc.state.user);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cases'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () =>
                context.read<AppBloc>().add(const AppEvent.logOutRequested()),
          ),
        ],
      ),
      body: Center(
        child: Text(user.name),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.goNamed(AddCasePage.name),
        child: const Icon(Icons.add),
      ),
    );
  }
}
