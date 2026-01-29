import 'package:core/core.dart';
import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';

import '../cubit/temp_cubit.dart';

class TempForm extends StatelessWidget {
  const TempForm({super.key});

  @override
  Widget build(BuildContext context) {
    final TempState state = context.watch<TempCubit>().state;

    if (state.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.errorMessage.isNotEmpty) {
      return Scaffold(
        body: Center(child: Text('Error: ${state.errorMessage}')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Temp')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('TODO: Implement your UI here'),
            const SizedBox(height: 16),
            PrimaryButton(
              text: 'Button',
              onPressed: () {
                // TODO: Add button logic
              },
            ),
          ],
        ),
      ),
    );
  }
}
