import 'package:app_ui/app_ui.dart';
import 'package:epi_track/add_case/add_case.dart';
import 'package:epi_track_repository/epi_track_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator_repository/geolocator_repository.dart';

class AddCasePage extends StatelessWidget {
  const AddCasePage({super.key});

  factory AddCasePage.pageBuilder(_, _) => const AddCasePage();

  static const String path = '/add_case';
  static const String name = 'add_case';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddCaseBloc(
        geolocatorRepository: context.read<GeolocatorRepository>(),
        epiTrackRepository: context.read<EpiTrackRepository>(),
      )..add(const AddCaseEvent.started()),
      child: const AddCaseView(),
    );
  }
}

class AddCaseView extends StatelessWidget {
  const AddCaseView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AddCaseBloc, AddCaseState>(
          listener: (context, state) {
            if (state.status == AddCaseStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('There was an error adding the case'),
                ),
              );
            }
            if (state.status == AddCaseStatus.success) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Case added successfully'),
                ),
              );
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Add Case'),
        ),
        body: const SingleChildScrollView(
          child: AddCaseForm(),
        ),
      ),
    );
  }
}

class AddCaseForm extends StatelessWidget {
  const AddCaseForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          AppTextField(
            onChanged: (condition) => context.read<AddCaseBloc>().add(
              AddCaseEvent.conditionChanged(condition),
            ),
            labelText: 'Condition',
            hintText: 'ILI',
          ),
          AppTextField(
            onChanged: (regionCode) => context.read<AddCaseBloc>().add(
              AddCaseEvent.regionCodeChanged(regionCode),
            ),
            labelText: 'Region Code',
            hintText: 'PE-LIM',
          ),
          const LatitudeField(),
          const LongitudeField(),
          ElevatedButton(
            onPressed: () =>
                context.read<AddCaseBloc>().add(const AddCaseEvent.submit()),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}

class LongitudeField extends StatefulWidget {
  const LongitudeField({super.key});

  @override
  State<LongitudeField> createState() => _LongitudeFieldState();
}

class _LongitudeFieldState extends State<LongitudeField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddCaseBloc, AddCaseState>(
      listenWhen: (previous, current) =>
          previous.longitude != current.longitude,
      listener: (context, state) {
        _controller.text = state.longitude.toString();
      },
      child: AppTextField(
        controller: _controller,
        labelText: 'Longitude',
        readOnly: true,
        enabled: false,
      ),
    );
  }
}

class LatitudeField extends StatefulWidget {
  const LatitudeField({super.key});

  @override
  State<LatitudeField> createState() => _LatitudeFieldState();
}

class _LatitudeFieldState extends State<LatitudeField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddCaseBloc, AddCaseState>(
      listenWhen: (previous, current) => previous.latitude != current.latitude,
      listener: (context, state) {
        _controller.text = state.latitude.toString();
      },
      child: AppTextField(
        controller: _controller,
        labelText: 'Latitude',
        readOnly: true,
        enabled: false,
      ),
    );
  }
}
