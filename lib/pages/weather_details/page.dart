import 'package:country_state_city/models/state.dart' as csc;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'provider.dart';

class WeatherDetailsPage extends ConsumerWidget {
  const WeatherDetailsPage({super.key, required this.state});

  final csc.State state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(detailsPageProvider);
    final notifier = ref.read(detailsPageProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(state.name),
      ),
      body: asyncState.when(
        loading: () => Center(
          child: Column(
            spacing: 8.0,
            mainAxisAlignment: .center,
            children: <Widget>[
              Text('Getting weather details for ${state.name}...'),
              CircularProgressIndicator(
                strokeCap: StrokeCap.round,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              ),
            ],
          ),
        ),
        error: (error, stackTrace) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: .center,
                children: <Widget>[
                  Text(
                    'Oops!!!',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'An unexpected error occurred. Please try again.',
                    textAlign: .center,
                  ),
                  const SizedBox(height: 64.0),
                ],
              ),
            ),
          );
        },
        data: (states) {
          return ListView.separated(
            itemCount: states.length,
            separatorBuilder: (_, _) =>
                Divider(height: 1.0, color: Colors.grey.shade200),
            itemBuilder: (context, index) {
              final state = states.elementAt(index);

              return ListTile(
                title: Text(state.name),
                onTap: () => notifier.onStatePressed(state),
              );
            },
          );
        },
      ),
    );
  }
}
