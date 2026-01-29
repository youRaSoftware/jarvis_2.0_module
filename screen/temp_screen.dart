import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../cubit/temp_cubit.dart';
import 'temp_form.dart';

@RoutePage()
class TempScreen extends StatelessWidget {
  const TempScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StackRouter appRouter = context.router;
    return BlocProvider<TempCubit>(
      create: (BuildContext context) => TempCubit(appRouter: appRouter),
      child: const TempForm(),
    );
  }
}
